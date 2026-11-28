"""Q_beta Form-A shape probe, evaluated at the proton-pinned substrate q_0.

Reads the canonical proton-pinned `Q_MP` from `q_parameter` and `M_E_MEV`,
`Q_BETA_MEV` from `codata_constants` (muon pin is on hold per 2026-11-28
owner ruling; consolidated from the former `computations/probes/probe_qbeta_form.py`
duplicate per bean qou-zuln).
"""
import sys
from pathlib import Path

sys.path[:0] = [str(Path(__file__).resolve().parent),
                str(Path(__file__).resolve().parent / "substrate")]
import _path_bridge  # noqa: F401,E402
from canonical_trm_reference import tr_m_nucleon  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from codata_constants import M_E_MEV, Q_BETA_MEV  # noqa: E402
from q_parameter import Q_MP  # noqa: E402

set_compute_dps()
q0 = Q_MP
m_e = M_E_MEV
Q_beta_codata = Q_BETA_MEV

# CONVENTION FIX (2026-08-30, bean qou-46ab): read exact convention-D nucleons
# from canonical_trm_reference rather than float64-laundered convention-C literals.
tr_M_p = tr_m_nucleon("proton")
tr_M_n = tr_m_nucleon("neutron")

delta_tr = tr_M_p - tr_M_n
print(f"delta_tr (Habiro exact): {delta_tr}")

Q_A = m_e * abs(q0**2 - 2 * q0 - 1) * (q0 + 1) / (2 * q0**3)
print(f"Q_A (Form A): {Q_A}")
print(f"Q_beta_codata: {Q_beta_codata}")

E_0 = (q0 + 1) / (2 * q0**3)
print(f"E_0: {E_0}")

delta_net = q0**2 - 2 * q0 - 1
print(f"delta_net (Form A): {delta_net}")

ratio = Q_beta_codata / (m_e * E_0)
print(f"Required value of |delta_net|: {ratio}")
print(f"Ratio of required / delta_tr: {ratio / delta_tr}")

chi_diff_exact = -(q0**4 + 1) * (q0**2 - 1) / (4 * q0**3)
print(f"chi_diff_exact: {chi_diff_exact}")
print(f"Ratio of required / abs(chi_diff_exact): {ratio / abs(chi_diff_exact)}")
