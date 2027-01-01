const COL={p:[0xd97706,0x2f855a],a:0x2b6cb0,b:0xd97706,c:0x2f855a},h=Math.SQRT1_2,V3=(x,y,z)=>new THREE.Vector3(x,y,z),mix=(a,b,t)=>a.clone().lerp(b,t);
function quads(g,rows,c,op=.95){if(Array.isArray(c)){const m=rows.map(r=>mix(r[0],r[1],.5));quads(g,rows.map((r,i)=>[r[0],m[i]]),c[0],op);quads(g,rows.map((r,i)=>[m[i],r[1]]),c[1],op);return} // rows: list of [left,right]
 const p=[],ix=[];rows.forEach(([a,b],i)=>{p.push(a.x,a.y,a.z,b.x,b.y,b.z);if(i+1<rows.length){const k=2*i;ix.push(k,k+1,k+3,k,k+3,k+2)}});
 const G=new THREE.BufferGeometry();G.setAttribute('position',new THREE.Float32BufferAttribute(p,3));G.setIndex(ix);G.computeVertexNormals();
 const m=new THREE.Mesh(G,new THREE.MeshPhongMaterial({color:c,side:2,transparent:true,opacity:op,shininess:20,polygonOffset:true,polygonOffsetFactor:-1,polygonOffsetUnits:-1}));m.renderOrder=1;g.add(m);
 for(const k of[0,1]){const l=new THREE.Line(new THREE.BufferGeometry().setFromPoints(rows.map(r=>r[k])),new THREE.LineBasicMaterial({color:new THREE.Color(c).multiplyScalar(.6)}));l.renderOrder=2;g.add(l)}}
function rod(g,a,b,r=.022,c=0x334155){const d=b.clone().sub(a),m=new THREE.Mesh(new THREE.CylinderGeometry(r,r,d.length(),8),new THREE.MeshPhongMaterial({color:c}));m.position.copy(a).addScaledVector(d,.5);m.quaternion.setFromUnitVectors(V3(0,1,0),d.normalize());g.add(m)}
function tet(g,v,c=0x94a3b8,op=.17){const G=new THREE.BufferGeometry();const p=[];for(const f of[[0,1,2],[0,1,3],[0,2,3],[1,2,3]])for(const i of f)p.push(v[i].x,v[i].y,v[i].z);G.setAttribute('position',new THREE.Float32BufferAttribute(p,3));G.computeVertexNormals();
 const m=new THREE.Mesh(G,new THREE.MeshPhongMaterial({color:c,side:2,transparent:true,opacity:op,depthWrite:false}));m.renderOrder=3;g.add(m);for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)rod(g,v[i],v[j])}
const th=(a,b)=>[mix(a,b,1/3),mix(a,b,2/3)];
function link(A,B,n=18){const r=[];for(let i=0;i<=n;i++){const t=i/n,s=t*t*(3-2*t);r.push([0,1].map(k=>V3(A[k].x+(B[k].x-A[k].x)*s,A[k].y+(B[k].y-A[k].y)*t,A[k].z+(B[k].z-A[k].z)*s)))}return r}
function braid(w,n,sp,o={}){const g=new THREE.Group(),col=(o.col||['a','b','c']).slice(0,n),last=[],rows=Array.from({length:n},()=>0);let top=0;const tail=.75;
 const flat=(x,y)=>[V3(x-1/6,y,0),V3(x+1/6,y,0)];const ys=[];let y=tail+1;const used=Array(n).fill(null);
 w.forEach((l,k)=>{if(k)y+=Math.abs(l)===Math.abs(w[k-1])?2.15*sp:sp;ys.push(y)});
 const X=i=>i*sp,xs=i=>X(i)+ (sp-1)/2; const pos=Array.from({length:n},(_,i)=>flat(X(i),0));
 w.forEach((l,k)=>{const i=Math.abs(l)-1,c=X(i)+sp/2,y=ys[k],s=l>0?h:-h,L=V3(c-1,y,s),R=V3(c+1,y,s),T=V3(c,y+1,-s),B=V3(c,y-1,-s);
  const ll=th(L,B),lr=th(B,R),ul=th(L,T),ur=th(T,R),lh=th(L,R),bt=th(B,T);
  quads(g,link(pos[i],ll),COL[col[i]]);quads(g,link(pos[i+1],lr),COL[col[i+1]]);
  quads(g,[ll,lh],COL[col[i]]);quads(g,[lh,ur],COL[col[i]]);           // over the edge LR
  quads(g,[lr,[bt[1],bt[0]].reverse()],COL[col[i+1]]);quads(g,[bt,[ul[1],ul[0]]],COL[col[i+1]]); // over the edge BT
  tet(g,[L,R,B,T]);pos[i]=ul;pos[i+1]=ur;[col[i],col[i+1]]=[col[i+1],col[i]]});
 const H=(ys.length?ys[ys.length-1]+1:2.2)+tail;for(let i=0;i<n;i++)quads(g,link(pos[i],flat(X(i),H)),COL[col[i]]);
 g.userData={w:X(n-1),H};g.children.forEach(m=>{});const q=new THREE.Group();g.position.set(-X(n-1)/2,-H/2,0);q.add(g);q.userData={w:X(n-1)+1,H};return q}
