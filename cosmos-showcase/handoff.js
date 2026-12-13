(() => {
  const root = document.getElementById('handoff-app');
  const escape = value => String(value ?? '').replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
  const key = 'ncue-im-handoffs-v1';
  let records = {};
  try { records = JSON.parse(localStorage.getItem(key) || '{}') || {}; } catch { records = {}; }
  let scope = 'overall', format = 'note', editing = false;
  const scopes = [
    ['overall', '整體交接'],
    ...UNITS.map((unit, index) => [`unit-${index}`, unit[0]]),
    ...YEAR.map((event, index) => [`event-${index}`, event[0]])
  ];
  const label = () => scopes.find(item => item[0] === scope)?.[1] || '整體交接';
  const current = () => records[scope]?.[format] || (format === 'note' ? '' : []);
  const isEmpty = () => format === 'note' ? !current().trim() : !current().length;
  function render() {
    root.innerHTML = `
      <div class="handoff-head"><h2>交接資料</h2><span>公開閱讀 · 本機草稿</span></div>
      <div class="handoff-scopes" role="group" aria-label="選擇交接範圍">${scopes.map(([id, name], index) => `<button type="button" class="${scope === id ? 'on' : ''}" data-scope="${id}">${index === 0 ? '整體' : index <= UNITS.length ? name : `活動 · ${name}`}</button>`).join('')}</div>
      <div class="handoff-panel glass">
        <div class="handoff-toolbar"><h3>${escape(label())}</h3><div class="handoff-actions"><button type="button" class="${format === 'note' ? 'on' : ''}" data-format="note">便條紙</button><button type="button" class="${format === 'timeline' ? 'on' : ''}" data-format="timeline">工作時程表</button></div></div>
        ${editing ? editor() : reader()}
        <div class="handoff-foot"><button type="button" id="handoff-edit">${editing ? '取消編輯' : '編輯本機草稿'}</button><span>草稿只存在這台裝置的瀏覽器，其他人目前看不到。</span></div>
      </div>`;
  }
  function reader() {
    if (isEmpty()) return `<div class="handoff-empty"><p>尚無${format === 'note' ? '便條紙' : '工作時程表'}內容</p><span>上一屆幹部可以自行新增。</span></div>`;
    if (format === 'note') return `<div class="handoff-note">${escape(current()).replace(/\n/g, '<br>')}</div>`;
    return `<ol class="handoff-timeline">${current().map(row => `<li><time>${escape(row.when)}</time><div><strong>${escape(row.title)}</strong><p>${escape(row.detail).replace(/\n/g, '<br>')}</p></div></li>`).join('')}</ol>`;
  }
  function editor() {
    if (format === 'note') return `<form id="handoff-form"><label for="handoff-note">便條紙內容</label><textarea id="handoff-note" name="note" rows="8" placeholder="寫下下一屆需要知道的事…">${escape(current())}</textarea><button type="submit" class="handoff-save">儲存本機草稿</button></form>`;
    const rows = current().length ? current() : [{when:'',title:'',detail:''}];
    return `<form id="handoff-form"><div id="handoff-rows">${rows.map(timelineRow).join('')}</div><div class="handoff-form-actions"><button type="button" id="handoff-add">新增時間點</button><button type="submit" class="handoff-save">儲存本機草稿</button></div></form>`;
  }
  function timelineRow(row, index) {
    return `<div class="handoff-row"><label>時間<input name="when" value="${escape(row.when)}" placeholder="例如 9 月第 1 週"></label><label>工作項目<input name="title" value="${escape(row.title)}" placeholder="例如確認活動企劃"></label><label>交接內容<textarea name="detail" rows="2" placeholder="負責事項、提醒與檔案位置">${escape(row.detail)}</textarea></label><button type="button" class="handoff-remove" aria-label="刪除時間點 ${index + 1}">刪除</button></div>`;
  }
  root.addEventListener('click', event => {
    const button = event.target.closest('button');
    if (!button) return;
    if (button.dataset.scope) { scope = button.dataset.scope; editing = false; render(); }
    else if (button.dataset.format) { format = button.dataset.format; editing = false; render(); }
    else if (button.id === 'handoff-edit') { editing = !editing; render(); if (editing) root.querySelector('textarea,input')?.focus(); }
    else if (button.id === 'handoff-add') { document.getElementById('handoff-rows').insertAdjacentHTML('beforeend', timelineRow({when:'',title:'',detail:''}, document.querySelectorAll('.handoff-row').length)); }
    else if (button.classList.contains('handoff-remove')) { button.closest('.handoff-row').remove(); }
  });
  root.addEventListener('submit', event => {
    if (event.target.id !== 'handoff-form') return;
    event.preventDefault();
    const form = event.target;
    let value;
    if (format === 'note') value = form.elements.note.value.trim();
    else value = [...form.querySelectorAll('.handoff-row')].map(row => ({
      when: row.querySelector('[name="when"]').value.trim(),
      title: row.querySelector('[name="title"]').value.trim(),
      detail: row.querySelector('[name="detail"]').value.trim()
    })).filter(row => row.when || row.title || row.detail);
    records[scope] ||= {};
    records[scope][format] = value;
    try { localStorage.setItem(key, JSON.stringify(records)); }
    catch { alert('無法儲存草稿，請檢查瀏覽器儲存空間。'); return; }
    editing = false;
    render();
  });
  document.getElementById('edit-entry')?.addEventListener('click', () => {
    scope = 'overall'; format = 'note'; editing = true; render();
    setTimeout(() => root.scrollIntoView({behavior:'smooth',block:'start'}), 1900);
  });
  document.querySelectorAll('.urow[data-i]').forEach(row => row.addEventListener('click', () => {
    scope = `unit-${row.dataset.i}`;
    format = 'note';
    editing = false;
    render();
  }));
  render();
})();
