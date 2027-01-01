const {chromium}=require('playwright'),http=require('http'),fs=require('fs'),path=require('path');
const [root,page,outp,...ids]=process.argv.slice(2);
const K='/home/user/qou/node_modules/katex/dist/';
(async()=>{
 const srv=http.createServer((q,r)=>{let f=path.join(root,decodeURIComponent(q.url.split('?')[0]));if(fs.existsSync(f)&&fs.statSync(f).isDirectory())f+='/index.html';if(!fs.existsSync(f)){r.writeHead(404);return r.end()}
  const t={'.html':'text/html','.js':'text/javascript','.css':'text/css','.svg':'image/svg+xml','.json':'application/json','.jsonld':'application/json'}[path.extname(f)]||'application/octet-stream';r.writeHead(200,{'content-type':t});fs.createReadStream(f).pipe(r)}).listen(0);
 const port=srv.address().port,b=await chromium.launch(),p=await b.newPage({viewport:{width:1100,height:1400}});
 p.on('pageerror',e=>console.log('ERR',e.message.slice(0,200)));const miss=new Set();
 await p.route('**/*',r=>{const u=r.request().url();const m=u.match(/katex@[^/]+\/dist\/(.*?)(\?|$)/);if(m&&fs.existsSync(K+m[1]))return r.fulfill({path:K+m[1]});if(!u.includes('localhost')){miss.add(u.slice(0,90));return r.abort()}return r.continue()});
 p.on('response',r=>{if(r.status()==404)miss.add('404 '+r.url().slice(0,140))});
 await p.goto(`http://localhost:${port}/${page}`,{timeout:180000});await p.waitForTimeout(3000);
 let n=0;for(const id of ids){await p.evaluate(i=>{const e=document.getElementById(i);if(!e){return}let d=e;while(d){if(d.tagName=='DETAILS')d.open=true;d=d.parentElement}location.hash='';location.hash=i;},id);await p.waitForTimeout(3500);
  const r=await p.evaluate(i=>{const e=document.getElementById(i);if(!e)return null;e.scrollIntoView();return [e.tagName,(e.innerText||'').slice(0,80),document.querySelectorAll('.katex-error').length]},id);await p.waitForTimeout(1500);console.log(id,JSON.stringify(r));await p.screenshot({path:`${outp}-${n++}.png`});}
 console.log([...miss].join('\n'));await b.close();srv.close();
})()
