import sys,random
exec(open(__import__('os').path.join(__import__('os').path.dirname(__file__),'recoupling_reflection.py')).read().split("q=F(2)")[0])
from modp import E1,K1,qi
def omega_sub(vec,qq,tt,pos):
    # Casimir of Delta(U) acting on factors pos (tuple of indices), others spectators
    def sub(v,fn):
        out={}
        for w,c in v.items():
            sw=tuple(w[p] for p in pos)
            for nw,cc in fn({sw:c},qq,tt).items():
                full=list(w)
                for p,x in zip(pos,nw): full[p]=x
                full=tuple(full); out[full]=out.get(full,F(0))+cc
        return out
    Ev=sub(vec,E_on); FEv=sub(Ev,F_on)
    out=dict(FEv)
    for w,c in vec.items():
        Kt=F(1)
        for p in pos: Kt=Kt*K1(w[p],qq,tt)
        out[w]=out.get(w,F(0))+c*(qq*Kt+1/(qq*Kt))/((qq-1/qq)**2)
    return out
for qv in (2,3):
  for n in (4,6,7,9):
    q=F(qv)
    for label,tt in (('random',F(random.randrange(2,F.p))),('t=q^-1',q**(-1)),('t=q^n',q**n)):
        L,R=bases(n,q,tt)
        M=[solve(L,omega_sub(Li,q,tt,(1,2))) for Li in L]   # M[i][k]: coeff of L_k in A* L_i
        tri=all(M[i][k].v==0 for i in range(n+1) for k in range(n+1) if abs(i-k)>1)
        irr=all(M[i][i+1].v and M[i+1][i].v for i in range(n))
        print('q',qv,'n',n,label,'tridiagonal',tri,'irreducible',irr,flush=True)
