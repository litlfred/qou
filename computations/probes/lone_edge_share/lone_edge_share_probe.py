#!/usr/bin/env python3
"""Lone-edge share from Stokes walk geometry (PREREGISTRATION.md, committed first). mpmath only.
Needs TetrahedralSimplicialEvaluator.strong_contact_budget_mev (PR 12115); pass its file dir as argv[1] if not on main."""
import json, sys
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent; COMP = HERE.parents[1]
sys.path[:0] = ([sys.argv[1]] if len(sys.argv) > 1 and not sys.argv[1].startswith("--") else []) + [str(COMP), str(COMP / "substrate")]
mp.mp.dps = 40
from qou_substrate.constants import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T  # noqa: E402
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402

q = q_at(40); nuc = borromean_mass_prediction(q, 1, 0)
ev = T(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=8)
zD = q**3 / (q**2 + 1); h = q - 1 / q
SH = {"R0": lambda t: mp.mpf(1) / 2, "R1": lambda t: zD, "R2": lambda t: zD - h / 2,
      "R3": lambda t: 1 / mp.mpf(max(1, t)), "R4": lambda t: min(mp.mpf(1), 2 / mp.mpf(t)) if t else mp.mpf(1)}
ame = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000
       for e in json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]}
b_pair = ev.b_pair_mev; b_like = b_pair * ev.w_like_ratio


def energy(Z, N):
    A = Z + N; comp = ev.complex_for_a(A)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * A
    for i in (pp[:Z] if Z <= len(pp) else pp + npf[: Z - len(pp)]):
        is_p[i] = True
    tcount = {}
    for i, j, k, _c in comp["tri_caps"]:
        for a, b in ((i, j), (i, k), (j, k)):
            key = (min(a, b), max(a, b)); tcount[key] = tcount.get(key, 0) + 1
    cells = ev.strong_contact_budget_mev(Z, N, bond_share=0)
    res = {}
    for r, f in SH.items():
        e = mp.fsum(f(tcount.get((min(u, v), max(u, v)), 0)) * (b_pair if is_p[u] != is_p[v] else b_like)
                    for u, v, _c in comp["edge_caps"])
        res[r] = e + cells - mp.mpf(coulomb_energy_mev(Z, A))
    return res


rows = {}
for (Z, N), B in sorted(ame.items(), key=lambda kv: (kv[0][0] + kv[0][1], kv[0][0])):
    A = Z + N
    if 2 <= A <= 30 and Z >= 1 and N >= 1:
        try:
            rows[(Z, N)] = {r: (v - B) / B * 100 for r, v in energy(Z, N).items()}
        except Exception as ex:  # noqa: BLE001
            print("skip", Z, N, ex)
out = {"light": {}, "mean_abs_A2_30": {}}
for name, zn in (("2H", (1, 1)), ("3H", (1, 2)), ("3He", (2, 1)), ("4He", (2, 2))):
    out["light"][name] = {r: mp.nstr(v, 6) for r, v in rows[zn].items()}
for r in SH:
    out["mean_abs_A2_30"][r] = mp.nstr(mp.fsum(abs(v[r]) for v in rows.values()) / len(rows), 6)
import statistics
out["median_abs_A2_30_POST_HOC"] = {r: mp.nstr(statistics.median([abs(v[r]) for v in rows.values()]), 6) for r in SH}
out["within10pct_POST_HOC"] = {r: sum(1 for v in rows.values() if abs(v[r]) <= 10) for r in SH}
out["n_nuclei"] = len(rows)
print(json.dumps(out, indent=1))
(HERE / "lone-edge-share.witness.json").write_text(json.dumps(
    {"schema": "witness/v1", "producer": "computations/probes/lone_edge_share/lone_edge_share_probe.py", "audit_only": True,
     "free_parameters": 0, "q0Anchor": "proton", "reads_measured_values": "comparison column only", "result": out}, indent=1) + "\n")
if __name__ == "__main__" and "--rows" in sys.argv:
    for zn in ((3, 3), (6, 6), (8, 8), (10, 10), (14, 14), (13, 14)):
        print(zn, {r: mp.nstr(v, 5) for r, v in rows[zn].items()})
if __name__ == "__main__" and "--worst" in sys.argv:
    for r in ("R0", "R4"):
        w = sorted(rows.items(), key=lambda kv: -abs(kv[1][r]))[:6]
        print(r, [(zn, mp.nstr(v[r], 4)) for zn, v in w])
