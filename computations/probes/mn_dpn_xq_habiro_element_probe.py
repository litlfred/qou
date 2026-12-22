"""PSLQ diagnostic probe for (M_n - M_p) / M_N_avg in the Habiro h^2 basis at proton-pinned q_0.

Consolidated from the former top-level `computations/mn_dpn_xq_habiro_element_probe.py`
duplicate (bean qou-zuln); reads proton-pinned `q_at()` and registry CODATA constants
only (no float64 tolerance, no hardcoded CODATA-2018 alpha_EM literal).
"""
import sys
from pathlib import Path
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE.parent.parent / "tools" / "qou-substrate" / "python"))
import _path_bridge as _bridge  # noqa: F401,E402

from _precision import set_compute_dps  # noqa: E402
from experimental_constants import M_E_MEV, M_P_MEV, Q_NEUTRON_MEV  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402


def _delta_target():
    M_e = mp.mpf(M_E_MEV)
    M_p = mp.mpf(M_P_MEV)
    Q_n = mp.mpf(Q_NEUTRON_MEV)
    M_n = M_p + M_e + Q_n
    M_N_avg = (M_p + M_n) / 2
    return (M_n - M_p) / M_N_avg


def _x_baseline(q):
    return (q - 1)**2 * (1 - q**(-4)) / 3


def main():
    set_compute_dps()
    q_p = q_at()
    dt = _delta_target()
    tol = mp.mpf("1e-30")

    print(f"delta_target: {dt}")
    print(f"X_baseline(q_p): {_x_baseline(q_p)}")

    h_p = q_p - 1 / q_p
    alpha_em = mp.mpf(1) / mp.mpf(str(codata("inverse fine-structure constant").value))

    basis = [mp.mpf(1), h_p**2, h_p**4, h_p**6, h_p**8]
    print("PSLQ on basis: 1, h^2, h^4, h^6, h^8, delta_target at q_p")
    res = mp.pslq(basis + [dt], tol=tol)
    print("Result at q_p (numerically identified by PSLQ, not proved):", res)

    basis2 = [
        mp.mpf(1),
        h_p**2,
        h_p**4,
        h_p**6,
        alpha_em,
        alpha_em * h_p**2,
        alpha_em * h_p**4,
    ]
    res2 = mp.pslq(basis2 + [dt], tol=tol)
    print("Result2 at q_p (numerically identified by PSLQ, not proved):", res2)

    resid_p = dt - _x_baseline(q_p)
    print(f"resid_p: {resid_p}")


if __name__ == "__main__":
    main()
