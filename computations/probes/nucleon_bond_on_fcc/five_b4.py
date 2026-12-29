"""Moving nucleons in every spin and isospin state. Compiled by build.py. Energies in K, box n, total momentum 0"""
import ctypes as C, numpy as np, time
from build import build; L=build('five_b4');P=np.ctypeslib.ndpointer(np.float64)
L.setup.restype=C.c_long;L.setup.argtypes=[C.c_int]*6;L.apply.argtypes=[C.c_double]*2+[P,P];L.anti.argtypes=[P,P];L.dot.restype=C.c_double;L.dot.argtypes=[P,P];L.step.argtypes=[C.c_double]*2+[P,P,C.c_void_p];L.scale.argtypes=[C.c_double,P]
def cells(w3,w4): C.c_double.in_dll(L,'W3').value=w3; C.c_double.in_dll(L,'W4').value=w4
def run(n,A,V,r,Z=None,U=None,its=80,tol=1e-3):
    n=(n,)*3 if isinstance(n,int) else n; D=L.setup(*n,A,(A+1)//2 if Z is None else Z,(A+1)//2 if U is None else U); u=np.random.default_rng(5).random(D)-.3; q=np.zeros(D); L.anti(u,q); L.scale(L.dot(q,q)**-.5,q); pq=None;a=[];b=[];last=9e9;leak=0
    for k in range(its):
        L.apply(V,r,q,u); al=L.dot(q,u); L.step(al,b[-1] if b else 0,q,u,pq.ctypes.data if pq is not None else None); a.append(al)
        if k%8==7: w=np.zeros(D);L.anti(u,w);u=w
        nb=L.dot(u,u)**.5
        if k%5==4:
            e=np.linalg.eigvalsh(np.diag(a)+np.diag(b,1)+np.diag(b,-1))[0]
            if abs(e-last)<tol: break
            last=e
        b.append(nb);L.scale(1/nb,u);old=pq if pq is not None else np.zeros(D);pq=q;q=u;u=old
    L.done();return e,k+1
def neutrons(n,A,V,r): return run(n,A,V,r,0,(A+1)//2)
if __name__=="__main__":
    T0=time.time();p=lambda s,x:print(f"{s} E/K={x[0]:.4f} steps {x[1]} [{time.time()-T0:.0f}s]",flush=True)
    p("check A=4 r=.736 n=4 V=8 (want -7.5919)",run(4,4,8,.736,tol=1e-5)); p("check A=5 r=1 n=3 V=8 (want -11.5730)",run(3,5,8,1,tol=1e-5))
    p("check A=4 r=0 n=4 V=8 (want -3.5648)",run(4,4,8,0,tol=1e-5))
    p("check A=4 r=.736 n=4 V=20 (want -57.2791)",run(4,4,20,.736,tol=1e-5)); p("check A=3 r=.736 n=6 V=10 (want -3.0567)",run(6,3,10,.736,tol=1e-5))
    p("A=5 B4 n=4 V=10",run(4,5,10,.736))
