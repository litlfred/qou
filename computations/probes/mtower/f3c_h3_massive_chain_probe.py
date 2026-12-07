"""F3c H3: the colour ladder as a massive Kenyon chain on the hyperbolic configuration.

Owner 2026-11-30: "go" (H3, after #10533). Configuration (#10533): P; geodesic g at distance
lam = ln q; X_k on g with d(P, X_k) = d_k = (k+1) lam; beta_k = angle F-P-X_k = pi - 2 al_k.
Pre-registered (exact; nothing tuned):
G1  Unknot ladder T (couplings 1, diagonal [2] = 2 cosh lam) = massive discrete Laplacian on the
    radial lattice of spacing lam: mass^2 = [2] - 2 = 4 sinh^2(lam/2); Green's function on Z
    G(x) = q^{-|x|}/h (finite chain: the exact Dirichlet form); colour values J_k = [k+1] = sinh(d_k)/sinh(lam) (kernel = hyperbolic sine of
    the distance from P).
G2  Pivot-normalised ladder Th = D^{-1/2} T D^{-1/2}: couplings cot al_k = tan(beta_k/2) (Kenyon
    critical weight of a rhombus of angle beta_k at P), diagonal [2]/r_k = [2]^2 sin^2(beta_k/2),
    shunts s_k = diag_k - c_{k-1} - c_k (massive, nonzero); limits c -> 1/q, diag -> 1 + q^-2,
    s -> (1 - 1/q)^2.
G3  A fan (spokes P-X_k, any positive weights s_k) cannot Kron-reduce onto {X_k} to a tridiagonal
    ladder: eliminating P adds s_i s_j / Sum s to EVERY pair (i, j) -> nonzero beyond the
    tridiagonal band for N >= 3 (checked numerically with tan(beta_k/2) spokes and rim couplings).

Run from the repository root:
    python3 computations/probes/mtower/f3c_h3_massive_chain_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X = F3.mp, F3.X
q0, h0 = X.q, X.h
lam = mp.log(q0)
qn = lambda n: (q0 ** n - q0 ** -n) / h0


def main():
    print(f"q0 = {mp.nstr(q0, 25)}  lam = {mp.nstr(lam, 20)}  dps = {mp.mp.dps}")
    # G1
    m2 = qn(2) - 2
    print(f"G1: [2] - 2 = {mp.nstr(m2, 20)};  4 sinh^2(lam/2) = {mp.nstr(4 * mp.sinh(lam / 2) ** 2, 20)}")
    w = max(abs(qn(k + 1) - mp.sinh((k + 1) * lam) / mp.sinh(lam)) for k in range(0, 20))
    print(f"    max |[k+1] - sinh(d_k)/sinh(lam)| (k < 20) = {mp.nstr(w, 3)}")
    Nn = 41; c = Nn // 2
    Tm = mp.matrix(Nn)
    for i in range(Nn):
        Tm[i, i] = qn(2)
        if i + 1 < Nn:
            Tm[i, i + 1] = Tm[i + 1, i] = -1
    Gm = mp.inverse(Tm)
    i1 = lambda i: i + 1                       # 1-based site index
    dirichlet = lambda i, j: (mp.sinh(min(i1(i), i1(j)) * lam) * mp.sinh((Nn + 1 - max(i1(i), i1(j))) * lam)
                              / (mp.sinh(lam) * mp.sinh((Nn + 1) * lam)))
    dev = max(abs(Gm[i, j] - dirichlet(i, j)) for i in range(Nn) for j in range(Nn))
    print(f"    41-site chain: max |T^-1 - sinh(i< lam) sinh((N+1-i>) lam)/(sinh lam sinh((N+1) lam))| = {mp.nstr(dev, 3)}"
          f"; N -> oo limit q^-|x|/(2 sinh lam) = q^-|x|/h (centre value now {mp.nstr(Gm[c, c], 10)} vs 1/h = {mp.nstr(1 / h0, 10)})")
    # G2
    print("G2: pivot-normalised ladder in the hyperbolic angles beta_k:")
    beta = [None] + [mp.acos(mp.tanh(lam) / mp.tanh((k + 1) * lam)) for k in range(1, 40)]
    r = [None] + [qn(k + 1) / qn(k) for k in range(1, 41)]
    wc = wd = mp.mpf(0)
    for k in range(1, 39):
        wc = max(wc, abs(1 / mp.sqrt(r[k] * r[k + 1]) - mp.tan(beta[k] / 2)))
        wd = max(wd, abs(qn(2) / r[k] - qn(2) ** 2 * mp.sin(beta[k] / 2) ** 2))
    print(f"    max |1/sqrt(r_k r_k+1) - tan(beta_k/2)| = {mp.nstr(wc, 3)};  max |[2]/r_k - [2]^2 sin^2(beta_k/2)| = {mp.nstr(wd, 3)}")
    cpl = [mp.tan(beta[k] / 2) for k in range(1, 39)]
    dg = [qn(2) / r[k] for k in range(1, 39)]
    sh = [dg[0] - cpl[0]] + [dg[i] - cpl[i - 1] - cpl[i] for i in range(1, 37)]
    print("    shunts s_k, k = 1..6: " + ", ".join(mp.nstr(s, 10) for s in sh[:6]) + " (massive: nonzero)")
    print(f"    limits: coupling {mp.nstr(cpl[-1], 12)} -> 1/q = {mp.nstr(1 / q0, 12)};  diag {mp.nstr(dg[-1], 12)} -> 1 + q^-2 = "
          f"{mp.nstr(1 + q0 ** -2, 12)};  shunt {mp.nstr(sh[-1], 12)} -> (1 - 1/q)^2 = {mp.nstr((1 - 1 / q0) ** 2, 12)}")
    # G3
    N = 8
    spokes = [mp.tan(beta[k] / 2) for k in range(1, N + 1)]
    L = mp.matrix(N + 1)
    for i, s in enumerate(spokes, start=1):
        L[0, 0] += s; L[i, i] += s; L[0, i] -= s; L[i, 0] -= s
    for i in range(1, N):
        cr = mp.tan(beta[i] / 2)
        L[i, i] += cr; L[i + 1, i + 1] += cr; L[i, i + 1] -= cr; L[i + 1, i] -= cr
    A = mp.matrix([[L[i, j] for j in range(1, N + 1)] for i in range(1, N + 1)])
    b = mp.matrix([L[i, 0] for i in range(1, N + 1)])
    R = A - b * b.T / L[0, 0]
    off = max(abs(R[i, j]) for i in range(N) for j in range(N) if abs(i - j) >= 2)
    print(f"G3: fan Kron-reduced onto the rim (N = {N}): max |entry beyond the tridiagonal band| = {mp.nstr(off, 6)} (> 0: not a ladder)")


if __name__ == "__main__":
    main()
