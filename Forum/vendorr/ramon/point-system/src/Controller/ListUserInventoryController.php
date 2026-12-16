<?php

declare(strict_types=1);

namespace Ramon\PointSystem\Controller;

use Flarum\Http\RequestUtil;
use Illuminate\Database\ConnectionInterface;
use Laminas\Diactoros\Response\JsonResponse;
use Psr\Http\Message\ResponseInterface;
use Psr\Http\Message\ServerRequestInterface;
use Psr\Http\Server\RequestHandlerInterface;
use Ramon\PointSystem\Model\ShopClaim;

/** Lists a user's claimed decorations for users allowed to manage Point System. */
class ListUserInventoryController implements RequestHandlerInterface
{
    public function __construct(protected ConnectionInterface $db) {}

    public function handle(ServerRequestInterface $request): ResponseInterface
    {
        $actor = RequestUtil::getActor($request);
        $actor->assertCan('pointSystem.manage');
        $params = $request->getQueryParams();
        $userId = (int) ($params['userId'] ?? 0);
        if ($userId < 1) return new JsonResponse(['errors' => [['detail' => 'Invalid userId']]], 422);
        $types = [
            ShopClaim::TYPE_AVATAR => ['point_system_avatar_decorations', 'قاب آواتار'],
            ShopClaim::TYPE_NAME => ['point_system_name_decorations', 'استایل نام'],
            ShopClaim::TYPE_COVER => ['point_system_cover_decorations', 'کاور پروفایل'],
            ShopClaim::TYPE_TITLE => ['point_system_title_decorations', 'عنوان'],
            ShopClaim::TYPE_POST_HL => ['point_system_post_highlight_decorations', 'هایلایت پست'],
        ];
        $claims = ShopClaim::where('user_id', $userId)->where('quantity', '>', 0)->orderBy('item_type')->orderBy('item_id')->get();
        $data = [];
        foreach ($claims as $claim) {
            if (!isset($types[$claim->item_type])) continue;
            [$table, $label] = $types[$claim->item_type];
            $item = $this->db->table($table)->where('id', $claim->item_id)->first();
            $data[] = [
                'id' => (int) $claim->id, 'type' => $claim->item_type, 'itemId' => (int) $claim->item_id,
                'name' => (string) ($item->name ?? ($label . ' #' . $claim->item_id)),
                'typeLabel' => $label, 'quantity' => (int) $claim->quantity,
            ];
        }
        return new JsonResponse(['data' => $data]);
    }
}
