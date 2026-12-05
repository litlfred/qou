"""Seniority pair bonus P = G*Omega from corpus shells and the j=0 bond quantum. See SENIORITY_PREREGISTRATION.md."""
import json
import statistics as st
import sys
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(20)
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from codata_constants import M_P_MEV_VALIDATION  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402

ev = TetrahedralSimplicialEvaluator(q_at(20), mp.mpf(str(M_E_MEV)), mp.mpf(str(M_P_MEV_VALIDATION)), max_a=300)
J0 = float(ev.b_pair_mev * (1 - ev.w_like_ratio))


def omega(n: int) -> int:
    cum, nf = 0, 0
    while True:
        cum += (nf + 1) * (nf + 2)
        if cum >= n:
            return (nf + 1) * (nf + 2) // 2
        nf += 1


def bonus(z: int, n: int) -> tuple[float, float]:
    a = z + n
    comp = ev.complex_for_a(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]):
        is_p[idx] = True
    s_pp = sum(float(ce) for u, v, ce in comp["edge_caps"] if is_p[u] and is_p[v])
    s_nn = sum(float(ce) for u, v, ce in comp["edge_caps"] if not is_p[u] and not is_p[v])
    gp = 2 * J0 * s_pp / z**2 if z else 0.0
    gn = 2 * J0 * s_nn / n**2 if n else 0.0
    return gp * omega(z), gn * omega(n)


per = json.loads((HERE / "per_transition.json").read_text())
out = {}
for lo, hi in ((2, 16), (17, 56), (57, 150), (151, 300)):
    vals = []
    for o in per:
        if lo <= o["A"] <= hi:
            a1, b1 = bonus(o["Z"], o["N"])
            a2, b2 = bonus(o["Z"] + 1, o["N"] - 1)
            vals.append((a1 + b1 + a2 + b2) / 4)
    out[f"{lo}-{hi}"] = round(st.mean(vals), 4)
print("j0", J0, "predicted pair bonus P by band", out)
(HERE / "seniority_pairing_result.json").write_text(json.dumps({"j0_MeV": J0, "P_pred_MeV": out}, indent=1, default=_mpf_json_default) + "\n")
