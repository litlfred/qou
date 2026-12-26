"""Exact checks for the 2026-12-03 review of an external nine-gap closure document.

Audit: docs/audits/2026-12-03-nine-gap-external-review.md
Beans: qou-35z9 (colour cubic = 50a1), qou-jtei (Bring Jacobian), qou-8t9i, qou-jbnv.

Part A (algebra, exact, no empirical input):
  A1  [-1:1:0] is a smooth flex of E_col : h_3(X,z,w) = 0.
  A2  the Weierstrass model built at that flex has j = -25/2 = j(50a1).
  A3  #E_col(F_p) = #50a1(F_p) at nine good primes (no quadratic twist separates them).
  A4  Bring's complete intersection: the 3x3 Jacobian minors are 6 * Vandermonde, and a point with
      at most two distinct coordinates on V(p1,p2,p3) is 0 when 2, 3, 5 are invertible.
Part B (comparison-side diagnostics of the rejected numbers; mpmath, proton pin; NOT proofs):
  B1..B6 reproduce the figures quoted in the audit.
"""
from fractions import Fraction as Fr
import sympy as sp
from mpmath import mp, mpf, pi, log
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP  # noqa: E402
from qou_substrate.constants import MASS_RATIO_P_E_STR  # noqa: E402

results = []
def check(name, ok, detail=""):
    results.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name + ("  " + detail if detail else ""))

# ---------- A1 ----------
X, z, w = sp.symbols("X z w")
F = X**3 + (z + w)*X**2 + (z**2 + z*w + w**2)*X + (z**3 + z**2*w + z*w**2 + w**3)
assert sp.expand(F - sum(X**a*z**b*w**(3-a-b) for a in range(4) for b in range(4-a))) == 0
pt = {X: -1, z: 1, w: 0}
grad = [sp.diff(F, v).subs(pt) for v in (X, z, w)]
H = sp.Matrix(3, 3, lambda i, j: sp.diff(F, [X, z, w][i], [X, z, w][j])).det()
check("A1 smooth flex at [-1:1:0]", F.subs(pt) == 0 and grad != [0, 0, 0] and H.subs(pt) == 0,
      f"grad={grad}")

# ---------- A2 ----------
u, v, t = sp.symbols("u v t")
G = sp.expand(8*F.subs({X: (t - 2*v - u)/2, z: v, w: u}))
assert sp.factor(G.subs(t, 0)) == 5*u**3          # t = 0 is the flex tangent, meeting E_col only at the flex
assert sp.expand(G.subs(t, 1) - (5*u**3 + 3*u**2 + 4*u*v - u + 8*v**2 - 4*v + 1)) == 0
# u = -10 x, v = 25 y, divide by 5000 -> y^2 + a1 xy + a3 y = x^3 + a2 x^2 + a4 x + a6
xs, ys = sp.symbols("x y")
W = sp.expand(G.subs(t, 1).subs({u: -10*xs, v: 25*ys}) / 5000)
a1, a2, a3, a4, a6 = Fr(-1, 5), Fr(-3, 50), Fr(-1, 50), Fr(-1, 500), Fr(-1, 5000)
target = ys**2 + sp.Rational(-1, 5)*xs*ys + sp.Rational(-1, 50)*ys - (xs**3 + sp.Rational(-3, 50)*xs**2
         + sp.Rational(-1, 500)*xs + sp.Rational(-1, 5000))
assert sp.expand(W - target) == 0
def jinv(a1, a2, a3, a4, a6):
    b2 = a1*a1 + 4*a2; b4 = 2*a4 + a1*a3; b6 = a3*a3 + 4*a6
    b8 = a1*a1*a6 + 4*a2*a6 - a1*a3*a4 + a2*a3*a3 - a4*a4
    c4 = b2*b2 - 24*b4; D = -b2*b2*b8 - 8*b4**3 - 27*b6*b6 + 9*b2*b4*b6
    return c4**3 / D
jE, j50 = jinv(a1, a2, a3, a4, a6), jinv(Fr(1), Fr(0), Fr(1), Fr(-1), Fr(-2))
check("A2 j(E_col) = j(50a1) = -25/2", jE == j50 == Fr(-25, 2), f"j={jE}")

# ---------- A3 ----------
def n_col(p):
    pts = [(1, a, b) for a in range(p) for b in range(p)] + [(0, 1, b) for b in range(p)] + [(0, 0, 1)]
    f = lambda X, z, w: (X**3 + (z+w)*X**2 + (z*z+z*w+w*w)*X + z**3 + z*z*w + z*w*w + w**3) % p
    return sum(1 for P in pts if f(*P) == 0)