function chain(k){ // rule Q: fold t glues T_{t+1} to T_t on the face opposite its oldest vertex
 const g=new THREE.Group(),v=[V3(1,1,1),V3(1,-1,-1),V3(-1,1,-1),V3(-1,-1,1)].map(x=>x.multiplyScalar(.62));
 while(v.length<k+3){const[a,b,c,d]=v.slice(-4);v.push(b.clone().add(c).add(d).multiplyScalar(2/3).sub(a))}
 for(let t=0;t<k;t++)tet(g,v.slice(t,t+4),t%2?0xd6b98c:0x8fb3d9,.13);
 const rows=[th(v[1],v[2])];for(let t=0;t<k-1;t++){const e=th(v[t+2],v[t+3]);const p=rows[rows.length-1];
  const s1=p[0].distanceTo(e[0])+p[1].distanceTo(e[1]),s2=p[0].distanceTo(e[1])+p[1].distanceTo(e[0]);rows.push(s1<s2?e:[e[1],e[0]])}
 for(let t=0;t+1<rows.length;t++)quads(g,[rows[t],rows[t+1]],COL.b);
 const c=v.reduce((a,b)=>a.add(b),V3(0,0,0)).multiplyScalar(1/v.length);const ax=v[v.length-1].clone().sub(v[0]).normalize();g.position.copy(c.negate());const q=new THREE.Group();q.add(g);const r=new THREE.Group();q.quaternion.setFromUnitVectors(ax,V3(1,0,0));r.add(q);r.userData={};return r}
const P=[['p1',()=>braid([1],2,1),4.1],['p2',()=>braid([-1],2,1),4.1],['p5',()=>braid([1,-2],3,1),4.9],['p3',()=>braid([1,2,1],3,1.3),6.6],['p4',()=>braid([2,1,2],3,1.3),6.6],['p6',()=>braid([1,-2,1,-2,1,-2],3,1),8.9],['p7',()=>chain(6),3.1],
['h1',()=>braid([1],2,1,{col:['a','p']}),4.9],['h2',()=>braid([1,2],3,1.3),4.9],['u1',()=>braid([1,-1],2,1),6],['u2',()=>braid([],2,1),6],['m1',()=>braid([1,1],2,1),6],['f1',()=>braid([1,2,1,2,1,2],3,1.3),10.4]];
const R=new THREE.WebGLRenderer({antialias:true,alpha:true,preserveDrawingBuffer:true});const S=[];let ry=-.4,rx=.3;
for(const[id,f,size]of P){const s=new THREE.Scene(),o=f();s.add(o,new THREE.AmbientLight(0xffffff,.62));const d=new THREE.DirectionalLight(0xffffff,.55);d.position.set(3,5,7);s.add(d);const e=new THREE.DirectionalLight(0xffffff,.25);e.position.set(-4,-2,-5);s.add(e);S.push({el:document.getElementById(id),s,o,size,chain:id==='p7'})}
function draw(){for(const q of S){const w=q.el.clientWidth,H=q.el.clientHeight,dp=Math.max(2,devicePixelRatio);R.setPixelRatio(1);R.setSize(w*dp,H*dp,false);const a=w/H,c=new THREE.PerspectiveCamera(22,a,.1,100);c.position.z=q.size/2/Math.tan(11*Math.PI/180)*1.08;q.o.rotation.set(rx,ry,0,'XYZ');R.render(q.s,c);q.el.width=w*dp;q.el.height=H*dp;q.el.getContext('2d').drawImage(R.domElement,0,0)}}
let dn=null;addEventListener('pointerdown',e=>{if(e.target.tagName==='CANVAS'){dn=[e.clientX,e.clientY,ry,rx];e.preventDefault()}});addEventListener('pointermove',e=>{if(dn){ry=dn[2]+(e.clientX-dn[0])*.01;rx=Math.max(-1.5,Math.min(1.5,dn[3]+(e.clientY-dn[1])*.01));draw()}});addEventListener('pointerup',()=>dn=null);addEventListener('resize',draw);draw();
