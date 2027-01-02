#!/usr/bin/env python3
"""Cap candidates K0-K3 on the model complexes (PREREGISTRATION.md). Scope (a); nothing wired. mpmath."""
import json, sys
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent; COMP = HERE.parents[1]
sys.path[:0] = [str(COMP), str(COMP / "substrate")]
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
set_compute_dps()
from qou_substrate.constants import q_at
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0)
ev = T(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430)
def edges_of(a):
    comp = ev.complex_for_a(a); return [(u, v) for u, v, _c in comp["edge_caps"]], a, [c for *_x, c in comp["edge_caps"]]
def weights(a, K):
    E, n, prod = edges_of(a)
    deg = [0] * n
    for u, v in E: deg[u] += 1; deg[v] += 1
    if K == "K0": return sum(prod), deg
    if K == "K2": return mp.mpf(len(E)), deg
    if K == "K1": return mp.fsum(min(mp.mpf(1), mp.mpf(3)/deg[u], mp.mpf(3)/deg[v]) for u, v in E), deg
    if K == "K3":
        w = [mp.mpf(1)] * len(E); conv = False
        for sweep in range(500):
            s = [mp.mpf(0)] * n
            for (u, v), x in zip(E, w): s[u] += x; s[v] += x
            f = [min(mp.mpf(1), 3 / s[i]) if s[i] > 0 else mp.mpf(1) for i in range(n)]
            nw = [x * mp.sqrt(f[u] * f[v]) for (u, v), x in zip(E, w)]
            if max(abs(x - y) for x, y in zip(nw, w)) < mp.mpf(10) ** -30: w = nw; conv = True; break
            w = nw
        return mp.fsum(w), deg, conv
res = {}
contacts = {8: 1, 12: 3, 16: 6, 20: 8}
for K in ("K0", "K1", "K2", "K3"):
    E = {a: weights(a, K)[0] for a in (4, 8, 12, 16, 20)}
    row = {}
    for a, c in contacts.items():
        D = E[a] - (a // 4) * E[4]
        row[a] = dict(E=mp.nstr(E[a], 8), D=mp.nstr(D, 8), r=mp.nstr(D / c, 8), r9=mp.nstr(D / 9, 8) if a == 20 else None)
    rs = [mp.mpf(row[a]["r"]) for a in contacts]
    row["spread_pct"] = mp.nstr((max(rs) - min(rs)) / (sum(rs) / 4) * 100, 5)
    res[K] = row
    print(K, json.dumps(row, default=_mpfj))
deg = {a: sorted(weights(a, "K2")[1], reverse=True)[:6] for a in (4, 8, 12, 16, 20)}
print("top degrees", deg)
res["top_degrees"] = deg
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(res, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
_awj(HERE / "cap-probe.witness.json", _payload, indent=1)
