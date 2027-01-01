// ---------- diagrams that mirror the ribbons: bottom to top, left path = left picture ----------
function gly(spec){const R=spec.split(' ').map(r=>{const[n,o]=r.split('|');return{n:+n,o:o?o.split(','):[]}}),d=9.5,r=10,m=Math.max(...R.map(a=>a.n)),w=(m-1)*d,h=(R.length-1)*r+4;let s='';const ink='#3a332c';
 R.forEach((a,k)=>{const y=h/2-2-k*r,x=i=>(i-1)*d-(a.n-1)*d/2,no=new Set();let t='';
  for(const o of a.o){let q;if(q=o.match(/^(\d)>(\d)$/)){const A=x(+q[1]),B=x(+q[2]),e=Math.sign(B-A),far=Math.abs(q[1]-q[2])>1;const P=far?`M${A+e*2},${y-2}Q${(A+B)/2},${y-9} ${B-e*2.6},${y-2.4}`:`M${A+e*1.5},${y}L${B-e*2},${y}`;t+=`<path d="${P}" fill="none" stroke="#b4562a" stroke-width="1.7"/><path d="M${B-e*5.2},${y-(far?6.2:2.7)}L${B-e*1.7},${y-(far?1.8:0)}L${B-e*(far?6:5.2)},${y+(far?-.8:2.7)}" fill="none" stroke="#b4562a" stroke-width="1.4"/>`}
   else if(q=o.match(/^([uc])(\d)$/)){const A=x(+q[2]),B=A+d,e=q[1]==='u'?1:-1;t+=`<path d="M${A},${y}Q${(A+B)/2},${y+e*9} ${B},${y}" fill="none" stroke="#b4562a" stroke-width="1.7"/>`}
   else if(q=o.match(/^t(\d)$/))t+=`<path d="M${x(+q[1])+3.9},${y-1.2}a4.1,4.1 0 1 0 -1.6,4.3" fill="none" stroke="#b4562a" stroke-width="1.5"/>`;
   else if(q=o.match(/^b(\d)$/)){no.add(+q[1]);t+=`<rect x="${x(+q[1])-2.9}" y="${y-2.9}" width="5.8" height="5.8" fill="${PAPER}" stroke="#b4562a" stroke-width="1.5"/>`}}
  for(let i=1;i<=a.n;i++)if(!no.has(i))t+=`<circle cx="${x(i)}" cy="${y}" r="1.9" fill="${ink}"/>`;s+=t});const z=1.5;return{s:`<g transform="scale(${z})">${s}</g>`,w:(w+6)*z,h:(h+2)*z}}
