"""U-qJ: the nucleon colour trace J_k(G), G = (sigma_0 sigma_1^-1)^3 (closure: Borromean rings), against
Habiro's closed formula (K. Habiro, On the colored Jones polynomials of some simple links, RIMS
Kokyuroku 1172 (2000) 34-43; library/1172-3, Results section):

    J_k(G) = Sum_{i=0}^{k} (-1)^i h^(4i) ([k+i+1]! / [k-i]!)^3 ([i]!)^2 / ([2i+1]!)^2,   h = q - 1/q.

EXACT part. Every Habiro term is built as an exact integer Laurent polynomial in q (python-flint fmpz_poly with
a q-power shift; each division is checked to leave remainder zero), and so is the cyclotomic form
    [k+1]^3 (-1)^i [i]!^2 C_i^3 / ([2i+1]!^2 h^(2i)),   C_i = prod_{j=1}^{i} (x_k - y_j),
x_k = q^(2k+2) + q^-(2k+2), y_j = q^(2j) + q^(-2j) (Lean QOU/MassTheory/NucleonColourCyclotomic.lean).
The two are asserted EQUAL term by term, as Laurent polynomials (no tolerance).

NUMERICAL CHECK (labelled; nothing is produced by it). PREREGISTERED: the production fusion engine
(mtower_fusion_engine.J_hecke, arb balls at the engine's own ctx.prec) agrees with the exact polynomial evaluated
in arb at the same q to relative 1e-40 at k = 1..K (the ruled words' letter coefficients carry about 60 digits).
This probe sets no working precision of its own.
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
import f2c_gg_bond_links_probe as F2C      # sets the engine's COMPUTE_DPS on import
import mtower_fusion_engine as E
from flint import arb, fmpz_poly
from _li_2_q_util import load_q_50dps

# ---- exact Laurent polynomials: (P, s) means q^(-s) P(q) ----
def L(P, s=0): return (fmpz_poly(P) if not isinstance(P, fmpz_poly) else P, s)
def mul(a, b): return (a[0]*b[0], a[1]+b[1])
def lpow(a, n):
    r = L([1])
    for _ in range(n): r = mul(r, a)
    return r
def div(a, b):
    Qp, Rp = divmod(a[0], b[0])
    assert Rp == 0, "inexact division"
    return (Qp, a[1]-b[1])
def add(a, b):
    s = max(a[1], b[1])
    return (a[0]*fmpz_poly([0]*(s-a[1])+[1]) + b[0]*fmpz_poly([0]*(s-b[1])+[1]), s)
def neg(a): return (-a[0], a[1])
def norm(a):
    P, s = a
    if P == 0: return (P, 0)
    c = P.coeffs(); z = next(i for i, x in enumerate(c) if x != 0)
    return (fmpz_poly(c[z:]), s - z)
def mono(e): return L([0]*e + [1]) if e >= 0 else L([1], -e)
ONE = L([1])
h = L([-1, 0, 1], 1)                                             # q - q^-1
def br(n): return L([1 if m % 2 == 0 else 0 for m in range(2*n-1)], n-1)   # [n]
def fac(n):
    r = ONE
    for j in range(1, n+1): r = mul(r, br(j))
    return r
def habiro_term(k, i):
    B = ONE
    for m in range(k-i+1, k+i+2): B = mul(B, br(m))              # [k+i+1]!/[k-i]!
    t = div(mul(mul(lpow(h, 4*i), lpow(B, 3)), lpow(fac(i), 2)), lpow(fac(2*i+1), 2))
    return neg(t) if i % 2 else t
def cyclo_term(k, i):
    x = add(mono(2*k+2), mono(-(2*k+2)))
    C = ONE
    for j in range(1, i+1): C = mul(C, add(x, neg(add(mono(2*j), mono(-2*j)))))
    t = div(mul(mul(lpow(br(k+1), 3), lpow(fac(i), 2)), lpow(C, 3)), mul(lpow(fac(2*i+1), 2), lpow(h, 2*i)))
    return neg(t) if i % 2 else t
def ev(a, qa):
    P, s = a; tot = arb(0); qp = arb(1)
    for c in P.coeffs():
        if c != 0: tot += int(c)*qp
        qp *= qa
    return tot / qa**s

q = load_q_50dps()[0]; E.set_q(mp.nstr(q, 110)); qa = E.Q(); H = qa - 1/qa
cw = [(1, arb(mp.nstr(d, 100)), g) for c, d, g in F2C.X.shift(F2C.WG)[0]]
TOL = arb('1e-40')
t0 = time.time(); worst = arb(0)
print(" k   engine J_k(G)                 exact Habiro at q0            rel diff      max|term|/|J|")
for k in range(1, K+1):
    T = [habiro_term(k, i) for i in range(k+1)]
    for i in range(k+1):
        assert norm(T[i]) == norm(cyclo_term(k, i)), ("Habiro term != cyclotomic term", k, i)
    Jx = T[0]
    for t in T[1:]: Jx = add(Jx, t)
    Jh = ev(Jx, qa); Tv = [ev(t, qa) for t in T]
    a = E.J_hecke(cw, k, 3, H)
    ratio = abs(a - Jh) / max(arb(1), abs(Jh))
    worst = max(worst, ratio.upper())
    mt = max(abs(t).upper() for t in Tv) / abs(Jh)
    print(f"{k:2d}  {a.mid().str(25, radius=False):>28}  {Jh.mid().str(25, radius=False):>28}  {ratio.upper().str(4, radius=False):>10}  {mt.mid().str(4, radius=False):>10}   [{time.time()-t0:.0f}s]", flush=True)
    assert ratio < TOL, ("engine disagrees with Habiro", k)
print("PASS: Habiro = cyclotomic form exactly (Laurent polynomials) and engine = exact Habiro at q0, k = 1 ..", K,
      " (worst rel diff <=", worst.str(4, radius=False), ")")
