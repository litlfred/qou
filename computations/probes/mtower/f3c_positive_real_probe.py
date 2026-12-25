"""F3c: is the ladder's driving-point impedance positive-real? (Brune / Foster / Cauer)

Lead assignment 2026-11-30 (complex geometry, lead 1). Pre-registered; basis- and gauge-free.
PR1  General: for a real symmetric A >= 0 and unit e, Z(s) = <e,(1 + sA)^-1 e>
     = Sum_j w_j/(1 + s lambda_j), w_j = <e,u_j>^2 >= 0, lambda_j >= 0. Each term is the impedance
     of a parallel RC cell (R = w_j, C = lambda_j/w_j), so Z is positive-real (an RC impedance):
     analytic on Re s > 0, real on the real axis, Re Z(s) > 0 there. Negative Kirchhoff shunts of
     the tridiagonal gauge are therefore NOT an obstruction to a passive realisation.
PR2  F10b's Haar ladder J: Z(x) = <e0,(1 + xJ)^-1 e0> = Int dmu(z)/(1 + xz), mu = Sum (1-p) p^k
     delta_{p^k}: in the variable x/q an infinite Foster-I RC network (series of parallel RC cells),
     R_k = (1-p) p^k, R_k C_k = p^k / q, i.e. C_k = 1/(q (1-p)); all elements positive.
     By Kron recursion det(1 + xJ) = prod_n 1/Z_n(x), Z_n the driving point of the tail J_{>=n}
     (each PSD, hence positive-real), so f(x) = -h Sum_n ln Z_n(x/q): the polylog is the sum of logs
     of positive-real driving-point impedances of nested passive RC networks (truncation check).
PR3  The unknot colour ladder T_K = tridiag([2]; 1), K = 1..4: Z_K(s) exact in Q(q)(s) (sympy),
     Cauer expansion at s = oo (shunt C, series R, ...); report every element as a rational function
     of q, its sign at q0, and whether it is positive for all q > 1. Spot check Re Z > 0 at complex s.

Run from the repository root:
    python3 computations/probes/mtower/f3c_positive_real_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402
import sympy as sp  # noqa: E402

mp, X, M = F3.mp, F3.X, F3.M
q0, h0 = X.q, X.h
f = M.tower_term_li2q


def main():
    print(f"q0 = {mp.nstr(q0, 25)}  dps = {mp.mp.dps}")
    # PR2 truncation check of f = -h Sum_n ln Z_n(x/q) on the Haar ladder (Stieltjes, as F10b)
    import f3c_passivity_probe as P
    with mp.workdps(3 * mp.mp.dps):
        p = q0 ** -2
        nodes = [p ** k for k in range(900)]
        a, b = P.stieltjes(nodes, [(1 - p) * t for t in nodes], 60)
        n = 60
        J = mp.matrix(n)
        for i in range(n):
            J[i, i] = a[i]
            if i + 1 < n:
                J[i, i + 1] = J[i + 1, i] = b[i]
        x = mp.mpf(1)
        tot = mp.mpf(0)
        for k in range(n):
            Jt = J[k:n, k:n]
            A = mp.eye(n - k) + x / q0 * Jt
            e0 = mp.matrix([1] + [0] * (n - k - 1))
            Zk = (mp.lu_solve(A, e0))[0]
            tot += -mp.log(Zk)
        ld = mp.log(mp.det(mp.eye(n) + x / q0 * J))
        print(f"PR2: -Sum_n ln Z_n(x/q) - ln det(1 + xJ/q) = {mp.nstr(tot - ld, 3)}  (Kron recursion, n = {n});"
              f"  h ln det = {mp.nstr(h0 * ld, 15)} vs f(1) = {mp.nstr(f(mp.mpf(1)), 15)} (F10b truncation)")
        Zh = mp.fsum((1 - p) * t / (1 + x / q0 * t) for t in nodes)
        print(f"     Foster check: Z_0(x/q) = Sum (1-p)p^k/(1 + x p^k/q) = {mp.nstr(Zh, 20)}  vs ladder {mp.nstr(mp.lu_solve(mp.eye(n) + x / q0 * J, mp.matrix([1] + [0] * (n - 1)))[0], 20)}")

    # PR3 exact Cauer expansion of the unknot colour ladder
    q, s = sp.symbols("q s", positive=True)
    b2 = q + 1 / q
    for K in range(1, 5):
        T = sp.Matrix(K, K, lambda i, j: b2 if i == j else (1 if abs(i - j) == 1 else 0))
        Ms = sp.eye(K) + s * T
        Z = sp.cancel(Ms.adjugate()[0, 0] / Ms.det())
        elems = []
        fz = Z
        for _ in range(2 * K + 2):
            y = sp.cancel(1 / fz)
            c = sp.limit(y / s, s, sp.oo)
            y = sp.cancel(y - c * s)
            elems.append(("C", sp.factor(c)))
            if y == 0:
                break
            zz = sp.cancel(1 / y)
            r = sp.limit(zz, s, sp.oo)
            zz = sp.cancel(zz - r)
            elems.append(("R", sp.factor(r)))
            if zz == 0:
                break
            fz = zz
        # positivity for q > 1: substitute q = 1 + t, check numerator/denominator coefficients >= 0
        t = sp.symbols("t", positive=True)
        signs = []
        for kind, v in elems:
            num, den = sp.fraction(sp.together(v.subs(q, 1 + t)))
            pn, pd = sp.Poly(sp.expand(num), t), sp.Poly(sp.expand(den), t)
            allpos = all(cf >= 0 for cf in pn.coeffs()) and all(cf >= 0 for cf in pd.coeffs())
            signs.append(allpos)
        vals = [mp.nstr(mp.mpf(str(sp.N(v.subs(q, sp.Rational(str(q0))), 40))), 10) for _, v in elems]
        print(f"PR3 K = {K}: Cauer elements {[(k, str(v)) for k, v in elems]}")
        print(f"         at q0: {list(zip([k for k, _ in elems], vals))};  all coefficients >= 0 in t = q - 1 (positive for every q > 1): {all(signs)}")
        # spot check Re Z > 0
        Zf = sp.lambdify((q, s), Z, "mpmath")
        pts = [mp.mpc(0.3, 5), mp.mpc(2, -1), mp.mpc(0.01, 100)]
        print(f"         Re Z at s = 0.3+5i, 2-i, 0.01+100i: {[mp.nstr(mp.re(Zf(q0, z)), 8) for z in pts]}")


if __name__ == "__main__":
    main()
