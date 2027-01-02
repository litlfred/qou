"""Surface term of the finite FCC cell complex: GN/GD low levels vs Weyl arms. No nuclear data. mpf/arb only, scope (a), nothing wired."""
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB
from qou_substrate.witness import q0_stamped
import os, sys, json
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import flint; flint.ctx.prec = 140
import tetrahedral_3d_simplicial_binding as T
pts = T.build_fcc_shell_ordering(140)
b = mp.sqrt(2); Fc = b ** 2 * mp.sqrt(2) / 4
def spectrum(A, kind):
    P = pts[:A]; adj = [[0] * A for _ in range(A)]; ne = 0
    for i in range(A):
        for j in range(i + 1, A):
            if sum((a - c) ** 2 for a, c in zip(P[i], P[j])) == 2: adj[i][j] = adj[j][i] = 1; ne += 1
    deg = [sum(r) for r in adj]
    M = [[(12 if kind == "GD" else deg[i]) * (i == j) - adj[i][j] for j in range(A)] for i in range(A)]
    ev = flint.acb_mat(A, A, [M[i][j] for i in range(A) for j in range(A)]).eig(algorithm="approx")
    return ne, sorted(mp.mpf(e.real.mid().str(40, radius=False)) for e in ev)
def kj(A, ne, sg, j):
    V = A * b ** 3 / mp.sqrt(2); S = (12 * A - 2 * ne) * Fc; tgt = j + mp.mpf(1) / 2
    Nf = lambda k: V * k ** 3 / (6 * mp.pi ** 2) + sg * S * k ** 2 / (16 * mp.pi)
    lo = mp.mpf(0); hi = 4 * (6 * mp.pi ** 2 * tgt / V) ** (mp.mpf(1) / 3) + 4 * S * mp.pi / V
    if sg == -1: lo = S * mp.pi / (4 * V)
    for _ in range(200):
        mid = (lo + hi) / 2
        if Nf(mid) < tgt: lo = mid
        else: hi = mid
    return (lo + hi) / 2
out = {}
for A in (20, 40, 60, 100, 140):
    out[A] = {}
    for kind in ("GN", "GD"):
        ne, lv = spectrum(A, kind); nl = max(6, A // 10)
        err = {}
        for sg, nm in ((0, "W0"), (1, "W2 (+)"), (-1, "W1 (-)")):
            e = []
            for j in range(nl):
                kg = mp.sqrt(max(lv[j], 0) / 4)
                if j == 0 and kg == 0: continue   # GN has the constant mode at 0; compare from j=1 using index j
                e.append(abs(kg - kj(A, ne, sg, j)) / kj(A, ne, sg, j))
            err[nm] = mp.nstr(mp.fsum(e) / len(e), 5)
        out[A][kind] = {"n_e": ne, "n_low": nl, "mean_rel_err": err}
        print(A, kind, out[A][kind], flush=True)
json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "independent", "boundary-condition algebra from the complex; never reads q0"), script_path=__file__, engine="mpmath", q0_anchor=False), open(os.path.join(H, "boundary.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
