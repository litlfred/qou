"""F12g (qou-uptl): is the slot product E(x) = prod_m (1 + x q^-(2m+1)) a framed one-strand gas?
Pre-registered in f12g_preregistration.md. Exact sympy over Q(q) for the finite identities;
mpmath at the proton q0 (60 dps) for the infinite ones. No binding numbers.

Run from the repository root:
    python3 computations/probes/mtower/f12g_framed_slot_probe.py
"""
import sympy as sp
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)

qs = sp.symbols("q", positive=True)
hs = qs - 1 / qs
ok = fail = 0


def check(name, c):
    global ok, fail
    print(("  PASS " if c else "  FAIL ") + name)
    ok += bool(c); fail += (not c)


z = lambda e: sp.simplify(sp.cancel(sp.expand(e))) == 0
bq = lambda n: sp.cancel((qs ** n - qs ** -n) / hs)
qfac = lambda j: sp.prod([bq(i) for i in range(1, j + 1)])
K = lambda m: qs ** (-(2 * m + 1))
th = lambda m: qs ** (m * (m + 1))
P = lambda j, t: sp.prod([sum(t ** a for a in range(i)) for i in range(1, j + 1)])
pp = lambda j: sp.prod([1 - qs ** (-2 * i) for i in range(1, j + 1)])

print("== (ii) ribbon / twist ==")
check("K_m = q^-1 theta_(m-1)/theta_m, theta_m = q^(m(m+1)), m = 0..8",
      all(z(K(m) - qs ** -1 * th(m - 1) / th(m)) for m in range(9)))
check("prod_(m<j) K_m = q^(-j^2)  (cumulative twist = abelian Gaussian), j = 0..8",
      all(z(sp.prod([K(m) for m in range(j)]) - qs ** (-j * j)) for j in range(9)))

print("\n== (i) cable / symmetriser normalisation ==")
check("(p;p)_j = q^(-j(j+1)/2) h^j [j]!, j = 0..7", all(z(pp(j) - qs ** sp.Rational(-j * (j + 1), 2) * hs ** j * qfac(j)) for j in range(8)))
check("P_(S_j)(q^2) = q^(j(j-1)/2) [j]!  (Poincare polynomial of S_j)", all(z(P(j, qs ** 2) - qs ** sp.Rational(j * (j - 1), 2) * qfac(j)) for j in range(8)))
check("so x^j q^(-j^2)/(p;p)_j = (x/h)^j / P_(S_j)(q^2), j = 0..7",
      all(z(qs ** (-j * j) / pp(j) - hs ** (-j) / P(j, qs ** 2)) for j in range(8)))
# Hecke symmetriser y_j = sum_w q^l(w) T_w satisfies y_j^2 = P_(S_j)(q^2) y_j (T_i eigenvalue q on it): j = 2 check
T = sp.Matrix([[0, 1], [1, hs]])  # sigma on the 2-dim regular-rep block, eigenvalues q, -1/q (same Hecke relation)
y2 = sp.eye(2) + qs * T
check("j = 2: y = 1 + q sigma satisfies y^2 = P_(S_2)(q^2) y = (1 + q^2) y  (idempotent after dividing by P)",
      all(z(e) for e in (y2 * y2 - (1 + qs ** 2) * y2)))

print("\n== Euler's identity, numerically at proton q0 (60 dps) ==")
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(60, mp.mp.dps))
q = +Q_MP; h = q - 1 / q; p = q ** -2  # proton pin (registry)
E = lambda x: mp.fprod(1 + x * q ** (-(2 * m + 1)) for m in range(4000))
Pn = lambda j: mp.fprod(mp.fsum(q ** (2 * a) for a in range(i)) for i in range(1, j + 1))
ser = lambda x: mp.fsum((x / h) ** j / Pn(j) for j in range(0, 400))
check("E(x) = Sum_j (x/h)^j / P_(S_j)(q^2) at x = 0.3, 1, 2.5", all(abs(E(x) - ser(x)) / E(x) < mp.mpf(10) ** -45 for x in (mp.mpf("0.3"), mp.mpf(1), mp.mpf("2.5"))))

print("\n== (iii) Doob walk weight tau(P_j) vs the cable weight 1/P_(S_j)(q^2) ==")
br = lambda n: (q ** n - q ** -n) / h
r = [br(j + 1) / br(2) ** j * Pn(j) for j in range(0, 8)]
print("  tau(P_j) * P_(S_j)(q^2), j = 0..7: " + " ".join(mp.nstr(v, 8) for v in r))
ratios = [r[j + 1] / r[j] for j in range(7)]
print("  successive ratios (constant iff a fugacity rescaling maps one to the other): " + " ".join(mp.nstr(v, 8) for v in ratios))
check("NOT geometric: the walk's run weights are not E's cable weights for any fugacity",
      max(ratios) / min(ratios) > mp.mpf("1.5"))
print(f"\n  PASS {ok}  FAIL {fail}")
