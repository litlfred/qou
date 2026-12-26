"""F3c: pivots and passivity of F10b's ladder J (Jacobi matrix of the SU_q(2) Haar measure).

Lead assignment 2026-11-30 (owner: "The last question is whether the polylog is that circuit's
log-determinant.--> work on it."). F10b (claude/mtower-f10-suq2-haar, f10b_network_probe):
f(x) = h ln det(1 + xJ/q), J the little q-Jacobi (a = b = 1) ladder, spec J = {p^k}, p = q^-2;
in the sign gauge its Kirchhoff shunts s_n = a_n - b_{n-1} - b_n are negative (n >= 1).
Pre-registered (exact arithmetic, truncation n = NJ of the Stieltjes ladder, J built as F10b does):
P1  Pivots. Can the LDL^T pivots of 1 + xJ/q equal 1 + x q^{-(2m+1)} for some derived x and some
    node order? The first pivot is 1 + x a_0/q; it would need a_0 = p^m for some m.
P2  Gauge. Every determinant-preserving SYMMETRIC diagonal similarity of a symmetric tridiagonal
    matrix is a sign gauge (s_i s_{i+1}^-1 = s_{i+1} s_i^-1 forces s_i^2 = s_{i+1}^2), which leaves
    a_n and |b_n|, hence the shunts, unchanged: J is passive in no such gauge.
P3  Congruence. J (sign gauge) is a Z-matrix and positive definite, so a nonsingular M-matrix;
    v = J^-1 1 > 0 and S = diag(v) give S J S with row sums v_i (Jv)_i = v_i > 0: a PASSIVE
    Kirchhoff network (conductances v_i v_{i+1} b_i, nonnegative shunts). Then exactly
        det(1 + xJ/q) = det(S^2 + x SJS/q) / det(S^2),
    a ratio of rooted spanning-forest counts (matrix-forest theorem) with x-independent ground
    conductances S^2. So f = h ln(forest count ratio) of a passive network: a passive form EXISTS,
    by congruence, not by a det-preserving gauge.

Run from the repository root:
    python3 computations/probes/mtower/f3c_passivity_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X, M = F3.mp, F3.X, F3.M
q, h = X.q, X.h
f = M.tower_term_li2q
p = q ** -2
NODES, NJ = 900, 40


def stieltjes(nodes, weights, n):
    """As F10b (f10b_network_probe.stieltjes)."""
    a, b = [], []
    pk_prev = [mp.mpf(0)] * len(nodes); pk = [mp.mpf(1)] * len(nodes); norm_prev = None
    for k in range(n):
        norm = mp.fsum(w * v * v for w, v in zip(weights, pk))
        ak = mp.fsum(w * t * v * v for w, t, v in zip(weights, nodes, pk)) / norm
        bk = mp.mpf(0) if norm_prev is None else norm / norm_prev
        a.append(ak); b.append(mp.sqrt(bk))
        nxt = [(t - ak) * v - bk * u for t, v, u in zip(nodes, pk, pk_prev)]
        pk_prev, pk, norm_prev = pk, nxt, norm
    return a, b[1:]


def main():
    with mp.workdps(3 * mp.mp.dps):
        _run_main()


def _run_main():
    nodes = [p ** k for k in range(NODES)]
    a, b = stieltjes(nodes, [(1 - p) * t for t in nodes], NJ)
    n = NJ
    J = mp.matrix(n)
    for i in range(n):
        J[i, i] = a[i]
        if i + 1 < n:
            J[i, i + 1] = J[i + 1, i] = -b[i]          # sign gauge: Z-matrix
    print(f"q0 = {mp.nstr(q, 25)}  dps = {mp.mp.dps}  ladder n = {n}")

    print("== P1: pivots ==")
    ks = [mp.nstr(mp.log(a[0]) / mp.log(p), 12)]
    print(f"  a_0 = {mp.nstr(a[0], 20)};  log_p a_0 = {ks[0]} (not an integer: no m with a_0 = p^m)")
    x = mp.mpf(1)
    A = mp.eye(n) + x / q * J
    piv = []; d_prev = None
    for i in range(n):
        d = A[i, i] - (A[i, i - 1] ** 2 / d_prev if i else 0)
        piv.append(d); d_prev = d
    fac = sorted([1 + x * q ** (-(2 * m + 1)) for m in range(n)], reverse=True)
    print("  x = 1: pivots d_0..4 = " + ", ".join(mp.nstr(v, 10) for v in piv[:5]))
    print("         factors 1 + q^-(2m+1), m = 0..4 = " + ", ".join(mp.nstr(v, 10) for v in fac[:5]))
    print(f"         prod pivots / prod factors (n = {n}) = {mp.nstr(mp.fprod(piv) / mp.fprod(fac), 12)}"
          f"  (-> 1 as n -> oo; the pivots are not the factors individually)")

    print("== P2: shunts are invariant under every det-preserving symmetric gauge ==")
    s = [a[i] - (b[i - 1] if i else 0) - (b[i] if i < n - 1 else 0) for i in range(n)]
    print(f"  shunts s_0..4 = " + ", ".join(mp.nstr(v, 8) for v in s[:5])
          + f";  negative: {sum(1 for v in s[:-1] if v < 0)} of {n - 1}")

    print("== P3: passive form by congruence S = diag(J^-1 1) ==")
    v = mp.lu_solve(J, mp.matrix([1] * n))
    print(f"  min v_i = {mp.nstr(min(v), 10)} (> 0: M-matrix)")
    S = mp.diag(v)
    L = S * J * S
    rows = [mp.fsum(L[i, j] for j in range(n)) for i in range(n)]
    offneg = all(L[i, j] <= 0 for i in range(n) for j in range(n) if i != j)
    print(f"  SJS: off-diagonals <= 0: {offneg};  min shunt (row sum) = {mp.nstr(min(rows), 10)}"
          f";  max |row_i - v_i| = {mp.nstr(max(abs(rows[i] - v[i]) for i in range(n)), 3)}")
    worst = mp.mpf(0)
    for x in (mp.mpf("0.3"), mp.mpf(1), mp.mpf("2.5")):
        lhs = mp.det(mp.eye(n) + x / q * J)
        rhs = mp.det(S * S + x / q * L) / mp.det(S * S)
        worst = max(worst, abs(lhs - rhs) / lhs)
        print(f"  x = {x}: h ln det(1 + xJ/q) = {mp.nstr(h * mp.log(lhs), 18)}  "
              f"h ln[det(S^2 + x SJS/q)/det S^2] = {mp.nstr(h * mp.log(rhs), 18)}  f(x) = {mp.nstr(f(x), 18)}")
    print(f"  max relative |det - forest ratio| = {mp.nstr(worst, 3)} (identity exact); "
          f"truncation error vs f is F10b's (n = {n})")


if __name__ == "__main__":
    main()
