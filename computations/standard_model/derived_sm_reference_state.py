#!/usr/bin/env python3
"""Standard Model running inputs taken from the paper's own derived values.

The running probes of this folder need a scale M_Z, a vev v, a top pole mass and
the seven MS-bar couplings at M_t. This module builds all of them from values that
other probes on main already derive from q_0 and the electron mass (CAL-1). It
reads no PDG, FLAG or Buttazzo value.

Sources, fixed before any result was looked at:

* M_Z, v, 1/alpha_EM(M_Z), y_t(M_t) and the top pole mass: the block
  `calibration_and_electroweak_scales` of `higgs-quartic-plancherel-rg.witness.json`.
* alpha_s(M_Z): the two-loop end of the published arm of
  `strong-coupling-upward-rg-audit.witness.json` (thresholds at the corpus's own m_c(m_c)
  and m_b(m_b) since the owner's 2026-12-29 ruling, before that m_tau and [3]_q m_tau; no
  measured quark mass). Two loops, because the runs that use this module are two-loop.
* sin^2 theta_W(M_Z), MS-bar: `sin2-thetaw-kappa-hat-dgg.witness.json`, the Standard
  Model image of the paper's own on-shell ratio M_W/M_Z. The number 0.21056 in the first
  witness is not used: it is the single-desert value at the rung k = 20, one of four
  open candidates of which none is selected (owner, 2026-12-10).
* m_b(m_b): the k = 7 bottom row of `bring-curve-cp-and-heavy-quark-bridge.witness.json`,
  also as in the N5 probe.
* m_tau: the Koide relation applied to m_mu/m_e = Vol(4_1)/hbar_q^2.
* lambda(M_t) = [3]_q^2/72, the Plancherel quartic of the first witness.

The values are conditional on the premises of those probes; sin^2 theta_W(M_Z) is
conditional on conj:wz-carrier-fibre-surface-mass. Two small measured inputs remain
upstream of it: the hadronic vacuum polarisation, and an alpha_s with charm and bottom
thresholds. That probe's sensitivity table bounds both at below 1e-5.
"""
from __future__ import annotations

import json
from pathlib import Path
from typing import Any, Callable

import mpmath as mp
from qou_substrate.constants import M_E_MEV

_HERE = Path(__file__).resolve().parent

SOURCES = (
    "higgs-quartic-plancherel-rg.witness.json",
    "bring-curve-cp-and-heavy-quark-bridge.witness.json",
    "strong-coupling-upward-rg-audit.witness.json",
    "sin2-thetaw-kappa-hat-dgg.witness.json",
)


def _data(name: str) -> dict[str, Any]:
    payload = json.loads((_HERE / name).read_text(encoding="utf-8"))
    return payload.get("data", payload)


def koide_tau_ratio(r_mu: mp.mpf) -> mp.mpf:
    """m_tau/m_e from m_mu/m_e by the Koide relation Q = 2/3 (heavy branch)."""
    s = mp.sqrt(r_mu)
    root = 2 * (1 + s) + mp.sqrt(3 * (1 + 4 * s + r_mu))
    return root * root


