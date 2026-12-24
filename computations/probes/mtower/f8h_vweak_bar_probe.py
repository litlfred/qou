"""F8h: bar covariance (q -> 1/q) of the v_weak Bring-Schwinger fixed point.

Pre-registration: computations/probes/mtower/f8h_preregistration.md.
Formula and constants as in
folio/quantum-observable-universe/computations/probes/electroweak_bring_schwinger_bridge_probe.py.
mpmath only (no float64).
"""
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))

import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
from mpmath import mpf  # noqa: E402
from q_parameter import Q_MP  # noqa: E402
from codata_constants import M_P_MEV_VALIDATION  # noqa: E402



def qbal(k: int, q):
    return (q ** k - q ** (-k)) / (q - 1 / q)


def solve(tree_pref, loop_hbar2, q):
    """N_v = 1/alpha_v for 1/a = T - a H (1 - loop_hbar2 a), root near 1/T."""
    T = tree_pref * (qbal(2, q) / 2) * qbal(4, q) * qbal(6, q) * qbal(8, q) + 1 / mp.pi
    H = qbal(2, q) / (8 * mp.pi)
    import sys as _sx; from pathlib import Path as _Px  # noqa: E401
    _sx.path.insert(0, str(_Px(__file__).resolve().parents[2]))
    from exact_algebraic import schwinger_branch  # certified cut, perturbative branch (qou-sdx8)
    return 1 / schwinger_branch(T, H, loop_hbar2, s=-1)


def main() -> None:
    with mp.workdps(max(60, mp.mp.dps)):
        _run_main()


def _run_main() -> None:
    q = Q_MP
    qi = 1 / q
    h = q - qi
    m_p = M_P_MEV_VALIDATION / mpf(1000)
    G_F = mpf("1.1663787e-5")
    G_F_sig = mpf("0.0000006e-5")
    v_exp = 1 / mp.sqrt(mp.sqrt(2) * G_F)
    N_exp = v_exp / m_p
    sig_rel = G_F_sig / (2 * G_F)  # relative sigma on v

    print(f"q0 = {mp.nstr(q, 25)}   h0 = {mp.nstr(h, 25)}")
    print(f"N_exp = v_exp/m_p = {mp.nstr(N_exp, 20)}   sigma_GF(rel, v) = {mp.nstr(sig_rel, 6)}")
    # ingredient checks at q0: value at q vs value at 1/q
    print("\ningredient          at q0                      at 1/q0                    bar-invariant")
    ings = [
        ("[2]/2", lambda x: qbal(2, x) / 2),
        ("[4]", lambda x: qbal(4, x)),
        ("[6]", lambda x: qbal(6, x)),
        ("[8]", lambda x: qbal(8, x)),
        ("H=[2]/8pi", lambda x: qbal(2, x) / (8 * mp.pi)),
        ("prefactor q", lambda x: x),
        ("hbar_q=1-1/q", lambda x: 1 - 1 / x),
        ("hbar_q^2", lambda x: (1 - 1 / x) ** 2),
        ("h^2", lambda x: (x - 1 / x) ** 2),
    ]
    for name, fn in ings:
        a, b = fn(q), fn(qi)
        inv = abs(a - b) < mpf(10) ** -50
        print(f"{name:18s}  {mp.nstr(a, 22):26s} {mp.nstr(b, 22):26s} {inv}")

    hb = 1 - qi
    variants = [
        ("V0   (as written)", q, hb ** 2),
        ("Vbar (bar image)", qi, (1 - q) ** 2),
        ("Vsym-tree ([2]/2 pref)", qbal(2, q) / 2, hb ** 2),
        ("Vsym-loop (h^2 loop)", q, h ** 2),
        ("Vsym (both)", qbal(2, q) / 2, h ** 2),
    ]
    print("\nvariant                    N_v                         ppb vs exp      sigma_GF")
    res = {}
    for name, pref, l2 in variants:
        N = solve(pref, l2, q)
        ppb = (N / N_exp - 1) * mpf(10) ** 9
        res[name] = N
        print(f"{name:26s} {mp.nstr(N, 18):27s} {mp.nstr(ppb, 10):15s} {mp.nstr((N / N_exp - 1) / sig_rel, 6)}")
    gap = (res["V0   (as written)"] / res["Vbar (bar image)"] - 1) * mpf(10) ** 9
    print(f"\nbar breaking: N(V0)/N(Vbar) - 1 = {mp.nstr(gap, 10)} ppb")
    print("verdict: NOT bar-covariant; bar-breaking ingredients: tree prefactor q, loop hbar_q = 1 - 1/q")


if __name__ == "__main__":
    main()
