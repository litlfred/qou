"""Addendum C, test W2 (PREREGISTRATION.md): site degrees in the evaluator complexes, A = 2..208.
A bond-end at a site of degree d is W-compatible (occupancy min(1, 3/d) = k/4 for some natural k)
iff d <= 3 or d divides 12 (Lean: QOU.Nuclear.PhotonWiringShareQuantisation.wiring_compatible_degrees).
Exact integer counting (Fraction), no floats in the arithmetic. Scope (a)."""
import os, sys, json
from collections import Counter
from fractions import Fraction
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import mpmath as mp
from qou_substrate.constants import q_at, M_E_MEV
from qou_substrate.witness import q0_stamped, _mpf_strict_json_default
import mass_table_comprehensive as M
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
q = q_at(30); mpp = M.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
ev = T(q, mp.mpf(str(M_E_MEV)), mpp, max_a=430)
ok = lambda d: d <= 3 or 12 % d == 0
bands = {"A 2-4": (2, 4), "A 5-12": (5, 12), "A 13-40": (13, 40), "A 41-100": (41, 100), "A 101-208": (101, 208)}
deg_hist = Counter(); per_a = {}; band_tot = {b: [0, 0] for b in bands}; first_bad = None
for a in range(2, 209):
    deg = Counter()
    for u, v, _c in ev.complex_for_a(a)["edge_caps"]: deg[u] += 1; deg[v] += 1
    ends = sum(deg.values()); bad = sum(d for d in deg.values() if not ok(d))
    for d in deg.values(): deg_hist[d] += 1
    per_a[a] = {"bond_ends": ends, "incompatible_ends": bad, "degrees": sorted(set(deg.values()))}
    if bad and first_bad is None: first_bad = a
    for b, (lo, hi) in bands.items():
        if lo <= a <= hi: band_tot[b][0] += ends; band_tot[b][1] += bad
res = {"first_A_with_incompatible_degree": first_bad,
       "site_degree_histogram_A2_208": {str(k): v for k, v in sorted(deg_hist.items())},
       "incompatible_bond_end_fraction_by_band": {b: {"ends": e, "incompatible": x, "fraction": str(Fraction(x, e)), "percent": mp.nstr(mp.mpf(100) * x / e, 4)} for b, (e, x) in band_tot.items()},
       "A_ge_13_with_incompatible": sum(1 for a in range(13, 209) if per_a[a]["incompatible_ends"]),
       "A_ge_13_total": 196}
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
w = q0_stamped({"description": "Addendum C W2: photon-wiring share quantisation vs site degrees in the evaluator complexes (bean qou-rnv9, PR 14142). Scope (a).", "result": res, "per_A": per_a}, "proton")
from qou_substrate.witness import WitnessBuilder as _WB
_WB.stamp_staleness_metadata(w, script_path=__file__, engine="mpmath", q0_anchor="proton")
json.dump(w, open(os.path.join(H, "wiring-degree-count.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