def n_50a1(p):
    return 1 + sum(1 for x in range(p) for y in range(p) if (y*y + x*y + y - x**3 + x + 2) % p == 0)
primes = [3, 7, 11, 13, 17, 19, 23, 29, 31]
check("A3 point counts agree at 9 good primes", all(n_col(p) == n_50a1(p) for p in primes),
      str([(p, n_col(p)) for p in primes]))

# ---------- A4 ----------
x = sp.symbols("x0:5")
J = sp.Matrix([[sp.diff(sum(xi**k for xi in x), xi) for xi in x] for k in (1, 2, 3)])
ok = True
for (i, j, k) in [(0, 1, 2), (0, 1, 4), (1, 3, 4)]:
    m = J[:, [i, j, k]].det()
    ok &= sp.expand(m - 6*(x[j]-x[i])*(x[k]-x[i])*(x[k]-x[j])) == 0
check("A4a Jacobian 3x3 minors = 6*Vandermonde", ok)
a, b = sp.symbols("a b")
ok = True
for kk in range(1, 5):   # kk copies of a, 5-kk of b
    eqs = [kk*a**e + (5-kk)*b**e for e in (1, 2, 3)]
    # from e=1: b = -kk a/(5-kk); then e=2 reduces to 5 kk a^2/(5-kk)
    r = sp.simplify(eqs[1].subs(b, -kk*a/(5-kk)))
    ok &= sp.simplify(r - sp.Rational(5*kk, 5-kk)*a**2) == 0
check("A4b at most two distinct values on V(p1,p2,p3) forces 0 (2,3,5 invertible)", ok)

# ---------- Part B (diagnostics only) ----------
from _precision import set_compute_dps  # noqa: E402
set_compute_dps(max(30, mp.dps))
q = +Q_MP; h = q - 1/q; hb = 1 - 1/q
alpha = 1/mpf("137.035999177"); mpi = mpf("139.57039")
print("B1 g_A: 5/4*[2]^2/4 =", mp.nstr(mpf(5)/4*(q+1/q)**2/4, 8), " doc's 5/4*(1+h^2/2) =", mp.nstr(mpf(5)/4*(1+h**2/2), 8))
print("B2 3a/(2pi) ln(m_W/m_e) =", mp.nstr(3*alpha/(2*pi)*log(mpf("80369.2")/mpf("0.51099895")), 6), "(doc: 0.0209)")
x1 = 1/q
# Exact rational generating functions for sum_{m>=0} (2m+1)^2 x1^{2m+1} and sum_{m>=0} x1^{2m+1} (qou-sdx9).
S = x1 * (1 + 6 * x1**2 + x1**4) / (1 - x1**2)**3
T = x1 / (1 - x1**2)
print("B3 Verma sum raw", mp.nstr(S, 6), "normalised", mp.nstr(S/T, 6), "vs (1+q)/hbar^3", mp.nstr((1+q)/hb**3, 7))
print("B4 a*m_pi*3/4 =", mp.nstr(0.75*alpha*mpi, 6), " a*m_pi*[3]/[2]^2 =", mp.nstr(alpha*mpi*(q*q+1+1/q**2)/(q+1/q)**2, 6))
print("B5 strong product =", mp.nstr(mpf("938.272")/q**2*(mpi/mpf("938.272"))**2*2*h/(q+1/q), 6), "MeV (doc: 2.08)")
y3 = (q**4+1)/(q**2+1)**2; y21 = (1-y3)/2
print("B6 y3", mp.nstr(y3, 6), "fid", mp.nstr(y3**2*q**6/(y3**2*q**6+y21**2), 6), "linear", mp.nstr(y3*q**6/(y3*q**6+2*y21), 6))
F_bor = (mpf(MASS_RATIO_P_E_STR)+12)/(2*mpf("206.7682827"))
print("B7 a/(6pi)", mp.nstr(alpha/(6*pi), 6), "vs dk 3.9034e-4; a/(12 pi F_Bor)", mp.nstr(alpha/(12*pi*F_bor), 4), "a/(36pi)", mp.nstr(alpha/(36*pi), 4), "needed rel 2.11e-7")

n_ok = sum(ok for _, ok in results)
print(f"{n_ok}/{len(results)} PASS")
raise SystemExit(0 if n_ok == len(results) else 1)
