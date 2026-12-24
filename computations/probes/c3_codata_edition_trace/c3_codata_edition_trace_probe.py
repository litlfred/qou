#!/usr/bin/env python3
"""Diagnostic only: how much of the corpus c_3 is the Q_beta(n) dataset edition.

Recomputes the convention-C c_3 extraction at the proton and muon pins under the
two Q_beta(n) targets the corpus has carried (AME-2020 direct vs the CODATA-2022
derived value now read by codata_constants.Q_BETA_MEV), propagates sigma(Q) into
c_3, and reports the three downstream readings that hang on c_3:
the gap to -2 = J_Hopf(q=1), the S_leak = c_3 + Vol(4_1) sign across anchors,
and the root q* of S_leak. Changes no corpus value; writes nothing.

Run: python3 -u computations/probes/c3_codata_edition_trace/c3_codata_edition_trace_probe.py
"""
import sys
from pathlib import Path

_COMP = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(_COMP)); sys.path.insert(0, str(_COMP / "qbeta"))
import _path_bridge  # noqa: F401,E402
from mpmath import mp, mpf, nstr  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from codata_constants import M_E_MEV, Q_BETA_MEV, Q_BETA_MEV_ERR  # noqa: E402
from codata_2022_source import Q_BETA_MEV_AME, Q_BETA_MEV_AME_ERR  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.constants import q_muon_at  # noqa: E402
from qbeta_utils import c3_target_at  # noqa: E402

set_compute_dps()
m_e = mpf(M_E_MEV)
vol41 = 2 * mp.clsin(2, mp.pi / 3)
targets = {"AME2020 direct": (mpf(str(Q_BETA_MEV_AME)), mpf(str(Q_BETA_MEV_AME_ERR))),
           "CODATA2022 derived": (mpf(str(Q_BETA_MEV)), mpf(str(Q_BETA_MEV_ERR)))}
anchors = {"proton": q_at(50), "muon": q_muon_at(50)}

c3 = {}
for a, q in anchors.items():
    for n, (Q, s) in targets.items():
        v = c3_target_at(q, Q, m_e, convention="C")
        h = mpf(10) ** -12
        slope = (c3_target_at(q, Q + h, m_e, convention="C") - v) / h
        c3[(a, n)] = v
        print(f"{a:7s} {n:19s} c3={nstr(v, 12):>16s}  dc3/dQ={nstr(slope, 6)}"
              f"  sigma_c3(from sigma_Q)={nstr(abs(slope) * s, 4)}")
for n in targets:
    sw = c3[("proton", n)] - c3[("muon", n)]
    print(f"{n:19s} proton-muon swing {nstr(sw, 8)}")
    for a in anchors:
        v = c3[(a, n)]
        print(f"   {a:7s} gap to -2: {nstr(100 * abs(v + 2) / 2, 5)} %   "
              f"S_leak=c3+Vol41: {nstr(v + vol41, 8)}")
for n, (Q, _) in targets.items():
    # S(q) = c3(q) + Vol(4_1): a zero q* between the anchors exists iff S changes sign
    # across them (no root-finding needed to decide that).
    s_p = c3_target_at(anchors["proton"], Q, m_e, convention="C") + vol41
    s_m = c3_target_at(anchors["muon"], Q, m_e, convention="C") + vol41
    print(f"{n:19s} S(proton)={nstr(s_p, 8)}  S(muon)={nstr(s_m, 8)}  "
          f"sign change between anchors (q* exists there)={(s_p > 0) != (s_m > 0)}")
dq = targets["CODATA2022 derived"][0] - targets["AME2020 direct"][0]
print("Q edition shift (MeV):", nstr(dq, 8), " ppb:", nstr(dq / targets["AME2020 direct"][0] * mpf(10)**9, 8))
