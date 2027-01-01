// run from the qou root on main, or set BRING_SIM to simulators/bring_braids_3d
const {B}=require('./qou-brv0-bring-strip-walk.js'),pm=B.pm,Ri=B.pinv(B.R);const k=d=>d[0].join('')+d[1],e=([g,i])=>i===0?[pm(g,B.A),0]:i===1?[pm(g,B.R),2]:[pm(g,Ri),1],f=([g,i])=>[g,(i+1)%3],fi=([g,i])=>[g,(i+2)%3];
const D=[],seen=new Set(),q=[[B.id5,0]];while(q.length){const d=q.pop();if(seen.has(k(d)))continue;seen.add(k(d));D.push(d);q.push(e(d),f(d))}
const id={};let E=0;for(const d of D)if(id[k(d)]===undefined){id[k(d)]=[E,1];id[k(e(d))]=[E,-1];E++}
const add=(v,d)=>{const[i,s]=id[k(d)];v[i]+=s};
// loops round each vertex of the triangulation: repeat e(f^-1)
const rows=[],vs=new Set();for(const d of D){if(vs.has(k(d)))continue;const v=Array(E).fill(0);let c=d;do{vs.add(k(c));add(v,c);c=e(fi(c))}while(k(c)!==k(d));rows.push(v)}
const p=1000003n,md=x=>((x%p)+p)%p,pw=(a,n)=>{let r=1n;for(;n;n>>=1n,a=a*a%p)if(n&1n)r=r*a%p;return r};
const rank=M=>{M=M.map(r=>r.map(x=>md(BigInt(x))));let r=0;for(let c=0;c<E&&r<M.length;c++){const i=M.findIndex((m,j)=>j>=r&&m[c]);if(i<0)continue;[M[r],M[i]]=[M[i],M[r]];const v=pw(M[r][c],p-2n);M[r]=M[r].map(x=>x*v%p);for(let j=r+1;j<M.length;j++)if(M[j][c]){const t=M[j][c];M[j]=M[j].map((x,z)=>md(x-t*M[r][z]))}r++}return r};
const r0=rank(rows);console.log('darts',D.length,'edges',E,'vertices',rows.length,'rank',r0,'-> b1 =',E-119-r0);
const step=(d,l)=>l===1?e(f(d)):l===-2?e(fi(d)):f(e(d));
for(const[n,w]of Object.entries({electron:[1,2,1],muon:[1,1,1,1,-2],tau:[1,1,1,1,1,1,-2],proton:[1,-2,1,-2,1,-2],pion:[1,1]}))for(const t of[0,1,2]){const v=Array(E).fill(0);let d=[B.id5,t];do for(const l of w){const nx=step(d,l);l===2?add(v,d):add(v,e(nx));d=nx}while(k(d)!==k([B.id5,t]));console.log(n,t,rank([...rows,v])>r0?'non-zero in H1: goes round a hole':'zero in H1')}
