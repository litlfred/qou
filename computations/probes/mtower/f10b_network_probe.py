"""Front F10b (epic qou-mfx2, PR #10489): is f = -Li_2^q(-x) = Tr ln(1+xK)/Tr K the log-determinant
of an electrical ladder, and is the q-difference f(qx) - f(x/q) = h ln(1+x) one Kron rung?

Owner question (relayed via F3c): "does this connect with the polylog and elecrtical network work".
Pre-registered (nothing tuned; q = q0 proton pin, mpmath):
  N1  Ladder. The Haar measure mu = Sum_k (1-p) p^k delta_{p^k} (p = q^-2) has a Jacobi matrix J
      (three-term recurrence of its orthogonal polynomials = little q-Jacobi a = b = 1), a
      tridiagonal "ladder" with spec J = {p^k}. Then K = J/q on M(-1) up to unitary equivalence and
      f(x) = h ln det(1 + x J/q). Check on the Stieltjes/Lanczos truncation.
  N2  Is J (after the gauge (-1)^n that flips the off-diagonal sign) a Dirichlet Kirchhoff
      operator: off-diagonals -c_n (c_n > 0 conductances) and shunts s_n = a_n - c_{n-1} - c_n >= 0?
  N3  Kron. Eliminating input node 0 (Schur complement / Cramer):
          det(1 + xJ) / det(1 + xJ_{>=1}) = 1/Z(x),   Z(x) = <e0,(1+xJ)^-1 e0> = H(1/(1+x zeta)),
      the Cauer input impedance = the Stieltjes transform of the Haar measure. The q-difference
      needs det(1+xJ)/det(1+x pJ) = 1+x. A Kron rung would need J_{>=1} ~ pJ, i.e. 1/Z = 1+x, i.e.
      mu = delta_1 (node 0 disconnected). Test 1/Z against 1+x.
  N4  #10498 ASEP R3/A9: the same product is the blocking-measure grand partition function of an
      exclusion gas on sites y + 1/2. Read the q-difference there: shifting the half-line by one site.

Run from the repository root:
    python3 computations/probes/mtower/f10b_network_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "computations" / "probes" / "local_hamiltonian"))
import exact_atom_trace as X  # noqa: E402  (sets COMPUTE_DPS; q0)

mp, M = X.mp, X.M
q = X.q
h = q - 1 / q
p = q ** -2
NODES = 900          # p^900 ~ 1e-81: truncation of the measure below working precision
NJ = 60              # ladder length kept


def e(v, d=20):
    return mp.nstr(v, d)


def stieltjes(nodes, weights, n):
    """Recurrence coefficients (a_k, b_k) of the discrete measure (Stieltjes procedure)."""
    a, b = [], []
    pk_prev = [mp.mpf(0)] * len(nodes)
    pk = [mp.mpf(1)] * len(nodes)
    norm_prev = None
    for k in range(n):
        norm = mp.fsum(w * v * v for w, v in zip(weights, pk))
        ak = mp.fsum(w * t * v * v for w, t, v in zip(weights, nodes, pk)) / norm
        bk = mp.mpf(0) if norm_prev is None else norm / norm_prev
        a.append(ak)
        b.append(mp.sqrt(bk))
        nxt = [(t - ak) * v - bk * u for t, v, u in zip(nodes, pk, pk_prev)]
        pk_prev, pk, norm_prev = pk, nxt, norm
    return a, b[1:]


def jacobi(a, b):
    n = len(a)
    J = mp.matrix(n, n)
    for i in range(n):
        J[i, i] = a[i]
        if i + 1 < n:
            J[i, i + 1] = J[i + 1, i] = b[i]
    return J


def main():
    print(f"q = {e(q, 25)}  h = {e(h)}  dps = {mp.mp.dps}")
    with mp.workdps(3 * mp.mp.dps):  # the Stieltjes procedure loses digits; compute high, report at outer dps
        nodes = [p ** k for k in range(NODES)]
        weights = [(1 - p) * t for t in nodes]
        a, b = stieltjes(nodes, weights, NJ)
        J = jacobi(a, b)
        one = mp.eye(NJ)

        print("\n== N1: ladder J (Jacobi matrix of the Haar measure), f = h ln det(1 + xJ/q) ==")
        print("  a_0..3 = " + ", ".join(e(v, 15) for v in a[:4]))
        print("  b_0..3 = " + ", ".join(e(v, 15) for v in b[:4]))
        for x in (mp.mpf("0.3"), mp.mpf(1), mp.mpf("2.5")):
            ld = h * mp.log(mp.det(one + x / q * J))
            print(f"  x = {x}: h ln det(1 + xJ/q) [{NJ} rungs] = {e(ld)}   f = {e(M.tower_term_li2q(x))}"
                  f"   diff {e(ld - M.tower_term_li2q(x), 3)}")

        print("  truncation convergence at x = 1 (Gauss-quadrature nodes of J_n -> spec J = {p^k}):")
        for n in (15, 30, 45, 60):
            Jn = jacobi(a[:n], b[:n - 1])
            d = h * mp.log(mp.det(mp.eye(n) + Jn / q)) - M.tower_term_li2q(mp.mpf(1))
            print(f"    n = {n}: diff {e(d, 3)}")
        print("  (J is bounded and the moment problem is determinate, so J = multiplication by zeta on L^2(mu)")
        print("   and det(1 + xJ/q) = prod_k (1 + x q^-(2k+1)) exactly for the infinite ladder.)")
        print("\n== N2: Kirchhoff form of the gauged ladder (off-diag -b_n, shunt s_n = a_n - b_{n-1} - b_n) ==")
        shunts = [a[n] - (b[n - 1] if n else 0) - (b[n] if n < NJ - 1 else 0) for n in range(NJ)]
        neg = [n for n, s in enumerate(shunts[:NJ - 1]) if s < 0]
        print("  s_0..5 = " + ", ".join(e(s, 10) for s in shunts[:6]))
        print(f"  negative shunts among first {NJ - 1} nodes: {len(neg)} (first: {neg[:5]})")
        print("  closed forms checked: a_n, b_n^2 vs little q-Jacobi (a=b=1) recurrence below")
        worst = mp.mpf(0)
        for n in range(10):
            # monic little q-Jacobi recurrence (Koekoek-Swarttouw 14.12.4 with a = b = 1, base p)
            An = p ** n * (1 - p ** (n + 1)) ** 2 / ((1 - p ** (2 * n + 1)) * (1 - p ** (2 * n + 2)))
            Cn = p ** n * (1 - p ** n) ** 2 / ((1 - p ** (2 * n)) * (1 - p ** (2 * n + 1))) if n else 0
            worst = max(worst, abs(a[n] - (An + Cn)))
            if n:
                An1 = p ** (n - 1) * (1 - p ** n) ** 2 / ((1 - p ** (2 * n - 1)) * (1 - p ** (2 * n)))
                worst = max(worst, abs(b[n - 1] ** 2 - An1 * Cn))
        print(f"  max |a_n - (A_n + C_n)|, |b_n^2 - A_(n-1) C_n|, n < 10: {e(worst, 3)}")

        print("\n== N3: Kron rung at the input node vs the q-difference ==")
        for x in (mp.mpf("0.3"), mp.mpf(1), mp.mpf("2.5")):
            Minv = mp.inverse(one + x * J)
            Z = Minv[0, 0]
            ZH = mp.fsum(w / (1 + x * t) for w, t in zip(weights, nodes))
            Jm = mp.matrix(NJ - 1, NJ - 1)
            for i in range(NJ - 1):
                for j in range(NJ - 1):
                    Jm[i, j] = J[i + 1, j + 1]
            ratio = mp.det(one + x * J) / mp.det(mp.eye(NJ - 1) + x * Jm)
            qd = mp.det(one + x * J) / mp.det(one + x * p * J)
            print(f"  x = {x}: Z = {e(Z)} = H(1/(1+x zeta)) {e(ZH)} (diff {e(Z - ZH, 3)})")
            print(f"     Kron ratio det/det_(>=1) = 1/Z = {e(ratio)};  q-difference det(1+xJ)/det(1+xpJ) = {e(qd)};"
                  f"  1+x = {e(1 + x)}")
        print("  -> 1/Z != 1+x: the q-difference step is NOT the Kron rung of this (connected) ladder.")
        print("     It removes the top EIGENVALUE (a spectral Darboux/Christoffel step, the p-dilation")
        print("     self-similarity of the Jackson measure), not the input NODE. Lean: kron_rung_forces_point_mass.")

        print("\n== N4: #10498 ASEP R3/A9 reading ==")
        print("  Xi(x) = prod_y (1 + x q^-(1+2y)) on sites y = 0,1,2,... (exclusion gas, energies y + 1/2).")
        x = mp.mpf(1)
        Xi = lambda xx: mp.fprod(1 + xx * q ** -(1 + 2 * y) for y in range(2000))
        print(f"  Xi(qx)/Xi(x/q) = {e(Xi(q * x) / Xi(x / q))}   1+x = {e(1 + x)}")
        print("  -> the q-difference = the gas on the half-line vs the same gas with site y = 0 removed")
        print("     (fugacity rescaled by q^-2 = one-site shift); site 0 holds the factor (1+x).")


if __name__ == "__main__":
    main()
