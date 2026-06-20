// ==UserScript==
// @name         Grok Go — Export Chat to Markdown
// @namespace    grokgo
// @version      1.0
// @description  One-click export of the current AI chat (Grok / ChatGPT / Gemini) to a .md file for the Grok Go mining engine.
// @match        https://grok.com/*
// @match        https://chatgpt.com/*
// @match        https://chat.openai.com/*
// @match        https://gemini.google.com/*
// @grant        none
// ==/UserScript==
(function () {
  'use strict';
  function addBtn() {
    if (document.getElementById('grokgo-export')) return;
    const b = document.createElement('button');
    b.id = 'grokgo-export';
    b.textContent = '⬇ Export → Grok Go';
    Object.assign(b.style, {
      position: 'fixed', bottom: '18px', right: '18px', zIndex: 99999,
      padding: '10px 14px', background: '#3fb950', color: '#fff', border: 'none',
      borderRadius: '10px', fontWeight: '600', cursor: 'pointer',
      boxShadow: '0 2px 10px rgba(0,0,0,.4)', fontFamily: 'sans-serif'
    });
    b.onclick = () => {
      const text = document.body.innerText;
      const title = (document.title || 'chat').replace(/[^\w.-]+/g, '_').slice(0, 60);
      const stamp = new Date().toISOString().slice(0, 19).replace(/[:T]/g, '-');
      const body = `# ${document.title}\n# source: ${location.href}\n# exported: ${new Date().toISOString()}\n\n${text}`;
      const a = document.createElement('a');
      a.href = URL.createObjectURL(new Blob([body], { type: 'text/markdown' }));
      a.download = `${stamp}_${title}.md`;
      a.click();
    };
    document.body.appendChild(b);
  }
  setInterval(addBtn, 2000);
})();
