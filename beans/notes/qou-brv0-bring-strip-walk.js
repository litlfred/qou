// run from the qou root on main, or set BRING_SIM to simulators/bring_braids_3d
// strip rule of BraidWalkOnTriangulation.lean on the {5,4} map of Bring's surface, each pentagon coned.
// A dart is (M, g, i): isometry of the plane, its permutation in S5, edge type (0 side, 1 corner->centre, 2 centre->corner).
require('vm').runInThisContext(require('fs').readFileSync((process.env.BRING_SIM||'simulators/bring_braids_3d')+'/geometry.js','utf8'));const B=globalThis.Bring;
const ri=B.inv(B.r),Ri=B.pinv(B.R),ph=d=>[B.fix(B.mul(d[0],B.r)),B.pm(d[1],B.R)],pi=d=>[B.fix(B.mul(d[0],ri)),B.pm(d[1],Ri)],al=d=>[B.fix(B.mul(d[0],B.e)),B.pm(d[1],B.A)];
const left=d=>d[2]===0?[...ph(d),2]:d[2]===1?[...pi(d),1]:[...al(d),0],right=d=>d[2]===0?[...pi(d),1]:d[2]===1?[...al(d),0]:[...ph(d),2];
const rinv=d=>d[2]===1?[...ph(d),0]:d[2]===0?[...al(d),1]:[...pi(d),2];
const step=(d,l)=>l===1?left(d):l===-2?right(d):l===2?rinv(d):null;
// relations: right then rinv is the identity
for(const i of[0,1,2]){const d=[B.I3,B.id5,i],q=rinv(right(d));if(q[2]!==i||q[1].join()!==B.id5.join()||Math.abs(q[0][8]-1)>1e-9)throw i}
const W={electron:[1,2,1],muon:[1,1,1,1,-2],tau:[1,1,1,1,1,1,-2],'proton/neutron':[1,-2,1,-2,1,-2],'pion s0^2':[1,1],'muon as e.7?':[1,2,1,2,1,2]};
if(require.main===module)for(const[n,w]of Object.entries(W))for(const i of[0,1,2]){let d=[B.I3,B.id5,i],r=0,pl=0;do{for(const l of w)d=step(d,l);r++;if(!pl&&d[2]===i&&Math.abs(d[0][8]-1)<1e-6&&Math.abs(d[0][0]-1)<1e-6)pl=r}while((d[2]!==i||d[1].join()!==B.id5.join())&&r<200);const tr=d[0][0]+d[0][4]+d[0][8],len=Math.acosh(Math.max(1,(tr-1)/2));console.log(n.padEnd(15),'from edge type',i,'closes after',r,'rounds; length of the loop in the class',len.toFixed(4),len<1e-3?'-> shrinks to a point':'-> goes round a hole',pl?'(closes in the plane after '+pl+')':'')}
module.exports={B,step,W};