def derived_scales(q0: mp.mpf, vol: mp.mpf) -> dict[str, mp.mpf]:
    """Scales and M_Z couplings, in GeV where dimensional. Call inside mp.workdps."""
    cal = _data(SOURCES[0])["calibration_and_electroweak_scales"]
    heavy = _data(SOURCES[1])["heavy_quark_pole_running_and_f11_f15_bridge"]
    strong = _data(SOURCES[2])["published_arm"]["flow"]
    strong = strong["pdg_2loop_anchor_plus_exact_lambertw_cks"]["cks_2loop_matching_at_MZ"]
    weak = _data(SOURCES[3])["result"]
    q3 = q0 * q0 + 1 + 1 / (q0 * q0)
    r_mu = vol / (1 - 1 / q0) ** 2
    me_gev = mp.mpf(str(M_E_MEV)) / 1000  # CAL-1, the unit of mass
    return {
        "v_GeV": mp.mpf(cal["v_weak_q0_GeV_85dps"]),
        "M_Z_GeV": mp.mpf(cal["M_Z_q0_GeV_85dps"]),
        "inv_alpha_em_MZ": mp.mpf(cal["inv_alpha_EM_MZ_q0_85dps"]),
        "sin2_theta_W_MZ": mp.mpf(weak["s2hat_Z_MSbar_decoupled"]),
        "alpha_s_MZ": mp.mpf(strong["alpha_s_MZ"]),
        "m_t_pole_GeV": mp.mpf(cal["m_t_pole_input_GeV_85dps"]),
        "y_t_Mt": mp.mpf(cal["y_t_MSbar_at_Mt_85dps"]),
        "m_b_mb_GeV": mp.mpf(
            heavy["pole_to_msbar_renormalon_hierarchy"]["bottom_k7"]["m_msbar_gev_85dps"]
        ),
        "m_e_GeV": me_gev,
        "m_tau_pole_GeV": koide_tau_ratio(r_mu) * me_gev,
        "lambda_Mt": q3 * q3 / 72,
    }


def derived_state_at_mt(
    scales: dict[str, mp.mpf],
    run: Callable[[list[mp.mpf], mp.mpf], list[mp.mpf]],
    m_b_at_mt_over_mb: mp.mpf,
    passes: int = 6,
) -> list[mp.mpf]:
    """[g_Y, g_2, g_3, y_t, y_b, y_tau, lambda] at M_t.

    `run(state, dt)` is the caller's own two-loop SM running over dt = ln(mu'/mu). The
    gauge couplings are fixed at M_Z, the others at M_t, so the state is found by a
    short fixed-point iteration. y_tau(M_t) uses one-loop QED pole matching at m_tau and
    one-loop QED running, gamma_m = -3 alpha/(2 pi) per unit of ln mu, from m_tau to M_t.
    """
    pi = mp.pi
    a_em = 1 / scales["inv_alpha_em_MZ"]
    s2 = scales["sin2_theta_W_MZ"]
    g_mz = [
        mp.sqrt(4 * pi * a_em / (1 - s2)),
        mp.sqrt(4 * pi * a_em / s2),
        mp.sqrt(4 * pi * scales["alpha_s_MZ"]),
    ]
    root2 = mp.sqrt(2)
    y_b = root2 * scales["m_b_mb_GeV"] * m_b_at_mt_over_mb / scales["v_GeV"]
    dt_tau = mp.log(scales["m_t_pole_GeV"] / scales["m_tau_pole_GeV"])
    m_tau_ratio = (1 - a_em / pi) * mp.exp(-3 * a_em / (2 * pi) * dt_tau)
    y_tau = root2 * scales["m_tau_pole_GeV"] * m_tau_ratio / scales["v_GeV"]
    at_mt = [scales["y_t_Mt"], y_b, y_tau, scales["lambda_Mt"]]
    dt = mp.log(scales["m_t_pole_GeV"] / scales["M_Z_GeV"])
    gauge = list(g_mz)
    for _ in range(passes):
        down = run(gauge + at_mt, -dt)
        gauge = [gauge[i] * g_mz[i] / down[i] for i in range(3)]
    return gauge + at_mt


def lr_unification_log(
    state_mr: list[mp.mpf],
    run_lr: Callable[[list[mp.mpf], mp.mpf], list[mp.mpf]],
    start: mp.mpf = mp.mpf(24),
    steps: int = 7,
) -> mp.mpf:
    """ln(M_U/M_R) at which g_2 = g_3 in the left-right cell, by the secant rule.

    This replaces the typed scale 10^16.0254 GeV, which was computed from PDG couplings.
    """
    def gap(t: mp.mpf) -> mp.mpf:
        st = run_lr(state_mr, t)
        return 1 / st[1] ** 2 - 1 / st[2] ** 2

    t0, t1 = start, start + 2
    f0, f1 = gap(t0), gap(t1)
    for _ in range(steps):
        if f1 == f0:
            break
        t0, t1, f0 = t1, t1 - f1 * (t1 - t0) / (f1 - f0), f1
        f1 = gap(t1)
    return t1
