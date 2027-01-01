// run from the qou root on main, or set BRING_SIM to simulators/bring_braids_3d
const {B}=require('./qou-brv0-bring-strip-walk.js'),fs=require('fs');const Ls=JSON.parse(fs.readFileSync((process.env.BRING_SIM||'simulators/bring_braids_3d')+'/loops.json')).loops;
const perms=[];(function rec(a){if(a.length===5){perms.push(a);return}for(let i=0;i<5;i++)if(!a.includes(i))rec([...a,i])})([]);
// closed geodesic -> chords in pentagons (Klein model, geodesics are straight)
function chords(L){const N=6000,seg=[];let cur=null;for(let i=0;i<=N;i++){const s=L.length*i/N-L.length/2+1e-4,pt=B.ap(L.frame,[Math.sinh(s),0,Math.cosh(s)]),{p,q}=B.fold(pt),x=[q[0]/q[2],q[1]/q[2]];if(!cur||cur.p!==p||Math.hypot(x[0]-cur.z[0],x[1]-cur.z[1])>.05)seg.push(cur={p,a:x,z:x});else cur.z=x}
 if(seg.length>1&&seg[0].p===seg.at(-1).p&&Math.hypot(seg[0].a[0]-seg.at(-1).z[0],seg[0].a[1]-seg.at(-1).z[1])<.05){seg[0].a=seg.pop().a}return seg}
const img=(seg,g)=>seg.map(c=>{const h=B.pm(g,B.reps[c.p]).join(''),k=B.turnOf[h],t=2*Math.PI*k/5,r=([x,y])=>[x*Math.cos(t)-y*Math.sin(t),x*Math.sin(t)+y*Math.cos(t)];return{p:B.repIndex[h],a:r(c.a),z:r(c.z)}});
const X=(s,t)=>{let n=0;for(const a of s)for(const b of t)if(a.p===b.p){const o=(p,q,r)=>(q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0]);if(o(a.a,a.z,b.a)*o(a.a,a.z,b.z)<0&&o(b.a,b.z,a.a)*o(b.a,b.z,a.z)<0)n++}return n};
const same=(s,t)=>s.every(a=>t.some(b=>b.p===a.p&&Math.min(Math.hypot(a.a[0]-b.a[0],a.a[1]-b.a[1])+Math.hypot(a.z[0]-b.z[0],a.z[1]-b.z[1]),Math.hypot(a.a[0]-b.z[0],a.a[1]-b.z[1])+Math.hypot(a.z[0]-b.a[0],a.z[1]-b.a[1]))<.02));

const fine=(L,eps,N,ph)=>{const o=[];let pr=null;for(let i=0;i<=N;i++){const u=L.length*(i+ph)/N,c=Math.cosh(eps),{p,q}=B.fold(B.ap(L.frame,[Math.sinh(u)*c,Math.sinh(eps),Math.cosh(u)*c])),x=[q[0]/q[2],q[1]/q[2]];if(pr&&pr.p===p)o.push({p,a:pr.x,z:x});pr={p,x}}return o};
for(const L of Ls.slice(0,2)){const s=fine(L,0,700,.37),per={};const res=[];for(const e of[.037,-.051]){const t0=fine(L,e,640,.11);res.push(perms.map(g=>X(s,img(t0,g))))}const h={};let bad=0;perms.forEach((g,i)=>{if(res[0][i]!==res[1][i])bad++;h[res[0][i]]=(h[res[0][i]]||0)+1});console.log('loop',L.id,'crossings with its 120 images, number of images:',JSON.stringify(h),'| disagreements between the two nudges',bad,'| with itself',res[0][perms.findIndex(g=>g.join('')==='01234')]);
if(L.id==='A'){const i=perms.findIndex((g,i)=>res[0][i]===1);if(i>=0){0&&fs.writeFileSync('handle.json',JSON.stringify({g:perms[i],length:L.length,frame:L.frame}));console.log('second loop:',perms[i].join(''))}}}
