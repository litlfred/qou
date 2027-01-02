"""P = 3 with the arithmetic-mean edge cap of prop:ckm-web-port-cap-and-mode-sum (diagnostic, bean qou-h1e0)."""
import os, sys, json, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import strong_deficit_port_cap_probe as S
mp, TB = S.mp, S.TB
# The evaluator sums exact radical ids (edge_keys); the arithmetic mean of two
# rational caps is a rational, i.e. a degree-1 radical id.
src = S.SRC.replace("edge_keys = [_key(2, (u, v)) for u, v in edges]",
                    "edge_keys = [radical_id(1, ((cap_q[u] + cap_q[v]) / 2).numerator, "
                    "((cap_q[u] + cap_q[v]) / 2).denominator) for u, v in edges]")
assert src != S.SRC
ns = dict(TB.__dict__); exec(src, ns); TB.precompute_complex_for_a = ns["precompute_complex_for_a"]
from coulomb_energy import coulomb_energy_mev
from q_parameter import q_at
from codata_constants import M_E_MEV
COMP = S.COMP
s = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
rows = [(int(e["Z"]), int(e["N"]), mp.mpf(str(e["binding_energy_total_keV"])) / 1000) for e in ame
        if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(s["m_p_pred_MeV"]), max_a=430)
out = []
for Z, N, Bame in rows:
    st = ev.evaluate(Z, N)["b_strong_MeV"]; C = mp.mpf(coulomb_energy_mev(Z, Z + N, cell="one"))
    out.append({"A": Z + N, "B": st - C, "Bame": Bame})
r = {"all": S.stats(out, "B")}
for lo, hi in [(2, 16), (17, 56), (57, 150), (151, 400)]:
    r[f"{lo}-{hi}"] = S.stats([o for o in out if lo <= o["A"] <= hi], "B")
print(S.pformat(r))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = {"description": __doc__, "exploratory": True, "q0Anchor": "proton", "bean": "qou-h1e0", "results": r}
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
S.atomic_write_json(os.path.join(HERE, "arith-mean-edge-cap.witness.json"), _payload)