const pos=n=>s=>s.split(' ').map(a=>n+'|'+(a[0]==='-'?`${-a+1}>${-a}`:`${a}>${+a+1}`)).join(' ');
const A_=(l,g,h)=>({l,g,h});
function two(L,R,o={}){const nl=(L.length-1)/2,nr=R?(R.length-1)/2:0,bl=nl>1&&R,br=nr>1,n=Math.max(nl,nr),W=o.w||(bl&&br?560:470),H=o.H||Math.max(230,n*(bl?116:100)+66),cx=!R?W*.45:bl&&br?W/2:bl?W*.7:br?W*.3:W/2,dx=o.dx||(bl&&br?165:185),y0=H-28,y1=28,N=[],ar=[];
 const at=(k,m,s)=>[cx+s*dx,y0+(y1-y0)*k/m];let svg='';const put=(x,y,t)=>N.push([x,y,t]);
 const hw=t=>plain(t).length*5.9+9;
 const go=(Pth,s)=>{const m=(Pth.length-1)/2,bulge=m>1&&R;let pts=[];for(let k=0;k<=m;k++)pts.push(k===0?[cx,y0]:k===m?[cx,y1]:bulge?at(k,m,s):[cx,y0+(y1-y0)*k/m]);
  for(let k=0;k<=m;k++){if((k===0||k===m)&&s>0)continue;put(...pts[k],Pth[2*k])}
  for(let k=0;k<m;k++){let a=pts[k],b=pts[k+1];const q=Pth[2*k+1],d=[b[0]-a[0],b[1]-a[1]],len=Math.hypot(...d),u=[d[0]/len,d[1]/len];const slant=Math.abs(u[0])>.3,gl=q.g?gly(q.g):null,oth=R&&bl!==br?(s<0?R:L)[1].g:null,ow=oth?gly(oth).w/2:4;
   const offS=k===0&&R&&slant?(bl!==br?ow+(gl?gl.w/2:6)+12:Math.max(gl?gl.w/2+8:16,16)):0,offE=k===m-1&&R&&slant?(bl!==br?20:13):0;
   const both=R&&!bl&&!bl&&!br?s*(o.gap||22):0;
   const top=Pth[2*k+2],bx=slant||bulge||m>1?0:both;let P=[a[0]+s*offS+both,a[1]-17],Q=[b[0]+s*offE+both,b[1]+17],T=P;
   const head=!q.g?'ah':/c\d/.test(q.g)&&!/u\d/.test(q.g)?'cap':/u\d/.test(q.g)&&!/c\d/.test(q.g)?'cupp':'ah';if(head==='cupp')Q=[Q[0],Q[1]+7];if(head==='cap')Q=[Q[0],Q[1]+2];
   if(gl){const c=[P[0],P[1]-gl.h/2-1];svg+=`<g transform="translate(${c})">${gl.s}</g>`;T=[c[0],c[1]-gl.h/2-2]}
   const vy=T[1]-Q[1],crv=Math.abs(T[0]-Q[0])>1?`M${T}C${T[0]},${T[1]-vy*.62} ${Q[0]},${Q[1]+vy*.62} ${Q}`:`M${T}L${Q}`;P=T;
   const mx=(P[0]+Q[0])/2,my=(P[1]+Q[1])/2,side=(R||o.lab)&&s<0?-1:1,gw=q.g&&Math.abs(u[0])<.3?gly(q.g).w/2:0;
   const sl=slant,out=side*u[0]>0,lx=sl?mx+side*(out?14:14):mx+side*(13+(T===P?0:0)),ly=sl?my+(out?20:-9):my+5;svg+=`<g class="ar" data-h='${JSON.stringify(q.h||null)}'><path d="M${P}L${Q}" stroke="transparent" stroke-width="22"/><path class="ln" d="${crv}" stroke="#3a332c" stroke-width="1.5" fill="none" marker-end="url(#${head})"/><text x="${lx}" y="${ly}" text-anchor="${side<0?'end':'start'}" font-size="15.5">${rich(q.l)}</text></g>`}};
 go(L,-1);if(R)go(R,1);
 return`<svg viewBox="0 0 ${W} ${H}" role="img"><defs><marker id="ah" viewBox="0 0 10 10" refX="8.5" refY="5" markerWidth="8" markerHeight="8" orient="auto"><path d="M0,1 L9,5 L0,9" fill="none" stroke="#3a332c" stroke-width="1.5"/></marker><marker id="cap" viewBox="0 0 12 16" refX="8.6" refY="8" markerWidth="10" markerHeight="13.3" orient="auto"><path d="M1.5,1.5 C11,1.5 11,14.5 1.5,14.5" fill="none" stroke="#b4562a" stroke-width="2.1" stroke-linecap="round"/></marker><marker id="cupp" viewBox="0 0 12 16" refX="3.4" refY="8" markerWidth="10" markerHeight="13.3" orient="auto"><path d="M10.5,1.5 C1,1.5 1,14.5 10.5,14.5" fill="none" stroke="#b4562a" stroke-width="2.1" stroke-linecap="round"/></marker></defs>${svg}${N.map(n=>`<text x="${n[0]}" y="${n[1]+6}" text-anchor="middle" font-size="19.5">${rich(n[2])}</text>`).join('')}</svg>`}
const KEY=[['3|1>2','σ₁ : strand 1 goes over strand 2'],['3|3>2','σ₂⁻¹ : strand 3 goes over strand 2'],['3|1>2 3|2>3','σ₁, then σ₂ : read upwards'],['3|1>3','one strand over two'],['2|1>2 2|1>2','M : one full turn of two strands'],['1|t1','T : one turn of a strand'],['2|u1','a pair begins (cup)'],['2|c1','a pair ends (cap)'],['2|b1','a process on strand 1']];
const HEAD=[['<path d="M0,20L0,-6" stroke="#3a332c" stroke-width="1.5"/><path d="M-9,3C-9,-10 9,-10 9,3" fill="none" stroke="#b4562a" stroke-width="2.2"/>','arrowhead of a cap: two strands end'],['<path d="M0,20L0,1" stroke="#3a332c" stroke-width="1.5"/><path d="M-9,-9C-9,4 9,4 9,-9" fill="none" stroke="#b4562a" stroke-width="2.2"/>','arrowhead of a cup: two strands begin']];
const keyHTML=()=>`<div class="key">${KEY.map(([g,t])=>{const q=gly(g),w=74,h=52;return`<span><svg width="${w}" height="${h}" viewBox="${-w/2} ${-h/2} ${w} ${h}">${q.s}</svg>${t}</span>`}).join('')}${HEAD.map(([g,t])=>`<span><svg width="74" height="52" viewBox="-37 -26 74 52">${g}</svg>${t}</span>`).join('')}</div>`;
