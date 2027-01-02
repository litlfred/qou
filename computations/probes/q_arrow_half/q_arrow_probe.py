from qou_substrate.constants import Q_MP  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default
import sympy as sp, json, mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
from pathlib import Path
set_compute_dps(60)
q = sp.symbols('q', positive=True)
Fq = q - 1; Fb = Fq.subs(q, 1/q)
O = sp.simplify((Fq - Fb) / 2); E = sp.simplify((Fq + Fb) / 2)
P = (q - 1) / 2; T = (q - 1) / (q + 1)
cands = {"O": O, "E": E, "O-E": O - E, "E/O": E / O, "D+*O/(O+E)": Fq * O / (O + E), "D+*E/O": Fq * E / O}
q0 = Q_MP
out = {"O": str(sp.factor(O)), "E": str(sp.factor(E)), "P/T": str(sp.simplify(P / T)),
       "D+ - D-": str(sp.factor(sp.simplify(Fq - (1 - 1/q))))}
rows = {}
for k, c in cands.items():
    ident_P = sp.simplify(c - P) == 0
    ident_T = sp.simplify(c - T) == 0
    ratio = sp.simplify(c / P)
    lim = sp.limit(ratio, q, 1)
    rows[k] = {"expr": str(sp.factor(sp.simplify(c))), "identical_to_P": bool(ident_P), "identical_to_T": bool(ident_T),
               "ratio_to_P": str(sp.factor(ratio)), "ratio_to_P_at_q0": mp.nstr(mp.mpf(sp.N(ratio.subs(q, sp.Float(str(q0), 60)), 50)), 8),
               "limit_ratio_to_P_q_to_1": str(lim)}
    print(k, rows[k])
out["candidates"] = rows
Pn = (q0 - 1) / 2; Tn = (q0 - 1) / (q0 + 1)
out["P_at_q0"] = mp.nstr(Pn, 10); out["T_at_q0"] = mp.nstr(Tn, 10); out["P_over_T_at_q0"] = mp.nstr(Pn / Tn, 10)
out["T_in_window_0.05_0.08"] = bool(0.05 <= Tn <= 0.08)
out["indicators"] = {"a_Dplus_gt_Dminus": bool((q0 - 1) > (1 - 1/q0)), "b_q_gt_abs_inv": bool(q0 > 1/q0),
                     "c_forward_cheaper_in_ILP": False, "c_note": "A- min E < A+ min E in 8 of 9 (n,L) cases of forward-only-h4h5.witness.json; H5 L=2 forward lower"}
out["H1"] = "SUPPORTED" if all(out["indicators"][k] for k in ("a_Dplus_gt_Dminus", "b_q_gt_abs_inv", "c_forward_cheaper_in_ILP")) else "REFUTED as a unique selector"
gives_half = any(r["identical_to_P"] for r in rows.values())
out["H2"] = "gives the 1/2" if gives_half else ("only the (q-1)/(q+1) factor: P = T (q+1)/2" if sp.simplify(P / T - (q + 1) / 2) == 0 else "inconclusive")
print(json.dumps({k: v for k, v in out.items() if k != "candidates"}, indent=1, default=_mpf_strict_json_default))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy+mpmath", q0_anchor="proton")
json.dump(_payload, open(Path(__file__).parent / "q-arrow.witness.json", "w"), indent=1, default=_mpf_strict_json_default)
