"""Q_beta epsilon, y3: blind expectation through preregistered corpus couplers (K1-K4).

Preregistered 2026-12-03 23:25Z in /mnt/project-files/y3-routes/coupler-preregistration.md before
any value was computed; every candidate is reported. Functional phi_C(x) = tau_D(x C)/tau_D(C),
y3_eff = phi_C(Delta_S)/(-h[2]/2). Photon = 1 + phi0 s1 + phi1 s2 + phi01 s1 s2^-1 (owner ruling).
Probe only: no witness, no row. CODATA and m_e appear only in the comparison block.
"""
import sympy as sp, mpmath as mp
from qou_substrate.constants import q_at
q=sp.symbols("q",positive=True); qi=1/q; h=q-qi; b2=q+qi
S=[(q,sp.Matrix([[q,0],[1,-qi]]),-qi),(q,sp.Matrix([[-qi,1],[0,q]]),-qi)]
mul=lambda a,b:(a[0]*b[0],a[1]*b[1],a[2]*b[2]); add=lambda a,b:(a[0]+b[0],a[1]+b[1],a[2]+b[2])
sc=lambda c:(c,c*sp.eye(2),c); smul=lambda c,a:(c*a[0],c*a[1],c*a[2])
L=lambda i,d: add(S[i],sc(d))
dS=add(sc(h**2/2),smul(-h/2,add(S[0],S[1])))
yD=((q**4+1)/(q**2+1)**2, q**2/(q**2+1)**2, 0)
tau=lambda a,y: y[0]*a[0]+y[1]*a[1].trace()+y[2]*a[2]
def word(ls):
    w=sc(1)
    for l in ls: w=mul(w,l)
    return w
f0,f1,f01=sp.symbols("phi0 phi1 phi01")
V=mul(S[0],L(1,-h))
K={"K1 photon":add(add(sc(1),smul(f0,S[0])),add(smul(f1,S[1]),smul(f01,V))),
   "K2 electron":word([S[0],S[1],S[0]]),
   "K4 V":V}
def nuc(kind):
    ls=[]
    for _ in range(3): ls+=[L(0,0),L(1,-h)]
    ls+= [L(0,0),L(0,-h/2),L(1,-h/2)] if kind=="p" else [L(0,-h/2),L(0,-h/2),L(1,-h)]
    ls+=[L(0,0),L(0,0)]
    return word(ls)
K["K3 nuc11 p"]=nuc("p"); K["K3 nuc11 n"]=nuc("n")
import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
_cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
with mp.workdps(max(40, mp.mp.dps)):
    qq=mp.mpf(str(q_at())); me=+_CODATA_M_E; Qc=mp.mpf(str(__import__("codata_constants").Q_BETA_MEV))
    pref=(qq-1/qq)*(qq+1/qq)/2; E00=me/(qq*(qq-1)); E0t=E00/(1-(1-1/qq)**2)
    checks = []
    def check(name, ok):
        checks.append(bool(ok)); print(("PASS " if ok else "FAIL ") + name)
    Y = {n: sp.simplify(tau(mul(dS, C), yD)/tau(C, yD)/(-h*b2/2)) for n, C in K.items()}
    check("K1 photon at phi = 0 gives the Markov value y_D", sp.simplify(Y["K1 photon"].subs({f0: 0, f1: 0, f01: 0}) - yD[0]) == 0)
    check("K2 electron closed form", sp.simplify(Y["K2 electron"] - (q**6 + q**4 + q**2 - 1)/((q**2 + 1)*(q**4 + 1))) == 0)
    check("K4 V closed form (q^4+1)/q^2", sp.simplify(Y["K4 V"] - (q**4 + 1)/q**2) == 0)
    check("K1 photon depends on phi0, phi1 only through phi0 + phi1", sp.simplify(Y["K1 photon"].subs(f1, 0).subs(f0, f0 + f1) - Y["K1 photon"]) == 0)
    print("\nK1 photon y3_eff(phi) at q0:", sp.simplify(Y["K1 photon"].subs(q, sp.Float(str(qq), 40))))
    print("  free phi: any phi that reaches 0.889 is selection against the target, not a derivation.")
    for n, y in Y.items():
        if y.free_symbols - {q}:
            continue
        v = sp.lambdify(q, y, "mpmath")(qq)
        print("%-14s y3_eff = %s   Q_b %s %% / %s %%" % (n, mp.nstr(v, 12), mp.nstr((pref*v*E00/Qc - 1)*100, 6), mp.nstr((pref*v*E0t/Qc - 1)*100, 6)))
    print("\n%d/%d checks" % (sum(checks), len(checks)))
    raise SystemExit(0 if all(checks) else 1)
