"""Per-atom Morse width combined geometrically, held-out test (bean qou-zf3f).
Prereg: docs/audits/diatomic/2026-12-14-morse-atom-width-preregistration.md (commit 59b1baf85).
g_X = q^{-(p_X-1)/2}, a = sqrt(g_A g_B)/a0, a0 = lambda_C/alpha. Scored against NIST w_e x_e."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
a0 = mp.mpf(_codata_value("Bohr radius"))
hbar = mp.mpf("1.054571817e-34"); amu = mp.mpf("1.66053906660e-27"); hc = mp.mpf("1.98644586e-23")
m = dict(H=mp.mpf("1.00782503"), D=mp.mpf("2.01410178"), C=mp.mpf(12), N=mp.mpf("14.0030740"), O=mp.mpf("15.9949146"),
         F=mp.mpf("18.9984032"), Cl=mp.mpf("34.96885268"), Br=mp.mpf("78.9183376"), I=mp.mpf("126.904473"),
         Li=mp.mpf("7.0160034"), Na=mp.mpf("22.98976928"))
per = dict(H=1, D=1, C=2, N=2, O=2, F=2, Cl=3, Br=4, I=5, Li=2, Na=3)
HELD = {"HBr":("hydrogen-bromide","H","Br","in"),"HI":("hydrogen-iodide","H","I","in"),"ICl":("iodine-monochloride","I","Cl","in"),
        "Li2":("lithium-dimer","Li","Li","check"),"Na2":("disodium","Na","Na","check")}
INS = {"H2":("h2","H","H","in"),"HD":("deuterium-hydride","H","D","in"),"D2":("deuterium","D","D","in"),
       "HCl":("hydrogen-chloride","H","Cl","in"),"N2":("nitrogen","N","N","out"),"O2":("oxygen","O","O","out"),
       "F2":("fluorine","F","F","out"),"Cl2":("chlorine","Cl","Cl","in"),"Br2":("bromine","Br","Br","in"),
       "I2":("iodine","I","I","in"),"CO":("carbon-monoxide","C","O","out"),"NO":("nitric-oxide","N","O","out")}
def g(X): return q**(-mp.mpf(per[X]-1)/2)
def score(S):
    res = {}
    for k,(d,A,B,sc) in S.items():
        c = json.load(open(f"computations/data/nist-webbook-{d}/constants.json")); c = c.get("X_1Sigma_g_plus", c.get("X_state", c))
        mu = m[A]*m[B]/(m[A]+m[B])*amu; ob = mp.mpf(c["omega_e_x_e"])
        a = mp.sqrt(g(A)*g(B))/a0; pr = hbar**2*a**2/(2*mu)/hc
        res[k] = dict(scope=sc, pred=pr, obs=ob, err=(pr-ob)/ob*100, g=mp.sqrt(g(A)*g(B)), g_obs=mp.sqrt(ob*hc*2*mu)/hbar*a0)
    return res
out = {"held_out": score(HELD), "in_sample": score(INS)}
for part, res in out.items():
    print(part)
    for k,v in res.items(): print(f"  {k:4s} {v['scope']:5s} pred {mp.nstr(v['pred'],6):>9s} obs {mp.nstr(v['obs'],6):>9s} err {mp.nstr(v['err'],4):>7s}%  g {mp.nstr(v['g'],4)} g_obs {mp.nstr(v['g_obs'],4)}")
json.dump(dict(prereg="59b1baf85", **out), open("docs/audits/diatomic/2026-12-14-morse-atom-width-output.json","w"),
          indent=1, default=lambda x: mp.nstr(x,15))
