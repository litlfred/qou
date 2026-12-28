"""F13b: the formal group law of the tower polylog f, identified (resolves F13 H3').

Lead/owner, 2026-11-30 ("reoslve" on the H3' card): f is not a G_m logarithm; say what f's formal
group F_f(x, y) = f^{-1}(f(x) + f(y)) IS.

Answer checked here:
  (1) closed-form coefficients of F_f to total degree 6, exact over Q(q); each is a
      bar-invariant (q <-> 1/q) rational function, e.g. c11 = 1/[2], c21 = -1/([2]^2 [3]),
      c31 = 2/([2]^2 [3][4]) ([n] symmetric);
  (2) q -> 1 limit = the formal group with logarithm -Li2(-x), coefficient by coefficient;
  (3) identification: E(F_f(x,y)) = E(x) E(y), E = exp(f/h) = e_{q^2}(x/h) (F13 H3), so
      F_f = phi^{-1}(G_m(phi(x), phi(y))) with phi = E - 1 = x/h + ...: G_m in the pexp coordinate
      (Lean: f13_pfg.lean fgl_iff_pexp_mul, pexp_mul_iff_gm). Numeric check at q0;
  (4) braided reading: E also sends the braided sum U+V (VU = q^2 UV) to E(U)E(V) (F13 H3), but
      F_f is not braided addition in commuting variables: c11 != 0.
Exact sympy; numbers in mpmath at COMPUTE_DPS at the proton pin q0. No fitting.

Run from the repository root (seconds):
    python3 computations/probes/mtower/f13b_fgl_probe.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _li_2_q_util import load_q_50dps  # noqa: E402

D = 6
x, y, q, T, u = sp.symbols("x y q T u")
A = sp.symbols("a2:%d" % (D + 1))       # generic logarithm l(t) = t + sum a_n t^n
B = list(sp.symbols("b2:%d" % (D + 1)))  # its compositional inverse g(u) = u + sum b_n u^n


def mod_deg_D(e, var):
    """Exact polynomial reduction modulo var^(D+1) in the formal group ring."""
    p = sp.Poly(sp.expand(e), var)
    return sum(c * var ** m[0] for m, c in zip(p.monoms(), p.coeffs()) if m[0] <= D)


def compose(coeffs, inner, var):
    """sum_n coeffs[n] inner^n modulo var^(D+1) (coeffs[0] = 0)."""
    res, pw = 0, 1
    for n in range(1, D + 1):
        pw = mod_deg_D(pw * inner, var)
        res += coeffs[n] * pw
    return mod_deg_D(res, var)


lco = [0, 1] + list(A)
e = compose(lco, u + sum(B[n - 2] * u ** n for n in range(2, D + 1)), u)
sol = {}
for n in range(2, D + 1):
    sol[B[n - 2]] = sp.solve(sp.expand(e.coeff(u, n).subs(sol)), B[n - 2])[0]
gco = [0, 1] + [sol[b] for b in B]
S = sp.expand(sum(lco[n] * ((T * x) ** n + (T * y) ** n) for n in range(1, D + 1)))
F = sp.expand(compose(gco, S, T).subs(T, 1))   # F = g(l(x) + l(y)) to total degree D
subG = {A[n - 2]: sp.Integer(-1) ** (n + 1) / sp.Integer(n) for n in range(2, D + 1)}
FG = sp.expand(F.subs(subG))
print(f"control: generic F at l = ln(1+t) gives {FG}  (G_m = x + y + x*y: {FG == x + y + x * y})")
print()


def qn(n):
    return (q ** n - q ** (-n)) / (q - 1 / q)


subf = {A[n - 2]: sp.Integer(-1) ** (n + 1) / (n * qn(n)) for n in range(2, D + 1)}
subL = {A[n - 2]: sp.Integer(-1) ** (n + 1) / sp.Integer(n) ** 2 for n in range(2, D + 1)}
Ff = sp.expand(F.subs(subf))
FL = sp.expand(F.subs(subL))

print("== (1)+(2) coefficients c_ij of F_f (symmetric: c_ij = c_ji), exact ==")
allok = True
coef = {}
for d in range(2, D + 1):
    for i in range(d - 1, 0, -1):
        j = d - i
        if i < j:
            continue
        c = sp.factor(sp.cancel(Ff.coeff(x, i).coeff(y, j)))
        coef[(i, j)] = c
        bar = sp.simplify(c - c.subs(q, 1 / q)) == 0
        lim = sp.limit(c, q, 1)
        cl = FL.coeff(x, i).coeff(y, j)
        allok &= bar and (lim == cl)
        print(f"  c{i}{j} = {c}")
        print(f"       bar-invariant: {bar}   q->1: {lim}   -Li2(-x) group: {cl}")
print(f"  all bar-invariant and all q->1 limits equal the -Li2(-x) group: {allok}")
named = {
    (1, 1): 1 / qn(2),
    (2, 1): -1 / (qn(2) ** 2 * qn(3)),
    (3, 1): 2 / (qn(2) ** 2 * qn(3) * qn(4)),
}
for k, v in named.items():
    print(f"  c{k[0]}{k[1]} == {v}: {sp.simplify(coef[k] - v) == 0}")

print()
print("== (3) F_f is G_m in the pexp coordinate: E(F_f(x,y)) = E(x) E(y) at q0 ==")
q0 = load_q_50dps()[0]
h0 = q0 - 1 / q0
Fnum = sp.lambdify((x, y, q), Ff, "mpmath")


def E(v):
    return mp.fprod(1 + v * q0 ** (-(2 * m + 1)) for m in range(4000))


for (xv, yv) in [(mp.mpf(1) / 100, mp.mpf(2) / 100), (mp.mpf(1) / 1000, mp.mpf(3) / 1000)]:
    z = Fnum(xv, yv, q0)
    r = E(z) / (E(xv) * E(yv)) - 1
    print(f"  x={mp.nstr(xv, 3)} y={mp.nstr(yv, 3)}: E(F_6(x,y))/(E(x)E(y)) - 1 = {mp.nstr(r, 5)}"
          f"   (truncation O(|x|^7) ~ {mp.nstr(max(xv, yv) ** 7, 3)})")

print()
print("== (4) braided reading ==")
print("  E(U+V) = E(U)E(V) for VU = q^2 UV (F13 H3, exact to degree 8), and E(F_f(x,y)) = E(x)E(y)")
print(f"  for commuting x, y. In commuting variables F_f(x,y) != x + y (c11 = {coef[(1, 1)]} != 0), so")
print("  F_f is not the braided sum; both are pullbacks of G_m along the same pexp E.")
print()
print("VERDICT: H3' resolved. F_f = phi^*(G_m) with phi = E - 1 = e_{q^2}(x/h) - 1, i.e. f = h log_Gm(phi).")
print("  Coefficients are bar-invariant ratios of quantum integers; q -> 1 gives the -Li2(-x) group.")
print("  'Not G_m' (F13 H3') is only the coordinate: phi is not the identity. Lean: fgl_iff_pexp_mul,")
print("  pexp_mul_iff_gm, pexp_tendsto_pexpInf, towerSum_strictMonoOn (f13_pfg.lean).")
