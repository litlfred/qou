"""Heavier atom sets the Morse width, held-out test (bean qou-zf3f).
Prereg: docs/audits/diatomic/2026-12-14-morse-heavy-atom-preregistration.md (4af77aee6, amended dd4238b45, 7f97a3225).
g_X = q^{-(p_X-1)/2}; heavy: a = min(g_A,g_B)/a0; rivals: q-mean of periods, K0 mean (g_A+g_B)/2, geometric mean."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
a0 = mp.mpf(_codata_value("Bohr radius"))
hbar = mp.mpf("1.054571817e-34"); amu = mp.mpf("1.66053906660e-27"); hc = mp.mpf("1.98644586e-23")
m = dict(H=mp.mpf("1.00782503"), D=mp.mpf("2.01410178"), Cl=mp.mpf("34.96885268"), Br=mp.mpf("78.9183376"),
         Si=mp.mpf("27.97692653"), P=mp.mpf("30.97376199"), S=mp.mpf("31.97207117"), Ge=mp.mpf("73.92117776"))
per = dict(H=1, D=1, Cl=3, Br=4, Si=3, P=3, S=3, Ge=4)
T = {"BrCl":("bromine-chloride","Br","Cl","primary"), "SiH":("silylidyne","Si","H","primary"),
     "PH":("phosphinidene","P","H","primary"), "SH":("mercapto-radical","S","H","primary"),
     "GeH":("germanium-monohydride","Ge","H","primary"), "SD":("mercapto-d","S","D","secondary")}
NOT_SCORED = {"IBr":"page has no diatomic-constants section", "AsH":"no w_e x_e (w_e estimated)",
              "SeH":"no w_e x_e", "TeH":"no w_e x_e", "SiD, PD, GeD, AsD, SeD":"pages have no constants table"}
def g(X): return q**(-mp.mpf(per[X]-1)/2)
def qn(n): return (q**n-1)/(q-1)
def qinv(x): return mp.log(1+x*(q-1))/mp.log(q)
R = {"heavy": lambda A,B: min(g(A),g(B)), "qmean": lambda A,B: q**(-(qinv((qn(per[A])+qn(per[B]))/2)-1)/2),
     "K0mean": lambda A,B: (g(A)+g(B))/2, "geo": lambda A,B: mp.sqrt(g(A)*g(B))}
out = {}
for k,(d,A,B,s) in T.items():
    c = json.load(open(f"computations/data/nist-webbook-{d}/constants.json"))["X_state"]
    mu = m[A]*m[B]/(m[A]+m[B])*amu; ob = mp.mpf(c["omega_e_x_e"])
    row = dict(set=s, obs=ob, g_obs=mp.sqrt(ob*hc*2*mu)/hbar*a0)
    for n,f in R.items():
        pr = hbar**2*(f(A,B)/a0)**2/(2*mu)/hc; row[n] = (pr-ob)/ob*100
    out[k] = row
    print(f"{k:5s} {s:9s} obs {mp.nstr(ob,5):>7s} g_obs {mp.nstr(row['g_obs'],4)} " + " ".join(f"{n} {mp.nstr(row[n],4)}%" for n in R))
summ = {n: dict(pass15=sum(abs(v[n])<=15 for v in out.values() if v['set']=='primary'),
                pass30=sum(abs(v[n])<=30 for v in out.values() if v['set']=='primary')) for n in R}
print(summ)
json.dump(dict(prereg="4af77aee6+dd4238b45+7f97a3225", rows=out, summary_primary=summ, not_scored=NOT_SCORED),
          open("docs/audits/diatomic/2026-12-14-morse-heavy-atom-output.json","w"), indent=1, default=lambda x: mp.nstr(x,15))
