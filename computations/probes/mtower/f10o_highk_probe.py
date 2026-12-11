import sys,time,os
A=os.environ
sys.argv=sys.argv[:1]
sys.path.insert(0,'computations/probes/mtower')
import f10o_probe as P
from flint import ctx
ctx.prec=int(A.get('PREC','600'))
mp=P.mp
q=mp.mpf(A['QQ']) if 'QQ' in A else P.Q0
K=int(A.get('KK','80'))
f1=P.fq(mp.mpf(1),q); D={w:mp.mpf(0) for w in P.PAT}
for k in range(1,K+1):
    t=time.time()
    rr={w:P.rhat(P.PAT[w],k,q) for w in P.PAT}
    for w in P.PAT: D[w]+=P.tau(k,q)*(f1-P.fq(1/rr[w][0],q))
    if k%5==0 or k<4:
        rem=f1*P.tail(k,q)
        print(k, 'Rn-Rp',mp.nstr(rr['n'][0]-rr['p'][0],6),'rad',max(rr[w][1] for w in rr).mid().str(3,radius=False),
          'Dp',mp.nstr(D['p'],15),'Dn',mp.nstr(D['n'],15),'De',mp.nstr(D['e'],15),'dnp',mp.nstr(D['n']-D['p'],15),'rem',mp.nstr(rem,3),round(time.time()-t,1),flush=True)
