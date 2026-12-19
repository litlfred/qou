"""U-qJ: the nucleon colour trace J_k(G), G = (sigma_0 sigma_1^-1)^3 (closure: Borromean rings), against
Habiro's closed formula (K. Habiro, On the colored Jones polynomials of some simple links, RIMS
Kokyuroku 1172 (2000) 34-43; library/1172-3, Results section):

    J_k(G) = Sum_{i=0}^{k} (-1)^i h^(4i) ([k+i+1]! / [k-i]!)^3 ([i]!)^2 / ([2i+1]!)^2,   h = q - 1/q.

Cyclotomic form: h^2 [k+i+1]!/([k-i]! [k+1]) ... = prod_{j=1}^{i} (x_k - y_j), x_k = q^(2k+2) + q^-(2k+2),
y_j = q^(2j) + q^(-2j) (Lean QOU/MassTheory/NucleonColourCyclotomic.lean). PREREGISTERED: agreement with the
production fusion engine (mtower_fusion_engine.J_hecke, arb balls) to relative 1e-40 at k = 1..K (the ruled words'
letter coefficients carry about 60 digits).
Run from computations/: python3 -I probes/mtower/uqj_borromean_habiro_probe.py [K]
"""
import sys, time
K = int(sys.argv[1]) if len(sys.argv) > 1 else 20
sys.argv = ['x']
from pathlib import Path
R = Path(__file__).resolve().parents[2]
for p in [R, R/'substrate', R/'qbeta', R/'probes'/'mtower', R.parent/'tools'/'qou-substrate'/'python']:
    sys.path.insert(0, str(p))
import mpmath as mp
mp.mp.dps = 120
import f2c_gg_bond_links_probe as F2C
import mtower_fusion_engine as E
from flint import arb
from _li_2_q_util import load_q_50dps
q = load_q_50dps()[0]; E.set_q(mp.nstr(q, 110)); H = E.Q() - 1/E.Q()
X = F2C.X
cw = [(1, arb(mp.nstr(d, 100)), g) for c, d, g in X.shift(F2C.WG)[0]]
h = q - 1/q
br = lambda n: (q**n - q**-n)/h
def fac(n):
    return mp.fprod(br(j) for j in range(1, n+1)) if n > 0 else mp.mpf(1)
def habiro_terms(k):
    return [(-1)**i * h**(4*i) * (fac(k+i+1)/fac(k-i))**3 * fac(i)**2 / fac(2*i+1)**2 for i in range(k+1)]
def cyclotomic(k):
    x = q**(2*k+2) + q**-(2*k+2)
    tot = mp.mpf(0)
    for i in range(k+1):
        C = mp.fprod(x - (q**(2*j) + q**(-2*j)) for j in range(1, i+1)) if i else mp.mpf(1)
        tot += (-1)**i * (fac(i)/fac(2*i+1))**2 * h**(-2*i) * C**3 / h**(4*i) * h**(4*i)   # = (-1)^i [i]!^2/[2i+1]!^2 h^-2i C^3
    return br(k+1)**3 * tot
t0 = time.time(); worst = mp.mpf(0)
print(" k   engine J_k(G)                 Habiro                        rel diff      max|term|/|J|")
for k in range(1, K+1):
    a = E.J_hecke(cw, k, 3, H)
    Je = mp.mpf(a.mid().str(100, radius=False)); rad = mp.mpf(a.rad().str(10, radius=False))
    T = habiro_terms(k); Jh = mp.fsum(T); Jc = cyclotomic(k)
    assert abs(Jh - Jc) <= mp.mpf(10)**-60 * max(1, abs(Jh)), (k, Jh, Jc)
    ratio = abs(Je - Jh)/max(1, abs(Jh))   # relative; the ruled words' letter coefficients carry ~60 digits
    worst = max(worst, ratio)
    print(f"{k:2d}  {mp.nstr(Je, 25):>28}  {mp.nstr(Jh, 25):>28}  {mp.nstr(ratio, 4):>10}  {mp.nstr(max(abs(t) for t in T)/abs(Jh), 4):>10}   [{time.time()-t0:.0f}s]", flush=True)
    assert ratio <= mp.mpf(10)**-40, ("engine disagrees with Habiro", k)
print("PASS: engine = Habiro closed form at k = 1 ..", K, " (worst rel diff    ", mp.nstr(worst, 4), ")")
