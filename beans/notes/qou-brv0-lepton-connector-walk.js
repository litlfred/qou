// run from the qou root on main, or set BRING_SIM to simulators/bring_braids_3d
// connector x e^-1, e = s0 s1 s0: conjugate to s0^(n-3) s1^-1 (paper, lepton-connector-monodromy item 1)
const fs=require('fs');let h=fs.readFileSync(__dirname+'/qou-brv0-bring-strip-homology.js','utf8');h=h.slice(0,h.indexOf('for(const[n,w]of Object.entries'));h=h.replace("console.log('darts'","0&&console.log('darts'");eval(h.replace(/const /g,'var ').replace('let E=0','var E=0'));
const W=require('./qou-brv0-bring-strip-walk.js'),S3=(d,l)=>W.step(d,l);
const sinv=d=>{/* s0^-1 = left^-1 */const x=e(d);return fi(x)};
const gen=(d,l)=>l===-1?sinv(d):step(d,l);for(const d of D)if(k(gen(step(d,1),-1))!==k(d)||k(gen(step(d,-2),2))!==k(d))throw 'inverse';
const run=(w,d0)=>{let d=d0,r=0;do{for(const l of w)d=gen(d,l);r++}while(k(d)!==k(d0));return r};
// literal connector agrees with the short word up to the conjugator s0^2
for(const[n,x]of[['muon',4],['tau',6]])for(const d0 of D){let a=d0;for(const l of[-1,-1,...Array(x).fill(1),-2,-1,-2,-1,1,1])a=gen(a,l);let b=d0;for(const l of[...Array(x-3).fill(1),-2])b=gen(b,l);if(k(a)!==k(b))throw n}
console.log('connector identity holds on all 360 edges');
const geo=(w,t)=>{let d=[W.B.I3,W.B.id5,t],r=0;do{for(const l of w)d=W.step(d,l);r++}while(d[2]!==t||d[1].join()!==W.B.id5.join());const tr=d[0][0]+d[0][4]+d[0][8];return[r,Math.acosh(Math.max(1,(tr-1)/2))]};
for(let g=1;g<=6;g++){const w=[...Array(2*g-3<0?0:2*g-3).fill(1),-2];if(g===1){console.log('g=1 electron: connector is the identity, 0 tetrahedra, no strip');continue}
 for(const t of[0,1,2]){const v=Array(E).fill(0);let d=[B.id5,t];do for(const l of w){d=step(d,l);add(v,e(d))}while(k(d)!==k([B.id5,t]));const[r,L]=geo(w,t);console.log(`g=${g} ${['','','muon','tau','4th','5th','6th'][g]} word s0^${2*g-3}s1^-1, ${w.length} tetrahedra a round, start ${['side','to centre','from centre'][t]}: ${r} rounds, length ${L.toFixed(4)}, ${rank([...rows,v])>r0?'ROUND A HOLE':L>1e-3?'cannot shrink, zero in H1':'shrinks'}`)}}
