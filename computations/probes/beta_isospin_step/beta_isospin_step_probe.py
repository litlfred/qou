"""Diagnostic: parent -> daughter strong-binding step in composite beta-minus decay.

Nothing here is fitted or wired. AME2020 is the comparison target only.
need = [B_AME(d) - B_AME(p)] + [C(d) - C(p)]  (corpus Coulomb C taken as right)
model step split by term of TetrahedralSimplicialEvaluator, plus the Pauli-ladder step
(conj:pauli-ladder-fermi-spacing, computations/pauli_ladder_conditional.py).
Run from the repo root: python3 computations/probes/beta_isospin_step/beta_isospin_step_probe.py
"""
from __future__ import annotations
import json, statistics as st, sys
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from codata_constants import M_N_MEV_VALIDATION, M_P_MEV_VALIDATION  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from pauli_ladder_conditional import ladder_shift  # noqa: E402

W = json.loads((ROOT / "computations/mass-table-comprehensive.witness.json").read_text())
EPS_F = mp.mpf(json.loads((ROOT / "computations/pauli-ladder-conditional.witness.json").read_text())["data"]["inputs"]["eps_F_MeV"])
M_P = mp.mpf(W["data"]["summary"]["m_p_pred_MeV"])
rows = {(int(r["Z"]), int(r["N"])): r for r in W["data"]["rows"]}
ame = json.loads((ROOT / "computations/data/ame2020.json").read_text())["entries"]
B = {}
for e in ame:
    z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
    if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
        continue
    r = rows.get((z, n))
    if r and r["B_pred_MeV"] is not None:
        B[(z, n)] = (float(e["binding_energy_total_keV"]) / 1000, float(r["E_C_corpus_MeV"] or 0))

ev = TetrahedralSimplicialEvaluator(q_at(30), mp.mpf(str(M_E_MEV)), M_P, max_a=300)


def parts(z: int, n: int) -> dict[str, float]:
    a = z + n
    comp = ev.complex_for_a(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]):
        is_p[idx] = True
    bl = ev.b_pair_mev * ev.w_like_ratio
    pn = mp.fsum(ce for u, v, ce in comp["edge_caps"] if is_p[u] != is_p[v])
    f = ev.b_pair_mev * ev.rho_q1 * mp.fsum(cf for i, j, k, cf in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    t = ev.b_pair_mev * ev.rho_q1**2 * mp.fsum(ct for i, j, k, m, ct in comp["tet_caps"] if (is_p[i] + is_p[j] + is_p[k] + is_p[m]) == 2)
    h = ev.w_hinge * mp.fsum(ch for _u, _v, t1, t2, ch in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    return {"pn_edge": float((ev.b_pair_mev - bl) * pn), "face": float(f), "tet": float(t), "hinge": float(h)}


DNP, ME = float(M_N_MEV_VALIDATION - M_P_MEV_VALIDATION), float(M_E_MEV)  # comparison constants only
out = []
for (z, n), (bp, cp) in sorted(B.items()):
    d = B.get((z + 1, n - 1))
    if not d or z + n > 300 or DNP - ME - bp + d[0] <= 0.01:
        continue
    a, b = parts(z, n), parts(z + 1, n - 1)
    rec = {"Z": z, "N": n, "A": z + n, "need": (d[0] - bp) + (d[1] - cp),
           "pauli": float(ladder_shift(n, z, EPS_F) - ladder_shift(n - 1, z + 1, EPS_F))}
    rec.update({k: b[k] - a[k] for k in a})
    rec["model"] = sum(rec[k] for k in a)
    out.append(rec)


def summary(rs):
    m = lambda k: round(st.mean(o[k] for o in rs), 3)  # noqa: E731
    return {"n": len(rs), **{k: m(k) for k in ("need", "model", "pn_edge", "face", "tet", "hinge", "pauli")},
            "left_after_pauli": round(st.mean(o["need"] - o["model"] - o["pauli"] for o in rs), 3)}


res = {"bands": {f"{lo}-{hi}": summary([o for o in out if lo <= o["A"] <= hi]) for lo, hi in ((2, 16), (17, 56), (57, 150), (151, 300), (2, 300))},
       "parent_parity": {k: summary([o for o in out if f(o)]) for k, f in (
           ("even_even", lambda o: o["Z"] % 2 == 0 and o["N"] % 2 == 0),
           ("odd_A", lambda o: o["A"] % 2 == 1),
           ("odd_odd", lambda o: o["Z"] % 2 == 1 and o["N"] % 2 == 1))}}
print(json.dumps(res, indent=1, default=_mpf_json_default))
(Path(__file__).parent / "beta_isospin_step_result.json").write_text(json.dumps(res, indent=1, default=_mpf_json_default) + "\n")
