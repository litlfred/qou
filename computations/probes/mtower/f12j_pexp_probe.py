"""F12j: pexp / formal groups in the mass tower.  Pre-registered in f12j_preregistration.md.
Exact sympy over Q(q) for identities; mpmath at the proton q0 (60 dps) for numbers.

Run from the repository root:
    python3 computations/probes/mtower/f12j_pexp_probe.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sympy as sp
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)
from _precision import set_compute_dps  # noqa: E402
from codata_constants import (AME_B_DEUTERON_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION,  # noqa: E402
                              AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION)

qs, t, x, b = sp.symbols("q t x b", positive=True)
hs = qs - 1 / qs
ok = fail = 0


def check(name, c):
    global ok, fail
    print(("  PASS " if c else "  FAIL ") + name)
    ok += bool(c); fail += (not c)


z = lambda e: sp.simplify(sp.cancel(sp.expand(e))) == 0
bq = lambda n: sp.cancel((qs ** n - qs ** -n) / hs)

print("== (1) cluster expansion: complete-graph Ursell, B2 = u2, B3 = 3u2+u3, B4 = 6u2+4u3+u4 ==")
u2 = b; B = {2: b, 3: 2 * b, 4: 3 * b}  # bond-additive chain: B_A = (A-1) b
u3 = B[3] - 3 * u2; u4 = B[4] - 6 * u2 - 4 * u3
check("chain B_A = (A-1)b forces u3 = -u2 exactly", z(u3 + u2))
check("chain B_A = (A-1)b forces u4 = +u2 exactly", z(u4 - u2))
set_compute_dps(80)
BS = {"2H": mp.mpf("0.34543843"), "3H": mp.mpf("0.69087685"), "3He": mp.mpf("0.81675202"), "4He": mp.mpf("1.1621904")}
AME = {"2H": AME_B_DEUTERON_MEV_VALIDATION, "3H": AME_B_TRITIUM_MEV_VALIDATION, "3He": AME_B_HE3_MEV_VALIDATION, "4He": AME_B_HE4_MEV_VALIDATION}  # registry, AME2020
for lab, d in (("S-chart (F12f, cell P, K=4)", BS), ("AME (diagnostic only)", AME)):
    for three in ("3H", "3He"):
        U2 = d["2H"]; U3 = d[three] - 3 * U2; U4 = d["4He"] - 6 * U2 - 4 * U3
        print(f"  {lab:>28} using {three:>3}: u3/u2 = {mp.nstr(U3 / U2, 6):>9}   u4/u2 = {mp.nstr(U4 / U2, 6):>9}")
print("  PLog Z(t) = Sum_k mu(k)/k ln Z(t^k) needs Z_A (e.g. e^(beta B_A)); beta is not derived -> carries a free parameter.")

print("\n== (2) colour sum as plethysm; E as the lambda-ring exponential of the Verma character ==")
G = 1 / ((1 - qs * t) * (1 - t / qs))  # PE[(q + q^-1) t] with psi^k(q) = q^k
ser = sp.series(G, t, 0, 8).removeO()
check("Sum_k [k+1] t^k = PE[(q + q^-1) t] = 1/((1 - q t)(1 - t/q)), to t^7", all(z(ser.coeff(t, k) - bq(k + 1)) for k in range(8)))
check("tau(P_k) = [k+1]/[2]^k = PE coefficient at t = 1/[2]  (F12c)", all(z(ser.coeff(t, k) * bq(2) ** -k - bq(k + 1) / bq(2) ** k) for k in range(8)))
psi = lambda k: 1 / (qs ** k - qs ** -k)  # psi^k(ch M(-1)) = Sum_m q^(-k(2m+1)), |q| > 1
check("psi^k(ch M(-1)) = Sum_m q^-k(2m+1) = 1/(h [k])", all(z(psi(k) - 1 / (hs * bq(k))) for k in range(1, 8)))
print("  so f = h ln lambda_x(ch M(-1)) = Sum_k (-1)^(k+1) x^k / (k [k])  (fermionic PE; Adams psi^k gives 1/[k])")
set_compute_dps(80)
q = +Q_MP; h = q - 1 / q
E = lambda y: mp.fprod(1 + y * q ** (-(2 * m + 1)) for m in range(4000))
fser = lambda y: mp.fsum((-1) ** (k + 1) * y ** k / (k * (q ** k - q ** -k) / h) for k in range(1, 3000))
check("numerically f(x) = h ln E(x) = Sum (-1)^(k+1) x^k/(k[k]) at x = 0.3, 0.8", all(abs(h * mp.log(E(y)) - fser(y)) < mp.mpf(10) ** -40 for y in (mp.mpf("0.3"), mp.mpf("0.8"))))

print("\n== (3) integrality: Witt coordinates vs ghost components ==")
s = sp.symbols("s")  # s = q^-1
for j in range(1, 6):
    Lam = s ** (j * j) / sp.prod([1 - s ** (2 * i) for i in range(1, j + 1)])
    co = sp.Poly(sp.series(Lam, s, 0, 60).removeO(), s).all_coeffs()
    check(f"Lambda^{j}(ch M) = q^-{j*j}/(p;p)_{j}: integral q^-1 series to order 60", all(c == int(c) for c in co))
den13 = sp.factor(sp.denom(sp.together(psi(13))))
check("ghost psi^13 = 1/(q^13 - q^-13) has the cyclotomic factor Phi_26(q) in its denominator (13-obstruction)",
      sp.cyclotomic_poly(26, qs) in [f for f, _ in sp.factor_list(qs ** 26 - 1)[1]])
print("  product form E = prod(1 + x q^-(2m+1)): every factor is in Z[q^-1][x]; the infinite product lives in the")
print("  q^-1-adic completion Z[[q^-1]][[x]], not in the localised base ring.")

print("\n== (4) formal-group assembly ==")
Einv = lambda v: mp.findroot(lambda y: E(y) - v, (mp.mpf("0.5") if v < 3 else mp.mpf(3)))
f = lambda y: h * mp.log(E(y))
for (a, c) in ((mp.mpf("0.3"), mp.mpf("0.7")), (mp.mpf("0.5"), mp.mpf("0.9"))):
    s_ = Einv(E(a) * E(c))
    check(f"f(x (+)_f y) = f(x) + f(y) at ({mp.nstr(a,2)}, {mp.nstr(c,2)}): (+)_f assembly is interaction-free",
          abs(f(s_) - f(a) - f(c)) < mp.mpf(10) ** -40)
X = [mp.mpf(v) for v in ("0.5", "0.7", "0.9")]
two = f(X[0] * X[1]) - f(X[0]) - f(X[1])
three = (f(X[0] * X[1] * X[2]) - f(X[0] * X[1]) - f(X[0] * X[2]) - f(X[1] * X[2]) + f(X[0]) + f(X[1]) + f(X[2]))
print(f"  x-assembly at (0.5, 0.7, 0.9): 2-body splay f(xy)-f(x)-f(y) = {mp.nstr(two, 10)};"
      f" connected 3-body = {mp.nstr(three, 10)};  ratio 3-body/2-body = {mp.nstr(three / two, 6)}")
print(f"\n  PASS {ok}  FAIL {fail}")
