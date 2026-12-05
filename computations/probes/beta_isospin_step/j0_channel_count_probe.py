"""Diagnostic: the j = 0 channel a like pair can open on its shared bond, under the production port cap.

Count rule (stated before scoring, owner card 2026-12-05 "Count j=0 channels in the web"): one bond consumes one
conjugate strand pair (prop:ckm-web-port-cap-and-mode-sum item 1), and a Kramers pair has one singlet per shared
strand pair, so the pair's j = 0 gain is the j = 0 quantum times the strand-pair share of the edge it sits on.
Nothing is fitted or wired.
"""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(20)
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from codata_constants import M_P_MEV_VALIDATION  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402

ev = TetrahedralSimplicialEvaluator(q_at(20), mp.mpf(str(M_E_MEV)), mp.mpf(str(M_P_MEV_VALIDATION)), max_a=240)
j0 = ev.b_pair_mev * (1 - ev.w_like_ratio)
print("j0 quantum MeV", mp.nstr(j0, 10))
for a in (16, 40, 100, 208):
    ce = [float(x) for _, _, x in ev.complex_for_a(a)["edge_caps"]]
    m = sum(ce) / len(ce)
    print(a, "mean edge cap", round(m, 4), "max", round(max(ce), 4), "pair gain", round(float(j0) * m, 4))
