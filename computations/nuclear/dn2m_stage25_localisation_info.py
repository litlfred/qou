# float64_declared: binary64 levels and quantiles (same declared deviation as stages 1'-24).
# dn2m stage 25, information only (PREREGISTRATION_dn2m_stage25_ln_far_reference.md): mean (q_j - e_j)/d_tilde of
# the reference minus the discrete level, near (|xi| < 24 d) and far (24 d <= |xi| < 128 d), above and below lambda,
# for the order-0 and order-6 quantile references. Deviation: every 6th deformation grid point (29 of 174), to keep
# the cost to one core-hour; medians over (grid point, M group) for M >= 48.
import json
import os
import sys
import numpy as np
os.environ.setdefault("DN2M_S20_DST", "/tmp/s25-info")
sys.argv = ["x"]
import dn2m_stage20_ln_tables as T  # noqa: E402
import deformed_oscillator_dn2 as dho  # noqa: E402
D = json.loads((T.SRC / "set-thomas.json").read_text())["D"]
ms = sorted(set(int(m) for m in T.PK_M if m >= 48))


def levels(ig):
    b2v, gv, b4v = T.INP["grid"][ig]
    sv = dho.volume_scale(b2v, gv, b4v, 1.0)
    lv = []
    for par in (1, -1):
        h = dho.hamiltonian(T.OPS[par], b2v, gv, b4v, 1.0, T.INP["ck_f"], D, s_scale=sv)
        last = T.NMAX if (-1) ** T.NMAX == par else T.NMAX - 1
        lv.append(np.linalg.eigvalsh(h[:T.OFFS[par][last + 1], :T.OFFS[par][last + 1]]))
    return np.sort(np.concatenate(lv))


res = {(o, band, side): [] for o in (0, 6) for band in ("near", "far") for side in ("below", "above")}
for ig in range(0, len(T.INP["grid"]), 6):
    e = levels(ig)
    jf_max = max(ms) // 2
    ef_all = np.array([0.5 * (e[m // 2 - 1] + e[m // 2]) for m in ms])
    _, d_all = dho.ln_strength(e, ef_all, 1.0, np.ones(len(ms)))
    j_need = min(e.shape[0], int(np.searchsorted(e, float((ef_all + 128 * d_all).max()))) + 1)
    for o in (0, 6):
        dho._LN_REF_ORDER = o
        q = dho.ln_quantile_levels(e, j_need, 1.0)
        for m, ef, d in zip(ms, ef_all, d_all):
            xi = e[:j_need] - ef
            off = (q - e[:j_need]) / d
            for band, lo, hi in (("near", 0, 24), ("far", 24, 128)):
                for side, sgn in (("below", -1), ("above", 1)):
                    k = (np.abs(xi) >= lo * d) & (np.abs(xi) < hi * d) & (np.sign(xi) == sgn)
                    if k.any():
                        res[(o, band, side)].append(float(off[k].mean()))
    print("grid", ig, "done", flush=True)
for key, v in res.items():
    print(f"order {key[0]} {key[1]:4s} {key[2]:5s}: median mean (q - e)/d = {np.median(v):+.4f}  (n = {len(v)})")
