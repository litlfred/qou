# values with each nucleon projected: colour (111)x(111) in (222); isospin (21)x(21) in (3,3) [I=0], (4,2) [I=1]; exact
import sys,collections
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from inserted_crossings import *
def idem(R,sh,a,b):
    q=R.q; n=len(tabs(sh)); I=R.seg(sh,()); X=R.L[sh][(a,1)]; Y=R.L[sh][(b,1)]
    def symm(x): # sum over S3 x^len T_w , x=q symmetric(eigen q), x=-1/q antisym
        return I+x*X+x*Y+x*x*(X*Y)+x*x*(Y*X)+x**3*(X*Y*X)
    def norm(x): return 1+2*x*x+2*x**4+x**6
    S=symm(q)*(1/norm(q)); N=symm(-1/q)*(1/norm(-1/q))
    assert S*S==S and N*N==N
    return S,N,I-S-N
def tr(M): return sum(M[i,i] for i in range(M.nrows()))
f=lambda v: float(int(v.p))/int(v.q)
def classes():
    cl=collections.defaultdict(list)
    for k in (0,1,2):
        for p in words(k):
            w=sum(p,()); t=ctype(perm(w))
            if t!=(3,): cl[k,t,sum(e for i,e in w)].append(p)
    return cl
if __name__=="__main__":
  cl=classes()
  for q in (fmpq(1000001,1000000),fmpq(111,100),fmpq(12,10)):
    R=Rep(q); print('q',f(q)); P={}
    _,a,_=idem(R,(2,2,2),0,1); _,b,_=idem(R,(2,2,2),3,4); P['colour']=((2,2,2),a*b)
    for I,sh in (('I=0',(3,3)),('I=1',(4,2))):
        _,_,a=idem(R,sh,0,1); _,_,b=idem(R,sh,3,4); P[I]=(sh,a*b)
    for k in cl:
        o=[]
        for p in cl[k]:
            v=[]
            for nm,(sh,pr) in P.items():
                M=pr
                for s in p: M=M*R.seg(sh,s)
                v.append(f(tr(M)))
            o.append((round(v[0],3),round(v[0]*v[1],3),round(v[0]*v[2],3)))
        lo=[(min(x[i] for x in o),max(x[i] for x in o)) for i in range(3)]
        print('  ',k,len(o),'colour',lo[0],'col*I0',lo[1],'col*I1',lo[2])
