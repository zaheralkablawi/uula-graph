// اختبار سريع قبل النشر: node src/smoke.js  (يحتاج playwright)
const {chromium}=require('playwright'); const path=require('path');
(async()=>{ const b=await chromium.launch(); const p=await b.newPage({viewport:{width:420,height:900}}); const er=[]; p.on('pageerror',e=>er.push(e.message));
  await p.goto('file://'+path.resolve(__dirname,'../build/app.html')); await p.waitForTimeout(800);
  await p.evaluate(()=>{ S.items=[]; for(const t of ['y=x^2-4','A(1,2)','B(3,0)','polygon(A,B,(0,0))','intersect(y=x, y=2)']){ $('newItem').value=t; addItem(); } drawItems(); });
  await p.waitForTimeout(400); const n=await p.evaluate(()=>document.querySelectorAll('#preview [data-cur],#preview [data-pt]').length);
  console.log('objects drawn:',n,'| BUILD:',await p.evaluate(()=>BUILD),'| errors:',er.length?er.join(' ; '):'none'); await b.close(); process.exit(er.length||!n?1:0); })();
