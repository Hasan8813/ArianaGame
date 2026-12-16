// @ts-nocheck
import app from 'flarum/admin/app';
import Modal from 'flarum/common/components/Modal';
import Button from 'flarum/common/components/Button';

export default class RevokeItemModal extends Modal {
  username = '';
  mode = 'one';
  busy = false;
  className() { return 'RevokeItemModal Modal--small'; }
  title() { return 'پس‌گرفتن ' + String(this.attrs.itemLabel || 'آیتم'); }
  content() {
    return <div className="Modal-body">
      <p>قاب یا آیتم را از موجودی کاربر حذف کنید. امتیازهای کاربر تغییر نمی‌کنند.</p>
      <div className="Form-group"><label>نام کاربری</label><input className="FormControl" value={this.username} oninput={(e: Event) => this.username = (e.target as HTMLInputElement).value} placeholder="نام کاربری یا نام نمایشی" /></div>
      <div className="Form-group"><label>مقدار حذف</label><select className="FormControl" value={this.mode} onchange={(e: Event) => this.mode = (e.target as HTMLSelectElement).value}><option value="one">حذف یک عدد</option><option value="all">حذف همه نسخه‌ها</option></select></div>
      <Button className="Button Button--danger" loading={this.busy} disabled={!this.username.trim() || this.busy} onclick={() => this.submit()}><i className="fas fa-trash" /> پس‌گرفتن</Button>
    </div>;
  }
  async submit() {
    this.busy = true; m.redraw();
    try {
      const q = this.username.trim();
      const found = await app.store.find('users', { filter: { q }, page: { limit: 10 } });
      const list = Array.isArray(found) ? found : [];
      const user = list.find((u: any) => String(u.username?.() || '').toLowerCase() === q.toLowerCase() || String(u.displayName?.() || '').toLowerCase() === q.toLowerCase());
      if (!user) { app.alerts.show({ type: 'error' }, 'کاربر پیدا نشد. نام کاربری دقیق را وارد کنید.'); return; }
      const apiUrl = (app.forum.attribute('apiUrl') || '/api').replace(/\/+$/, '');
      const result = await app.request({ method: 'POST', url: `${apiUrl}/point-system/revoke`, body: { type: this.attrs.itemType, itemId: Number(this.attrs.itemId), userId: Number(user.id()), mode: this.mode } });
      const removed = Number(result?.data?.removed || 0);
      if (!removed) app.alerts.show({ type: 'error' }, 'این کاربر این آیتم را در موجودی ندارد.');
      else { app.alerts.show({ type: 'success' }, `تعداد ${removed} از «${this.attrs.itemLabel}» از موجودی ${user.displayName?.() || user.username?.()} حذف شد.`); this.attrs.onRevoked?.(); this.hide(); }
    } catch (e: any) { app.alerts.show({ type: 'error' }, e?.response?.errors?.[0]?.detail || 'عملیات ناموفق بود.'); }
    finally { this.busy = false; m.redraw(); }
  }
}
