// @ts-nocheck
import app from 'flarum/admin/app';
import Component from 'flarum/common/Component';
import Button from 'flarum/common/components/Button';
import LoadingIndicator from 'flarum/common/components/LoadingIndicator';

export default class UserInventoryPanel extends Component {
  query = ''; user: any = null; items: any[] = []; loading = false; searching = false;
  async findUser() {
    this.searching = true; this.user = null; this.items = []; m.redraw();
    try {
      const q = this.query.trim(); if (!q) return;
      const result = await app.store.find('users', { filter: { q }, page: { limit: 15 } });
      const users = Array.isArray(result) ? result : [];
      const exact = users.find((u: any) => String(u.username?.() || '').toLowerCase() === q.toLowerCase() || String(u.displayName?.() || '').toLowerCase() === q.toLowerCase());
      this.user = exact || (users.length === 1 ? users[0] : null);
      if (!this.user) { app.alerts.show({ type: 'error' }, 'کاربر دقیق پیدا نشد؛ نام کاربری کامل را وارد کنید.'); return; }
      await this.load();
    } catch (e: any) { app.alerts.show({ type: 'error' }, e?.response?.errors?.[0]?.detail || 'خطا در جست‌وجوی کاربر'); }
    finally { this.searching = false; m.redraw(); }
  }
  async load() {
    if (!this.user) return; this.loading = true; m.redraw();
    try { const api = (app.forum.attribute('apiUrl') || '/api').replace(/\/+$/, ''); const r = await app.request({ method: 'GET', url: `${api}/point-system/inventory?userId=${encodeURIComponent(this.user.id())}` }); this.items = r.data || []; }
    catch (e: any) { app.alerts.show({ type: 'error' }, e?.response?.errors?.[0]?.detail || 'خطا در دریافت موجودی'); }
    finally { this.loading = false; m.redraw(); }
  }
  async revoke(item: any, mode: string) {
    if (!confirm(mode === 'all' ? `تمام ${item.name} از موجودی این کاربر حذف شود؟` : `یک عدد ${item.name} حذف شود؟`)) return;
    try { const api = (app.forum.attribute('apiUrl') || '/api').replace(/\/+$/, ''); const r = await app.request({ method: 'POST', url: `${api}/point-system/revoke`, body: { type: item.type, itemId: item.itemId, userId: Number(this.user.id()), mode } });
      app.alerts.show({ type: 'success' }, `${r?.data?.removed || 0} عدد حذف شد.`); await this.load();
    } catch (e: any) { app.alerts.show({ type: 'error' }, e?.response?.errors?.[0]?.detail || 'حذف ناموفق بود'); }
  }
  view() { return <div className="PointSystemAdmin-section">
    <div className="PointSystemAdmin-section-header"><h2>موجودی کاربران</h2><p className="helpText">تمام دکوریشن‌های متعلق به یک کاربر را ببینید و در صورت نیاز پس بگیرید. امتیاز کاربر تغییر نمی‌کند.</p></div>
    <div className="Form-group" style="display:flex;gap:8px;maxWidth:'700px'"><input className="FormControl" placeholder="نام کاربری دقیق" value={this.query} oninput={(e: Event) => this.query=(e.target as HTMLInputElement).value} onkeydown={(e: KeyboardEvent)=>{if(e.key==='Enter')this.findUser()}}/><Button className="Button Button--primary" loading={this.searching} onclick={()=>this.findUser()}>جست‌وجو</Button></div>
    {this.user && <h3>موجودی {this.user.displayName?.() || this.user.username?.()} (@{this.user.username?.()})</h3>}
    {this.loading ? <LoadingIndicator/> : this.user && !this.items.length ? <p>این کاربر دکوریشنی در موجودی ندارد.</p> : this.items.length > 0 ? <table className="PointSystemAdmin-table"><thead><tr><th>نوع</th><th>آیتم</th><th>تعداد</th><th>عملیات</th></tr></thead><tbody>{this.items.map((it:any)=><tr><td>{it.typeLabel}</td><td>{it.name}</td><td>{it.quantity}</td><td><Button className="Button" onclick={()=>this.revoke(it,'one')}>حذف یک عدد</Button> <Button className="Button Button--danger" onclick={()=>this.revoke(it,'all')}>حذف همه</Button></td></tr>)}</tbody></table> : null}
  </div>; }
}
