const {chromium}=require('playwright');
(async()=>{
  const b=await chromium.launch({args:['--use-gl=swiftshader','--enable-webgl','--ignore-gpu-blocklist']});
  const p=await b.newPage({viewport:{width:390,height:800}});
  let e=0; p.on('pageerror',x=>{e++;console.log(x.message)});
  await p.goto('file://'+__dirname+'/strands-particles.html');
  await p.waitForTimeout(1500);
  console.log('stray',await p.evaluate(()=>[...document.querySelectorAll('figure.cd')].filter(f=>[...f.childNodes].some(n=>n.nodeName!=='svg')||f.querySelectorAll('svg text').length<f.querySelectorAll('.ar').length+2).length));console.log('errors',e,'phone width',await p.evaluate(()=>document.documentElement.scrollWidth));
  for(const a of await p.$$('.ar')){await a.dispatchEvent('pointerenter');await a.dispatchEvent('pointerleave')}
  console.log('after every arrow, errors',e);
  await b.close();
})();
