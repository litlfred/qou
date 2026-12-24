"""F3c: does the R2 rhombic strip Kron-reduce EXACTLY to the colour ladder? (timeboxed, 1 h)

Lead 2026-11-30. CAVEAT stated up front: "rung track direction = 2 al_k" (R2) is a CHOSEN rule; a
positive result would read "a flat strip exists whose network reduces to the ladder", not "the
embedding is derived". Pre-registered (exact arithmetic, mpmath):
Strip quad-graph: rows u_k, m_k, d_k (k = 0..N); L-row rhombi A_k = (u_{k-1}, u_k, m_k, m_{k-1}),
R-row rhombi B_k = (m_{k-1}, m_k, d_k, d_{k-1}). Bipartite colour: u_k, d_k ~ (-1)^k, m_k ~ (-1)^{k+1}.
Each rhombus contributes one diagonal to the primal graph (black = colour +1) and one to the dual.
Conductances (Kenyon): the A_k primal diagonal carries tan al_k or cot al_k, the B_k primal diagonal
cot al_k or tan al_k (4 assignments; the dual diagonal carries the reciprocal). For the primal and
the dual graph, Kron-reduce onto each row's vertices (u, m, d) and compare the reduced Laplacian with
the targets, after ONE overall scale fixed on the first coupling:
  T  = unknot ladder: couplings 1, diagonal [2];
  Th = pivot-normalised ladder: couplings cot al_j, diagonal [2]/r_j.
Verdict: exact iff all couplings and all diagonal entries agree (residual < 1e-30); else refuted-(a),
with the minimal residual.

Run from the repository root:
    python3 computations/probes/mtower/f3c_strip_kron_probe.py
"""
import sys
from itertools import product
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X = F3.mp, F3.X
q0, h0 = X.q, X.h
qn = lambda n: (q0 ** n - q0 ** -n) / h0
N = 12


def build(primal, swapA, swapB):
    al = {k: mp.acos(mp.sqrt(qn(k) / (qn(2) * qn(k + 1)))) for k in range(1, N + 1)}
    col = {}
    for k in range(N + 1):
        col[("u", k)] = (-1) ** k; col[("d", k)] = (-1) ** k; col[("m", k)] = (-1) ** (k + 1)
    want = 1 if primal else -1
    edges = []
    for k in range(1, N + 1):
        tA, tB = mp.tan(al[k]), 1 / mp.tan(al[k])
        if swapA: tA = 1 / tA
        if swapB: tB = 1 / tB
        if not primal: tA, tB = 1 / tA, 1 / tB
        for rhombus, c in (((("u", k - 1), ("u", k), ("m", k), ("m", k - 1)), tA),
                           ((("m", k - 1), ("m", k), ("d", k), ("d", k - 1)), tB)):
            a, b, cc, d = rhombus
            for x, y in ((a, cc), (b, d)):          # the two diagonals
                if col[x] == want and col[y] == want:
                    edges.append((x, y, c))
    verts = sorted({v for e in edges for v in e[:2]})
    idx = {v: i for i, v in enumerate(verts)}
    L = mp.matrix(len(verts))
    for x, y, c in edges:
        i, j = idx[x], idx[y]
        L[i, i] += c; L[j, j] += c; L[i, j] -= c; L[j, i] -= c
    return L, verts, idx


def kron(L, keep):
    n = L.rows
    drop = [i for i in range(n) if i not in keep]
    A = mp.matrix([[L[i, j] for j in keep] for i in keep])
    if not drop:
        return A
    B = mp.matrix([[L[i, j] for j in drop] for i in keep])
    D = mp.matrix([[L[i, j] for j in drop] for i in drop])
    return A - B * mp.inverse(D) * B.T


def targets(n):
    T = mp.matrix(n); Th = mp.matrix(n)
    r = [qn(j + 1) / qn(j) for j in range(1, n + 2)]
    for j in range(n):
        T[j, j] = qn(2); Th[j, j] = qn(2) / r[j]
        if j + 1 < n:
            T[j, j + 1] = T[j + 1, j] = -1
            c = 1 / mp.sqrt(r[j] * r[j + 1])
            Th[j, j + 1] = Th[j + 1, j] = -c
    return {"T": T, "Th": Th}


def main():
    with mp.workdps(40):
        print(f"q0 = {mp.nstr(q0, 25)}  dps = {mp.mp.dps}  N = {N} rungs")
        best = None
        for primal, sA, sB in product((True, False), (False, True), (False, True)):
            L, verts, idx = build(primal, sA, sB)
            for row in ("u", "m", "d"):
                keep = [idx[v] for v in verts if v[0] == row]
                if len(keep) < 3:
                    continue
                Rm = kron(L, keep)
                n = Rm.rows
                for tn, Tm in targets(n).items():
                    lam = Tm[0, 1] / Rm[0, 1] if Rm[0, 1] != 0 else mp.mpf(0)
                    if lam == 0:
                        continue
                    res = max(abs(lam * Rm[i, j] - Tm[i, j]) for i in range(n) for j in range(n))
                    # also compare couplings only (shunts free)
                    resc = max(abs(lam * Rm[i, i + 1] - Tm[i, i + 1]) for i in range(n - 1))
                    tag = f"{'primal' if primal else 'dual'} A{'cot' if sA else 'tan'} B{'tan' if sB else 'cot'} row {row} -> {tn}"
                    if best is None or res < best[0]:
                        best = (res, resc, tag, n)
                    print(f"  {tag:<40} n = {n:2d}: max |lam R - T| = {mp.nstr(res, 6)};  couplings only = {mp.nstr(resc, 6)}")
        print(f"BEST: {best[2]} (n = {best[3]}): full residual {mp.nstr(best[0], 6)}, couplings-only {mp.nstr(best[1], 6)}"
              f" -> {'EXACT' if best[0] < mp.mpf(10) ** -30 else 'REFUTED-(a)'}")


if __name__ == "__main__":
    main()
