# A2/A3 probe. Exact sympy; PDG values only in the final block (preregistered band 1%).
import sympy as sp
q, eps, a, b, n = sp.symbols('q epsilon a b n', positive=True)
def qi(k): return sp.simplify((q**k - q**-k)/(q - 1/q)) if k != 0 else sp.Integer(0)
def br(k): return sp.expand(sp.cancel((q**k - q**-k)/(q - 1/q)))
q0 = sp.Rational('1.1099785827513808076')
P = br(3)*br(4)
e = lambda m: sp.Rational(m-3, 2)
def sl3sym(k): return sp.cancel(br(k+1)*br(k+2)/br(2))
def R1(A,B): h=(A+B)//2; return br(3)*br(h)
def R2(A,B): h=(A+B)//2; return br(h-1)*br(h)
def R3(A,B): return br(A)*br(B)
def R4(A,B): return br(A-2)*br(B-2)
def R5(A,B): return br(int(e(A))+1)*br(int(e(B))+1)
def R6(A,B): D=(B-A)//2; return br(2*D+1)*br(3*D+1)
def R6p(A,B): D=(B-A)//2; return br(2*D+1)*br(D*D+2*D+1)
def R7(A,B): D=(B-A)//2; return sp.cancel(br(2)**D*sl3sym(2*D))
def M8(N): k=int(e(N)); return br(2*k+1)*br(3*k+1)
def R8(A,B): return M8(A)*M8(B)
def M9(N): k=int(e(N)); return sp.cancel(br(2)**k*sl3sym(2*k))
def R9(A,B): return sp.cancel(M9(A)*M9(B))
rules = dict(R1=R1,R2=R2,R3=R3,R4=R4,R5=R5,R6=R6,R7=R7,R8=R8,R9=R9,R6p=R6p)
mesons = [('pi',(3,3)),('K',(3,5)),('D=(3,5)',(3,5)),('Ds/phi=(5,5)',(5,5)),('B=(3,7)',(3,7)),('Bs/Bc=(5,7)',(5,7)),('(7,7)',(7,7))]
def nice(F):
    F=sp.factor(sp.cancel(F)); return F
results={}
print("=== A2 rules ===")
for name,R in rules.items():
    Fpi=sp.cancel(R(3,3)); FK=sp.cancel(R(3,5))
    cpi = sp.simplify(Fpi-1)==0; cK = sp.simplify(FK-P)==0
    print(f"\n{name}: C-pi={cpi} (pi={nice(Fpi)}, at q=1: {Fpi.subs(q,1)}), C-K={cK} (K at q=1: {sp.limit(FK,q,1)})")
    for lab,(A,B) in mesons:
        F=sp.cancel(R(A,B))
        print(f"   {lab:14s} F={str(nice(F)):40s} q=1:{sp.limit(F,q,1)}  q0:{sp.N(F.subs(q,q0),10)}")
    results[name]=(cpi,cK,R)
# h=5 non-uniqueness among K-passing rules
print("\n(3,7) predictions among C-pi&C-K passing rules:")
for name,(cpi,cK,R) in results.items():
    if cpi and cK: print("  ",name, nice(R(3,7)), sp.limit(R(3,7),q,1))
print("\n=== A3 ===")
def bn(N): return sp.sinh(N*eps)/sp.sinh(eps)
ser = sp.series(bn(a)*bn(b), eps, 0, 6).removeO()
c0=sp.factor(ser.coeff(eps,0)); c2=sp.factor(ser.coeff(eps,2)/c0); c4=sp.factor(ser.coeff(eps,4)/c0)
print("[a][b](e^eps)/ab: coeff eps^2 =",c2, " ; (a^2-1+b^2-1)/6 check:", sp.simplify(c2-((a**2-1)+(b**2-1))/6)==0)
print("coeff eps^4 (relative) =",c4)
print("expanded c4:", sp.expand(c4))
c4n=sp.factor(sp.series(bn(n),eps,0,6).removeO().coeff(eps,4)/n); print("single [n] relative eps^4:",c4n)
print("c4 = c4(a)+c4(b)+c2(a)c2(b):", sp.simplify(c4-(c4n.subs(n,a)+c4n.subs(n,b)+(a**2-1)*(b**2-1)/36))==0)
print("(3,4): rel eps^2",c2.subs({a:3,b:4})," abs eps^2", 12*c2.subs({a:3,b:4}), " rel eps^4",c4.subs({a:3,b:4})," abs eps^4",12*c4.subs({a:3,b:4}))
lg=sp.series(sp.log(bn(n)/n),eps,0,8).removeO()
print("log [n](e^eps)/n =", sp.factor(lg.coeff(eps,2)),"eps^2 +",sp.factor(lg.coeff(eps,4)),"eps^4 +",sp.factor(lg.coeff(eps,6)),"eps^6")
print("adjacency: (a^2-1)+(b^2-1)-(2ab-1) =", sp.factor((a**2-1)+(b**2-1)-(2*a*b-1)))
# operator: Tr H^2/dim on V_n, H = 2Jz eigenvalues n-1-2k
k=sp.symbols('k',integer=True)
TH2=sp.factor(sp.summation((n-1-2*k)**2,(k,0,n-1))/n)
print("<H^2>_{V_n} =",TH2," ; 4/3 C2 with C2=(n^2-1)/4:", sp.simplify(TH2-sp.Rational(4,3)*(n**2-1)/4)==0)
for A_,B_ in [(3,4),(2,3),(4,5),(3,5),(2,5)]:
    C=sp.Rational(A_**2-1,4)+sp.Rational(B_**2-1,4)
    print(f"  (a,b)=({A_},{B_}): 4(C2a+C2b)={4*C}, 2ab-1={2*A_*B_-1}, LO GMOR 2R(1)-1={2*A_*B_-1}")
# energy U = -d/deps log F
F=bn(3)*bn(4); U=-sp.diff(sp.log(F),eps)
print("U(eps) series:", sp.series(U,eps,0,6))
eps0=sp.log(q0)
print("q0: eps0=",sp.N(eps0,12)," [3][4](q0)=",sp.N(P.subs(q,q0),15)," series 12(1+23e^2/6+395e^4/72)=",sp.N(12*(1+23*eps0**2/6+sp.Rational(395,72)*eps0**4),15))
print("2[3][4](q0)-1 =",sp.N(2*P.subs(q,q0)-1,10), " U(q0) =",sp.N(U.subs(eps,eps0),10))
print("\n=== PDG comparison (preregistered band 1%) ===")
mpi=sp.Rational('139.57039'); mK=sp.Rational('493.677'); mD=sp.Rational('1869.66'); mDs=sp.Rational('1968.35')
T1=(mD/mpi)**2; T2=(mDs/mK)**2
print("T1=m_D+^2/m_pi+^2=",sp.N(T1,8)," T2=m_Ds^2/m_K^2=",sp.N(T2,8), " check K: (mK/mpi)^2=",sp.N((mK/mpi)**2,8))
for name,(cpi,cK,R) in results.items():
    p1=sp.N(sp.cancel(R(3,5)).subs(q,q0)); p2=sp.N(sp.cancel(R(5,5)/R(3,5)).subs(q,q0))
    d1=p1/T1-1; d2=p2/T2-1
    tested = cpi and cK
    verdict = ("PASS" if abs(d1)<=0.01 and abs(d2)<=0.01 else "FAIL") if tested else "not tested (fails C-pi/C-K)"
    print(f"  {name}: pred T1={p1:.5g} ({d1:+.3%}), pred T2={p2:.5g} ({d2:+.3%}) -> {verdict}")
