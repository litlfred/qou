import sys
import pathlib; sys.path[:0]=[str(pathlib.Path(__file__).resolve().parents[3]/'tools/qou-substrate/python')]
from mpmath import mp, mpf, nstr
import sympy as sp
with mp.workdps(max(50, mp.dps)):
    import qou_substrate.constants as C
    q=mpf(C.Q_50_DIGIT_STR); h=1-1/q; x=h**2
    print("q0",nstr(q,20),"hbar^2",nstr(x,15))
    ruled=1/(1-x); A=(1+2*x)/(1+x); B=1/(1+x)
    for n,v in [("ruled 1/(1-x)",ruled),("A (1+2x)/(1+x)",A),("B 1/(1+x)",B)]:
        print(n, nstr((v-1)*100,8),"%")
    print("A - ruled (pct pts)", nstr((A-ruled)*100,6))
    # H2: log det(L_K_N + g) / g^N with r=w/g ; eigen g (x1), g+N w (x N-1)
    r=sp.symbols('r',positive=True)
    f=lambda N: (N-1)*sp.log(1+N*r)
    f1,f2,f3,f4=f(1),f(2),f(3),f(4)
    b2=f2; b3=sp.simplify(f3-3*f2); b4=sp.simplify(f4-4*f3+6*f2)  # connected (f1=0)
    # Ursell for uniform: b4 = f4 - 4 f3 - 3 f2^? use general: F(4)=b4+4b3+6b2 for uniform cluster
    b4=sp.simplify(f4-4*b3-6*b2)
    print("b2",b2," b3",b3," b4",b4)
    for rv in [sp.Rational(1,100),sp.Rational(1,10),1,10,1000]:
        print(rv, [sp.N(e.subs(r,rv),8) for e in (b2,b3,b4)])
    # b3 sign: (1+3r)^2 - (1+2r)^3
    print("(1+3r)^2-(1+2r)^3 =",sp.expand((1+3*r)**2-(1+2*r)**3))
