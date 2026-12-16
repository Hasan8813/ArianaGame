<?php

declare(strict_types=1);

namespace Ramon\PointSystem\Controller;

use Flarum\Http\RequestUtil;
use Flarum\User\User;
use Illuminate\Database\ConnectionInterface;
use Laminas\Diactoros\Response\JsonResponse;
use Psr\Http\Message\ResponseInterface;
use Psr\Http\Message\ServerRequestInterface;
use Psr\Http\Server\RequestHandlerInterface;
use Ramon\PointSystem\FeatureGate;
use Ramon\PointSystem\Model\ShopClaim;
use Ramon\PointSystem\Model\UserPoints;

/** Admin-only removal of one or all copies of a granted decoration. */
class RevokeItemController implements RequestHandlerInterface
{
    public function __construct(protected ConnectionInterface $db, protected FeatureGate $features) {}

    public function handle(ServerRequestInterface $request): ResponseInterface
    {
        $actor = RequestUtil::getActor($request);
        $actor->assertCan('pointSystem.manage');
        $body = (array) $request->getParsedBody();
        $type = (string) ($body['type'] ?? '');
        $itemId = (int) ($body['itemId'] ?? 0);
        $userId = (int) ($body['userId'] ?? 0);
        $mode = (string) ($body['mode'] ?? 'one');
        if (!in_array($type, [ShopClaim::TYPE_AVATAR, ShopClaim::TYPE_NAME, ShopClaim::TYPE_COVER, ShopClaim::TYPE_TITLE, ShopClaim::TYPE_POST_HL], true)
            || $itemId < 1 || $userId < 1 || !in_array($mode, ['one', 'all'], true)) {
            return new JsonResponse(['errors' => [['detail' => 'Invalid payload']]], 422);
        }
        $this->features->assertEnabled($type);
        $result = $this->db->transaction(function () use ($type, $itemId, $userId, $mode) {
            $claim = ShopClaim::where('user_id', $userId)->where('item_type', $type)->where('item_id', $itemId)->lockForUpdate()->first();
            if (!$claim || (int) $claim->quantity < 1) return ['removed' => 0, 'remaining' => 0];
            $old = (int) $claim->quantity;
            $removed = $mode === 'all' ? $old : 1;
            $remaining = $old - $removed;
            if ($remaining > 0) { $claim->quantity = $remaining; $claim->save(); }
            else { $claim->delete(); }

            // Clear the equipped slot only when no copy of this item remains.
            if ($remaining === 0) {
                $column = match ($type) {
                    ShopClaim::TYPE_AVATAR => 'current_avatar_decoration_id',
                    ShopClaim::TYPE_NAME => 'current_name_decoration_id',
                    ShopClaim::TYPE_COVER => 'current_cover_decoration_id',
                    ShopClaim::TYPE_TITLE => 'current_title_decoration_id',
                    default => 'current_post_hl_decoration_id',
                };
                $points = UserPoints::where('user_id', $userId)->lockForUpdate()->first();
                if ($points && (int) $points->{$column} === $itemId) { $points->{$column} = null; $points->save(); }
            }
            // Keep the item's aggregate claim_count consistent (one per copy).
            $table = match ($type) {
                ShopClaim::TYPE_AVATAR => 'point_system_avatar_decorations',
                ShopClaim::TYPE_NAME => 'point_system_name_decorations',
                ShopClaim::TYPE_COVER => 'point_system_cover_decorations',
                ShopClaim::TYPE_TITLE => 'point_system_title_decorations',
                default => 'point_system_post_highlight_decorations',
            };
            $this->db->table($table)->where('id', $itemId)->decrement('claim_count', min($removed, (int) $this->db->table($table)->where('id', $itemId)->value('claim_count')));
            return ['removed' => $removed, 'remaining' => $remaining];
        });
        return new JsonResponse(['data' => $result]);
    }
}
