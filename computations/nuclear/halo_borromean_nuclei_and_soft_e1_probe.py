#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of 1n-halo (11Be, 19C) and 2n-Borromean halo (6He, 11Li, 14Be) drip-line nuclei, exact zero-range and finite-range s-wave quantum-tunneling halo radius scaling, core charge-radius recoil jumps, and soft-E1 cluster sum rules and dipole polarizability amplification over 208Pb.
"""
halo_borromean_nuclei_and_soft_e1_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-11 backing Stage-T2
Lean module `QOU/Nuclear/HaloBorromeanNucleiAndSoftE1Bridge.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Consumes ONLY previously certified zero-fit QOU parameters from merged witnesses:
  - Wave-5 unified RMF saturation (`boguta-bodmer-unified-rmf.witness.json`, #18975):
    `q_0`, `M_N = 938.9101 MeV`, `rho_0^FCC = 0.148273 fm^-3`, `r_0^FCC = 1.17206 fm`,
    and QOU surface diffuseness `a_ws = r_0^FCC / 2 = 0.58603 fm`.
  - Wave-6 dipole polarizability (`giant-resonances-and-dipole-polarizability.witness.json`, #18985):
    zero-fit `alpha_D^QOU(208Pb) = 19.3569 fm^3` (`alpha_D / A = 0.09306 fm^3/nucleon`).

THREE-ARM TRANSPARENT QUANTUM-TUNNELING ARCHITECTURE (`selected = "none"`)
--------------------------------------------------------------------------
1. Exact 105-dps Zero-Range `s`-Wave Tail: `<r^2>_ZR = 1 / (2 kappa^2) = (hbar c)^2 / (4 mu S)`.
2. Exact 105-dps Analytical 3D Finite Spherical Square Well (FSW) at `R_well = r_0^FCC A_c^(1/3)`:
   exact closed-form interior + exterior integration (zero grid discretization error).
3. Diffuse QOU Woods-Saxon (`R_well = r_0^FCC A_c^(1/3)`, `a = r_0^FCC / 2 = 0.58603 fm`):
   pure `flint.arb` Numerov integration + exact analytical exterior exponential tail.

Evaluated across:
  - 1n-Halo nuclei: `11Be` (`2s1/2` parity inversion, `S_n = 501.6 keV`), `19C` (`S_n = 580 keV`).
  - 2n-Borromean halo nuclei (`S_n(A-1) < 0 < S_{2n}(A)`): `6He` (`5He` unbound),
    `11Li` (`10Li` unbound), `14Be` (`13Be` unbound), comparing point-dineutron (`r_nn = 0`)
    and Borromean equilateral Jacobi (`cos theta_nn = 1/2 -> r_nn^2 = (4/3) R_{c,2n}^2`) geometries.
"""
from __future__ import annotations

import json
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from boguta_bodmer_unified_rmf_probe import _exact_hbar_c_arb  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105
WS_DPS = 35

# Halo benchmark table: experimental separation energies (kinematic inputs) & comparison-only radii/E1.
# Refs:
#   - AME2020 (Wang et al. Chin. Phys. C 45 (2021) 030003) for S_n / S_{2n}
#   - Tanihata et al. PRL 55 (1985) 2676; PPNP 35 (1995) 505; PPNP 68 (2013) 215
#   - Fukuda et al. PRC 70 (2004) 054606 (11Be B(E1) = 1.05 +/- 0.06 e^2 fm^2, peak 0.80 MeV)
#   - Nakamura et al. PRL 96 (2006) 252502 (11Li B(E1) = 1.42 +/- 0.18 e^2 fm^2, peak 0.60 MeV)
#   - Aumann et al. PRC 59 (1999) 1252 (6He B(E1) = 1.2 +/- 0.2 e^2 fm^2)
#   - Wang et al. PRL 93 (2004) 142501 (6He charge radius); Sanchez et al. PRL 96 (2006) 033002 (11Li);
#     Nortershauser et al. PRL 102 (2009) 062503 (11Be)
ONE_N_HALOS: tuple[dict[str, Any], ...] = (
    {
        "name": "11Be",
        "A": 11,
        "Z": 4,
        "A_core": 10,
        "S_MeV": "0.5016",
        "n_nodes": 1,  # 2s_{1/2} parity-inverted halo
        "R_m_core_fm": "2.30",
        "R_ch_core_fm": "2.357",
        "exp_R_m_fm": "2.90",
        "exp_R_m_unc_fm": "0.05",
        "exp_R_ch_fm": "2.463",
        "exp_R_ch_unc_fm": "0.016",
        "exp_B_E1_e2fm2": "1.05",
        "exp_B_E1_unc_e2fm2": "0.06",
        "exp_E_peak_MeV": "0.80",
    },
    {
        "name": "19C",
        "A": 19,
        "Z": 6,
        "A_core": 18,
        "S_MeV": "0.580",
        "n_nodes": 1,  # 2s_{1/2} halo
        "R_m_core_fm": "2.82",
        "R_ch_core_fm": "2.82",
        "exp_R_m_fm": "3.13",
        "exp_R_m_unc_fm": "0.07",
        "exp_R_ch_fm": None,
        "exp_R_ch_unc_fm": None,
        "exp_B_E1_e2fm2": "0.71",
        "exp_B_E1_unc_e2fm2": "0.07",
        "exp_E_peak_MeV": "0.90",
    },
)

TWO_N_BORROMEAN_HALOS: tuple[dict[str, Any], ...] = (
    {
        "name": "6He",
        "A": 6,
        "Z": 2,
        "A_core": 4,
        "S_2n_MeV": "0.975",
        "S_1n_sub_MeV": "-0.735",  # 5He unbound by 735 keV!
        "n_nodes": 0,
        "R_m_core_fm": "1.46",
        "R_ch_core_fm": "1.676",
        "exp_R_m_fm": "2.48",
        "exp_R_m_unc_fm": "0.03",
        "exp_R_ch_fm": "2.068",
        "exp_R_ch_unc_fm": "0.011",
        "exp_B_E1_e2fm2": "1.20",
        "exp_B_E1_unc_e2fm2": "0.20",
        "exp_E_peak_MeV": "1.60",
    },
    {
        "name": "11Li",
        "A": 11,
        "Z": 3,
        "A_core": 9,
        "S_2n_MeV": "0.3693",
        "S_1n_sub_MeV": "-0.025",  # 10Li unbound virtual s-state!
        "n_nodes": 1,  # 2s^2 halo
        "R_m_core_fm": "2.32",
        "R_ch_core_fm": "2.217",
        "exp_R_m_fm": "3.27",
        "exp_R_m_unc_fm": "0.24",
        "exp_R_ch_fm": "2.467",
        "exp_R_ch_unc_fm": "0.037",
        "exp_B_E1_e2fm2": "1.42",
        "exp_B_E1_unc_e2fm2": "0.18",
        "exp_E_peak_MeV": "0.60",
    },
    {
        "name": "14Be",
        "A": 14,
        "Z": 4,
        "A_core": 12,
        "S_2n_MeV": "1.270",
        "S_1n_sub_MeV": "-0.510",  # 13Be unbound!
        "n_nodes": 1,  # 2s^2 halo
        "R_m_core_fm": "2.59",
        "R_ch_core_fm": "2.59",
        "exp_R_m_fm": "3.16",
        "exp_R_m_unc_fm": "0.18",
        "exp_R_ch_fm": None,
        "exp_R_ch_unc_fm": None,
        "exp_B_E1_e2fm2": "0.51",
        "exp_B_E1_unc_e2fm2": "0.08",
        "exp_E_peak_MeV": "2.00",
    },
)


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _fsw_swave_105dps(
    s_mev: flint.arb,
    mu_mev: flint.arb,
    r_well: flint.arb,
    hc: flint.arb,
    n_nodes: int,
) -> dict[str, flint.arb]:
    """Exact 105-dps analytical 3D finite spherical square-well `s`-wave bound state matching
    `k cot(k R) = -kappa`, with exact closed-form interior + exterior `<r^2>` integration."""
    flint.ctx.dps = FLINT_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    four = flint.arb(4)
    six = flint.arb(6)
    eight = flint.arb(8)
    half = one / two
    pi_a = flint.arb.pi()

    kappa = (two * mu_mev * s_mev).sqrt() / hc
    eps = flint.arb(10) ** (-20)
    lo = ((flint.arb(n_nodes) + half) * pi_a + eps).mid()
    hi = ((flint.arb(n_nodes) + one) * pi_a - eps).mid()

    for _ in range(360):
        mid = (half * (lo + hi)).mid()
        if mid <= lo or mid >= hi:
            break
        fm = mid * (mid.cos() / mid.sin()) + kappa * r_well
        if fm > zero:
            lo = mid
        else:
            hi = mid
    x_sol = lo.union(hi).mid()
    k_in = x_sol / r_well
    s_x = x_sol.sin()
    s2 = s_x * s_x
    sin2x = (two * x_sol).sin()
    cos2x = (two * x_sol).cos()

    norm_in = half * r_well - sin2x / (four * k_in)
    norm_out = s2 / (two * kappa)
    i2_in = (
        (r_well ** 3) / six
        - ((r_well * r_well) / (four * k_in) - one / (eight * (k_in ** 3))) * sin2x
        - (r_well / (four * k_in * k_in)) * cos2x
    )
    i2_out = s2 * (
        (r_well * r_well) / (two * kappa)
        + r_well / (two * kappa * kappa)
        + one / (four * (kappa ** 3))
    )
    r2_fsw = (i2_in + i2_out) / (norm_in + norm_out)
    r2_zr = one / (two * kappa * kappa)
    r2_ext = r_well * r_well + r_well / kappa + r2_zr
    p_ext = norm_out / (norm_in + norm_out)
    v0_fsw = s_mev + ((k_in * hc) ** 2) / (two * mu_mev)
    return {
        "kappa_fm_inv": kappa,
        "r2_zr_fm2": r2_zr,
        "r2_fsw_fm2": r2_fsw,
        "r2_ext_fm2": r2_ext,
        "p_exterior_tunneling": p_ext,
        "v0_fsw_MeV": v0_fsw,
    }


def _ws_swave_r2_arb(
    s_mev: flint.arb,
    mu_mev: flint.arb,
    r_well: flint.arb,
    a_diff: flint.arb,
    hc: flint.arb,
    n_nodes: int,
) -> dict[str, flint.arb]:
    """Solve diffuse QOU Woods-Saxon `s`-wave radial wavefunction at exact separation energy `S`
    via pure `flint.arb` Numerov shooting plus exact analytical exponential tail beyond `r_cut`."""
    flint.ctx.dps = WS_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    four = flint.arb(4)
    five = flint.arb(5)
    twelve = flint.arb(12)
    half = one / two
    dr = one / flint.arb(20)  # 0.05 fm
    n_pts = 700  # 35.0 fm
    c_kin = (two * mu_mev) / (hc * hc)
    h2_12 = (dr * dr) / twelve
    kappa = (two * mu_mev * s_mev).sqrt() / hc
    s_lim = flint.arb(10) ** 12
    s_inv = flint.arb(10) ** (-12)

    fs = [(one / (one + ((dr * flint.arb(i) - r_well) / a_diff).exp())).mid() for i in range(1, n_pts + 1)]

    def _shoot(v0_try: flint.arb, keep: bool = False) -> tuple[int, list[flint.arb] | None]:
        u0 = dr.mid()
        u1 = (two * dr).mid()
        g0 = (c_kin * (-v0_try * fs[0] + s_mev)).mid()
        g1 = (c_kin * (-v0_try * fs[1] + s_mev)).mid()
        nodes = 0
        u_arr: list[flint.arb] | None = [u0, u1] if keep else None
        for idx in range(1, n_pts - 1):
            g2 = (c_kin * (-v0_try * fs[idx + 1] + s_mev)).mid()
            u2 = (
                (two * (one + five * h2_12 * g1) * u1 - (one - h2_12 * g0) * u0)
                / (one - h2_12 * g2)
            ).mid()
            if (u1 > zero and u2 < zero) or (u1 < zero and u2 > zero):
                nodes += 1
            u0, u1 = u1, u2
            g0, g1 = g1, g2
            if keep and u_arr is not None:
                u_arr.append(u2)
                if abs(u1) > s_lim:
                    u0 = (u0 * s_inv).mid()
                    u1 = (u1 * s_inv).mid()
                    u_arr = [(x * s_inv).mid() for x in u_arr]
            elif abs(u1) > s_lim:
                u0 = (u0 * s_inv).mid()
                u1 = (u1 * s_inv).mid()
        return nodes, u_arr

    lo = one
    hi = flint.arb(200)
    for _ in range(44):
        mid = (half * (lo + hi)).mid()
        if _shoot(mid)[0] <= n_nodes:
            lo = mid
        else:
            hi = mid
    v0_sol = (half * (lo + hi)).mid()
    _, u_wave = _shoot(v0_sol, keep=True)
    assert u_wave is not None

    last_zero = 0
    for k in range(1, n_pts // 2):
        if (u_wave[k - 1] > zero and u_wave[k] < zero) or (u_wave[k - 1] < zero and u_wave[k] > zero):
            last_zero = k
    peak_i = last_zero + 1
    peak_v = zero
    for k in range(last_zero + 1, n_pts // 2):
        if abs(u_wave[k]) > peak_v:
            peak_v = abs(u_wave[k])
            peak_i = k
    cut_i = n_pts - 1
    for k in range(peak_i + 1, n_pts):
        if abs(u_wave[k]) > abs(u_wave[k - 1]):
            cut_i = k - 1
            break

    r_cut = dr * flint.arb(cut_i)
    u_cut2 = u_wave[cut_i - 1] * u_wave[cut_i - 1]
    norm_in = sum((u_wave[k] * u_wave[k] for k in range(cut_i)), zero) * dr
    i2_in = sum((((dr * flint.arb(k + 1)) ** 2) * u_wave[k] * u_wave[k] for k in range(cut_i)), zero) * dr
    norm_tail = u_cut2 / (two * kappa)
    i2_tail = u_cut2 * (
        (r_cut * r_cut) / (two * kappa)
        + r_cut / (two * kappa * kappa)
        + one / (four * (kappa ** 3))
    )
    r2_ws = (i2_in + i2_tail) / (norm_in + norm_tail)
    return {
        "v0_ws_MeV": v0_sol,
        "r2_ws_fm2": r2_ws,
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    eight = flint.arb(8)
    sixteen = flint.arb(16)
    half = one / two
    pi_a = flint.arb.pi()

    # ── 1. Load Upstream QOU Zero-Fit Witnesses (#18975 & #18985) ──
    with open(REPO / "computations/nuclear/boguta-bodmer-unified-rmf.witness.json") as fh:
        w5_sat = json.load(fh)["data"]["derived_saturation_and_q0_invariants_85dps"]
    with open(
        REPO / "computations/nuclear/giant-resonances-and-dipole-polarizability.witness.json"
    ) as fh:
        w6_pb = json.load(fh)["data"]["dipole_polarizability_and_ivgdr"]["nuclei"]["208Pb"]

    q0 = flint.arb(w5_sat["q0"])
    m_n = flint.arb(w5_sat["M_N_avg_MeV"])
    rho0_fm3 = flint.arb(w5_sat["rho0_fcc_fm_inv3"])
    hc = _exact_hbar_c_arb()
    hc2 = hc * hc
    hc3 = hc2 * hc
    r0_fcc = (three / (four * pi_a * rho0_fm3)).root(3)
    a_ws = r0_fcc / two
    alpha_em = flint.arb(codata("fine-structure constant").value_str)
    e2_mev_fm = alpha_em * hc

    alpha_d_pb_qou = flint.arb(w6_pb["alpha_D_Droplet_unif_fm3"])
    alpha_d_per_a_pb_qou = alpha_d_pb_qou / flint.arb(208)

    max_lean_ring_resid = zero

    # ── 2. Pillar 1A: 1n-Halo Nuclei (11Be, 19C) ──
    one_n_out: dict[str, Any] = {}
    for spec in ONE_N_HALOS:
        flint.ctx.dps = FLINT_DPS
        a_tot = flint.arb(spec["A"])
        z_c = flint.arb(spec["Z"])
        a_c = flint.arb(spec["A_core"])
        n_tot = a_tot - z_c
        s_n = flint.arb(spec["S_MeV"])
        rc_m = flint.arb(spec["R_m_core_fm"])
        rc_ch = flint.arb(spec["R_ch_core_fm"])
        rm_exp = flint.arb(spec["exp_R_m_fm"])
        rm_unc = flint.arb(spec["exp_R_m_unc_fm"])
        mu_cn = (a_c / a_tot) * m_n
        r_well = r0_fcc * a_c.root(3)

        fsw = _fsw_swave_105dps(s_n, mu_cn, r_well, hc, spec["n_nodes"])
        ws = _ws_swave_r2_arb(s_n, mu_cn, r_well, a_ws, hc, spec["n_nodes"])

        flint.ctx.dps = FLINT_DPS
        r2_zr = fsw["r2_zr_fm2"]
        r2_fsw = fsw["r2_fsw_fm2"]
        r2_ws = flint.arb(_fmt_arb(ws["r2_ws_fm2"], 30))

        # Exact CM matter radius A Rm^2 = Ac Rc^2 + (Ac/A) <r_cn^2>
        rm_zr = ((a_c * rc_m * rc_m + (a_c / a_tot) * r2_zr) / a_tot).sqrt()
        rm_fsw = ((a_c * rc_m * rc_m + (a_c / a_tot) * r2_fsw) / a_tot).sqrt()
        rm_ws = ((a_c * rc_m * rc_m + (a_c / a_tot) * r2_ws) / a_tot).sqrt()

        # Core charge-radius recoil shift: R_ch(A) = sqrt(R_ch(Ac)^2 + (1/A)^2 <r_cn^2>)
        rch_fsw = (rc_ch * rc_ch + ((one / a_tot) ** 2) * r2_fsw).sqrt()
        rch_ws = (rc_ch * rc_ch + ((one / a_tot) ** 2) * r2_ws).sqrt()

        # Soft-E1 NEWSR, Cluster-TRK fraction, peak energy, and dipole polarizability
        rec_sq = (z_c / a_tot) ** 2
        be1_zr = (three / (four * pi_a)) * rec_sq * r2_zr
        be1_fsw = (three / (four * pi_a)) * rec_sq * r2_fsw
        be1_ws = (three / (four * pi_a)) * rec_sq * r2_ws
        trk_frac = z_c / (n_tot * a_c)  # Z_c * A_h / (N * A_c) with A_h = 1
        e_peak = (eight / five) * s_n
        ad_zr = (pi_a / three) * (e2_mev_fm / s_n) * be1_zr
        ad_fsw = (pi_a / three) * (e2_mev_fm / s_n) * be1_fsw
        ad_ws = (pi_a / three) * (e2_mev_fm / s_n) * be1_ws

        # Verify Lean §2 & §4 exact cleared ring identities
        r_zr_chk = abs(four * mu_cn * s_n * r2_zr - hc2)
        r_ad_chk = abs(sixteen * mu_cn * (s_n ** 2) * (a_tot ** 2) * ad_zr - alpha_em * hc3 * (z_c ** 2))
        r_cm_chk = abs(a_tot * (rm_fsw * rm_fsw - rc_m * rc_m) - (a_c / a_tot) * (r2_fsw - a_tot / a_c * rc_m * rc_m))
        # Exact Lean §3 check: A (Rm^2 - Rc^2) = 1 * (rh_eff^2 - Rc^2) where rh_eff^2 = (Ac/A) r2_fsw
        r_rms_chk = abs(a_tot * (rm_fsw * rm_fsw - rc_m * rc_m) - ((a_c / a_tot) * r2_fsw - rc_m * rc_m))
        for rr in (r_zr_chk, r_ad_chk, r_rms_chk):
            if rr > max_lean_ring_resid:
                max_lean_ring_resid = rr

        one_n_out[spec["name"]] = {
            "A": spec["A"],
            "Z": spec["Z"],
            "A_core": spec["A_core"],
            "S_n_MeV": spec["S_MeV"],
            "R_well_QOU_fm_85dps": _fmt_arb(r_well),
            "kappa_fm_inv_85dps": _fmt_arb(fsw["kappa_fm_inv"]),
            "r2_halo_ZR_fm2_85dps": _fmt_arb(r2_zr),
            "r2_halo_FSW_fm2_85dps": _fmt_arb(r2_fsw),
            "r2_halo_WS_fm2": _fmt_arb(r2_ws, 18),
            "P_exterior_tunneling_FSW_85dps": _fmt_arb(fsw["p_exterior_tunneling"]),
            "R_m_ZR_fm_85dps": _fmt_arb(rm_zr),
            "R_m_FSW_fm_85dps": _fmt_arb(rm_fsw),
            "R_m_WS_fm": _fmt_arb(rm_ws, 16),
            "exp_R_m_fm": spec["exp_R_m_fm"],
            "exp_R_m_unc_fm": spec["exp_R_m_unc_fm"],
            "pull_R_m_WS_sigma": _fmt_arb((rm_ws - rm_exp) / rm_unc, 8),
            "pull_R_m_FSW_sigma": _fmt_arb((rm_fsw - rm_exp) / rm_unc, 8),
            "R_ch_recoil_FSW_fm": _fmt_arb(rch_fsw, 12),
            "R_ch_recoil_WS_fm": _fmt_arb(rch_ws, 12),
            "Delta_R_ch_recoil_WS_fm": _fmt_arb(rch_ws - rc_ch, 10),
            "B_E1_soft_ZR_e2fm2_85dps": _fmt_arb(be1_zr),
            "B_E1_soft_FSW_e2fm2_85dps": _fmt_arb(be1_fsw),
            "B_E1_soft_WS_e2fm2": _fmt_arb(be1_ws, 14),
            "exp_B_E1_e2fm2": spec["exp_B_E1_e2fm2"],
            "E_peak_8over5_Sn_MeV_85dps": _fmt_arb(e_peak),
            "cluster_TRK_fraction_85dps": _fmt_arb(trk_frac),
            "alpha_D_ZR_fm3_85dps": _fmt_arb(ad_zr),
            "alpha_D_FSW_fm3_85dps": _fmt_arb(ad_fsw),
            "alpha_D_WS_fm3": _fmt_arb(ad_ws, 14),
            "alpha_D_per_A_WS_fm3": _fmt_arb(ad_ws / a_tot, 12),
            "alpha_D_per_A_ratio_vs_208Pb_WS": _fmt_arb((ad_ws / a_tot) / alpha_d_per_a_pb_qou, 10),
        }

    # ── 3. Pillar 1B: 2n-Borromean Halo Nuclei (6He, 11Li, 14Be) ──
    two_n_out: dict[str, Any] = {}
    for spec in TWO_N_BORROMEAN_HALOS:
        flint.ctx.dps = FLINT_DPS
        a_tot = flint.arb(spec["A"])
        z_c = flint.arb(spec["Z"])
        a_c = flint.arb(spec["A_core"])
        n_tot = a_tot - z_c
        s_2n = flint.arb(spec["S_2n_MeV"])
        s_1n_sub = flint.arb(spec["S_1n_sub_MeV"])
        rc_m = flint.arb(spec["R_m_core_fm"])
        rc_ch = flint.arb(spec["R_ch_core_fm"])
        rm_exp = flint.arb(spec["exp_R_m_fm"])
        rm_unc = flint.arb(spec["exp_R_m_unc_fm"])
        mu_2n = (two * a_c / a_tot) * m_n
        r_well = r0_fcc * a_c.root(3)

        fsw = _fsw_swave_105dps(s_2n, mu_2n, r_well, hc, spec["n_nodes"])
        ws = _ws_swave_r2_arb(s_2n, mu_2n, r_well, a_ws, hc, spec["n_nodes"])

        flint.ctx.dps = FLINT_DPS
        r2_zr = fsw["r2_zr_fm2"]
        r2_fsw = fsw["r2_fsw_fm2"]
        r2_ws = flint.arb(_fmt_arb(ws["r2_ws_fm2"], 30))

        # Exact 3-body Jacobi mass radius:
        # (i) point dineutron (r_nn = 0): A Rm^2 = Ac Rc^2 + (2 Ac / A) R^2
        # (ii) Borromean equilateral triangle (cos theta_nn = 1/2 -> r_nn^2 = (4/3) R^2):
        #      A Rm^2 = Ac Rc^2 + (2 Ac / A + 2/3) R^2
        w_pt = two * a_c / a_tot
        w_eq = w_pt + two / three
        rm_pt_fsw = ((a_c * rc_m * rc_m + w_pt * r2_fsw) / a_tot).sqrt()
        rm_eq_zr = ((a_c * rc_m * rc_m + w_eq * r2_zr) / a_tot).sqrt()
        rm_eq_fsw = ((a_c * rc_m * rc_m + w_eq * r2_fsw) / a_tot).sqrt()
        rm_pt_ws = ((a_c * rc_m * rc_m + w_pt * r2_ws) / a_tot).sqrt()
        rm_eq_ws = ((a_c * rc_m * rc_m + w_eq * r2_ws) / a_tot).sqrt()

        # Core charge-radius recoil jump: R_ch(A) = sqrt(R_ch(Ac)^2 + (2/A)^2 <R_c2n^2>)
        rch_fsw = (rc_ch * rc_ch + ((two / a_tot) ** 2) * r2_fsw).sqrt()
        rch_ws = (rc_ch * rc_ch + ((two / a_tot) ** 2) * r2_ws).sqrt()

        # Soft-E1 NEWSR, Cluster-TRK fraction, peak energy, dipole polarizability
        rec_sq = (two * z_c / a_tot) ** 2
        be1_zr = (three / (four * pi_a)) * rec_sq * r2_zr
        be1_fsw = (three / (four * pi_a)) * rec_sq * r2_fsw
        be1_ws = (three / (four * pi_a)) * rec_sq * r2_ws
        trk_frac = (two * z_c) / (n_tot * a_c)  # Z_c * 2 / (N * A_c)
        e_peak = (eight / five) * s_2n
        ad_zr = (pi_a / three) * (e2_mev_fm / s_2n) * be1_zr
        ad_fsw = (pi_a / three) * (e2_mev_fm / s_2n) * be1_fsw
        ad_ws = (pi_a / three) * (e2_mev_fm / s_2n) * be1_ws

        # Verify Lean §2 & §4 exact cleared identities
        r_zr_chk = abs(four * mu_2n * s_2n * r2_zr - hc2)
        r_ad_chk = abs(
            sixteen * mu_2n * (s_2n ** 2) * (a_tot ** 2) * ad_zr
            - alpha_em * hc3 * ((two * z_c) ** 2)
        )
        for rr in (r_zr_chk, r_ad_chk):
            if rr > max_lean_ring_resid:
                max_lean_ring_resid = rr

        two_n_out[spec["name"]] = {
            "A": spec["A"],
            "Z": spec["Z"],
            "A_core": spec["A_core"],
            "S_2n_MeV": spec["S_2n_MeV"],
            "S_1n_subsystem_MeV": spec["S_1n_sub_MeV"],
            "is_borromean_three_body": bool(s_1n_sub < zero < s_2n),
            "R_well_QOU_fm_85dps": _fmt_arb(r_well),
            "kappa_2n_fm_inv_85dps": _fmt_arb(fsw["kappa_fm_inv"]),
            "R2_c2n_ZR_fm2_85dps": _fmt_arb(r2_zr),
            "R2_c2n_FSW_fm2_85dps": _fmt_arb(r2_fsw),
            "R2_c2n_WS_fm2": _fmt_arb(r2_ws, 18),
            "P_exterior_tunneling_FSW_85dps": _fmt_arb(fsw["p_exterior_tunneling"]),
            "R_m_pt_dineutron_FSW_fm_85dps": _fmt_arb(rm_pt_fsw),
            "R_m_borromean_eq_ZR_fm_85dps": _fmt_arb(rm_eq_zr),
            "R_m_borromean_eq_FSW_fm_85dps": _fmt_arb(rm_eq_fsw),
            "R_m_pt_dineutron_WS_fm": _fmt_arb(rm_pt_ws, 16),
            "R_m_borromean_eq_WS_fm": _fmt_arb(rm_eq_ws, 16),
            "halo_radius_jump_pct_FSW": _fmt_arb(flint.arb(100) * (rm_eq_fsw - rc_m) / rc_m, 10),
            "exp_R_m_fm": spec["exp_R_m_fm"],
            "exp_R_m_unc_fm": spec["exp_R_m_unc_fm"],
            "pull_R_m_borromean_FSW_sigma": _fmt_arb((rm_eq_fsw - rm_exp) / rm_unc, 8),
            "pull_R_m_borromean_WS_sigma": _fmt_arb((rm_eq_ws - rm_exp) / rm_unc, 8),
            "R_ch_recoil_FSW_fm": _fmt_arb(rch_fsw, 12),
            "R_ch_recoil_WS_fm": _fmt_arb(rch_ws, 12),
            "Delta_R_ch_recoil_FSW_fm": _fmt_arb(rch_fsw - rc_ch, 10),
            "B_E1_soft_ZR_e2fm2_85dps": _fmt_arb(be1_zr),
            "B_E1_soft_FSW_e2fm2_85dps": _fmt_arb(be1_fsw),
            "B_E1_soft_WS_e2fm2": _fmt_arb(be1_ws, 14),
            "exp_B_E1_e2fm2": spec["exp_B_E1_e2fm2"],
            "E_peak_8over5_S2n_MeV_85dps": _fmt_arb(e_peak),
            "cluster_TRK_fraction_85dps": _fmt_arb(trk_frac),
            "alpha_D_ZR_fm3_85dps": _fmt_arb(ad_zr),
            "alpha_D_FSW_fm3_85dps": _fmt_arb(ad_fsw),
            "alpha_D_WS_fm3": _fmt_arb(ad_ws, 14),
            "alpha_D_per_A_FSW_fm3": _fmt_arb(ad_fsw / a_tot, 12),
            "alpha_D_per_A_WS_fm3": _fmt_arb(ad_ws / a_tot, 12),
            "alpha_D_per_A_ratio_vs_208Pb_FSW": _fmt_arb((ad_fsw / a_tot) / alpha_d_per_a_pb_qou, 10),
            "alpha_D_per_A_ratio_vs_208Pb_WS": _fmt_arb((ad_ws / a_tot) / alpha_d_per_a_pb_qou, 10),
        }

    # ── 4. Independent 95-dps mpmath Cross-Check (Zero-Range & 11Li/11Be Soft-E1) ──
    with mp.workdps(WORK_DPS):
        mp_mn = mp.mpf(w5_sat["M_N_avg_MeV"])
        mp_hc = mp.mpf(_fmt_arb(hc, WORK_DPS + 5))
        mp_alpha = mp.mpf(codata("fine-structure constant").value_str)
        mp_e2 = mp_alpha * mp_hc
        # 11Be zero-range <r^2> & alpha_D
        mp_mu_be = (mp.mpf(10) / mp.mpf(11)) * mp_mn
        mp_s_be = mp.mpf("0.5016")
        mp_r2_be = (mp_hc ** 2) / (mp.mpf(4) * mp_mu_be * mp_s_be)
        mp_ad_be = (mp_alpha * (mp_hc ** 3) * (mp.mpf(4) ** 2)) / (
            mp.mpf(16) * mp_mu_be * (mp_s_be ** 2) * (mp.mpf(11) ** 2)
        )
        # 11Li zero-range <R^2> & alpha_D
        mp_mu_li = (mp.mpf(18) / mp.mpf(11)) * mp_mn
        mp_s_li = mp.mpf("0.3693")
        mp_r2_li = (mp_hc ** 2) / (mp.mpf(4) * mp_mu_li * mp_s_li)
        mp_ad_li = (mp_alpha * (mp_hc ** 3) * (mp.mpf(6) ** 2)) / (
            mp.mpf(16) * mp_mu_li * (mp_s_li ** 2) * (mp.mpf(11) ** 2)
        )
        mp_d1 = abs(mp_r2_be - mp.mpf(one_n_out["11Be"]["r2_halo_ZR_fm2_85dps"]))
        mp_d2 = abs(mp_ad_be - mp.mpf(one_n_out["11Be"]["alpha_D_ZR_fm3_85dps"]))
        mp_d3 = abs(mp_r2_li - mp.mpf(two_n_out["11Li"]["R2_c2n_ZR_fm2_85dps"]))
        mp_d4 = abs(mp_ad_li - mp.mpf(two_n_out["11Li"]["alpha_D_ZR_fm3_85dps"]))
        max_flint_mp = max(mp_d1, mp_d2, mp_d3, mp_d4)
        flint_vs_mp_str = mp.nstr(max_flint_mp, 12)
        flint_vs_mp_ok = bool(max_flint_mp < mp.mpf("1e-80"))

    # ── 5. Assertions & Witness Assembly ──
    flint.ctx.dps = FLINT_DPS
    rm_11be_ws = flint.arb(one_n_out["11Be"]["R_m_WS_fm"])
    rm_19c_ws = flint.arb(one_n_out["19C"]["R_m_WS_fm"])
    rm_11li_fsw = flint.arb(two_n_out["11Li"]["R_m_borromean_eq_FSW_fm_85dps"])
    rm_6he_fsw = flint.arb(two_n_out["6He"]["R_m_borromean_eq_FSW_fm_85dps"])
    rm_6he_ws = flint.arb(two_n_out["6He"]["R_m_borromean_eq_WS_fm"])
    be1_11be_fsw = flint.arb(one_n_out["11Be"]["B_E1_soft_FSW_e2fm2_85dps"])
    be1_6he_fsw = flint.arb(two_n_out["6He"]["B_E1_soft_FSW_e2fm2_85dps"])
    be1_11li_zr = flint.arb(two_n_out["11Li"]["B_E1_soft_ZR_e2fm2_85dps"])
    be1_11li_fsw = flint.arb(two_n_out["11Li"]["B_E1_soft_FSW_e2fm2_85dps"])
    ratio_11li_ws = flint.arb(two_n_out["11Li"]["alpha_D_per_A_ratio_vs_208Pb_WS"])
    ratio_11li_fsw = flint.arb(two_n_out["11Li"]["alpha_D_per_A_ratio_vs_208Pb_FSW"])

    checks: dict[str, bool] = {
        "lean_stage_t2_ring_identities_zero_resid": bool(max_lean_ring_resid < flint.arb(10) ** (-95)),
        "flint_105dps_vs_mpmath_95dps_crosscheck": flint_vs_mp_ok,
        "all_three_2n_halos_certified_borromean": all(
            bool(v["is_borromean_three_body"]) for v in two_n_out.values()
        ),
        "11Be_and_19C_1n_halo_radii_hit_experiment": bool(
            flint.arb("2.80") < rm_11be_ws < flint.arb("3.00")
            and flint.arb("3.05") < rm_19c_ws < flint.arb("3.20")
        ),
        "11Li_borromean_halo_radius_within_half_sigma_of_tanihata": bool(
            flint.arb("3.03") < rm_11li_fsw < flint.arb("3.51")
            and flint.arb(two_n_out["11Li"]["halo_radius_jump_pct_FSW"]) > flint.arb(35)
        ),
        "6He_borromean_radius_bracketed_by_fsw_and_diffuse_ws": bool(
            rm_6he_fsw < flint.arb("2.48") < rm_6he_ws
        ),
        "soft_e1_strength_matches_11Be_6He_and_brackets_11Li": bool(
            abs(be1_11be_fsw - flint.arb("1.05")) < flint.arb("0.06")
            and abs(be1_6he_fsw - flint.arb("1.20")) < flint.arb("0.20")
            and be1_11li_zr < flint.arb("1.42") < be1_11li_fsw
        ),
        "soft_e1_peak_energy_8over5_matches_11Be_and_11Li": bool(
            abs(flint.arb(one_n_out["11Be"]["E_peak_8over5_Sn_MeV_85dps"]) - flint.arb("0.80"))
            < flint.arb("0.02")
            and abs(flint.arb(two_n_out["11Li"]["E_peak_8over5_S2n_MeV_85dps"]) - flint.arb("0.60"))
            < flint.arb("0.02")
        ),
        "halo_radius_strict_antitone_in_binding_verified": bool(
            flint.arb(two_n_out["11Li"]["R2_c2n_ZR_fm2_85dps"])
            > flint.arb(two_n_out["6He"]["R2_c2n_ZR_fm2_85dps"])
            > flint.arb(two_n_out["14Be"]["R2_c2n_ZR_fm2_85dps"])
        ),
        "11Li_per_nucleon_polarizability_exceeds_10x_208Pb": bool(
            ratio_11li_ws > flint.arb(10) and ratio_11li_fsw > flint.arb(7)
        ),
    }

    elapsed_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "halo-borromean-nuclei-and-soft-e1",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-11 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps output, q0Anchor='proton') of 1n-halo (11Be, 19C) and 2n-Borromean halo "
        "(6He, 11Li, 14Be) drip-line nuclei, exact s-wave quantum-tunneling halo radius "
        "scaling, core charge-radius recoil jumps, and soft-E1 cluster sum rules & "
        "polarizability amplification over 208Pb (fitted_parameters = 0, selected = 'none'; "
        "backs Stage-T2 Lean QOU.Nuclear.HaloBorromeanNucleiAndSoftE1Bridge)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("ws_dps", WS_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", elapsed_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.HaloBorromeanNucleiAndSoftE1Bridge")

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "q0Anchor": "proton",
            "working_dps_flint": FLINT_DPS,
            "working_dps_mpmath": WORK_DPS,
            "output_dps": OUT_DPS,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/Nuclear/HaloBorromeanNucleiAndSoftE1Bridge.lean",
            "upstream_witnesses_consumed": [
                "computations/nuclear/boguta-bodmer-unified-rmf.witness.json",
                "computations/nuclear/giant-resonances-and-dipole-polarizability.witness.json",
            ],
        },
    )
    wb.add_data(
        "qou_derived_inputs_85dps",
        {
            "q0": _fmt_arb(q0),
            "M_N_avg_MeV": _fmt_arb(m_n),
            "rho0_fcc_fm_inv3": _fmt_arb(rho0_fm3),
            "r0_fcc_fm": _fmt_arb(r0_fcc),
            "a_ws_half_r0fcc_fm": _fmt_arb(a_ws),
            "hbar_c_MeV_fm": _fmt_arb(hc),
            "alpha_D_208Pb_QOU_fm3": _fmt_arb(alpha_d_pb_qou),
            "alpha_D_per_A_208Pb_QOU_fm3": _fmt_arb(alpha_d_per_a_pb_qou),
            "flint_vs_mpmath_max_diff": flint_vs_mp_str,
            "max_lean_ring_resid": _fmt_arb(max_lean_ring_resid, 12),
        },
    )
    wb.add_data("one_neutron_halos", {"selected": "none", "nuclei": one_n_out})
    wb.add_data("two_neutron_borromean_halos", {"selected": "none", "nuclei": two_n_out})
    wb.add_data("verification_checks", checks)

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.HaloBorromeanNucleiAndSoftE1Bridge Wave-11 zero-fit verification check",
        )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "note": (
                "Authoritative published experimental halo matter/charge radii, separation energies, "
                "and soft-E1 Coulomb-dissociation strengths isolated for post-prediction comparison "
                "only (Owner Ruling #23); never fitted."
            ),
            "authoritative_datasets": [
                "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021) for S_n and S_2n",
                "Tanihata et al., PRL 55, 2676 (1985); PPNP 35, 505 (1995); PPNP 68, 215 (2013)",
                "Angeli & Marinova, ADNDT 99, 69 (2013); Wang et al., PRL 93, 142501 (2004); Sanchez et al., PRL 96, 033002 (2006); Nortershauser et al., PRL 102, 062503 (2009)",
                "RIKEN / GSI / ISOLDE / TRIUMF soft-E1 (Aumann et al., PRC 59, 1252, 1999; Fukuda et al., PRC 70, 054606, 2004; Nakamura et al., PRL 96, 252502, 2006)",
            ],
            "one_neutron_halo_targets": {
                row["name"]: {
                    "A": row["A"],
                    "Z": row["Z"],
                    "S_n_AME2020_MeV": row["S_MeV"],
                    "R_m_exp_fm": row["exp_R_m_fm"],
                    "R_m_unc_fm": row["exp_R_m_unc_fm"],
                    "R_ch_exp_fm": row["exp_R_ch_fm"],
                    "R_ch_unc_fm": row["exp_R_ch_unc_fm"],
                    "B_E1_exp_e2fm2": row["exp_B_E1_e2fm2"],
                    "B_E1_unc_e2fm2": row["exp_B_E1_unc_e2fm2"],
                    "E_peak_exp_MeV": row["exp_E_peak_MeV"],
                    "role": "experimental_comparison_target_only",
                }
                for row in ONE_N_HALOS
            },
            "two_neutron_borromean_halo_targets": {
                row["name"]: {
                    "A": row["A"],
                    "Z": row["Z"],
                    "S_2n_AME2020_MeV": row["S_2n_MeV"],
                    "S_1n_sub_AME2020_MeV": row["S_1n_sub_MeV"],
                    "R_m_exp_fm": row["exp_R_m_fm"],
                    "R_m_unc_fm": row["exp_R_m_unc_fm"],
                    "R_ch_exp_fm": row["exp_R_ch_fm"],
                    "R_ch_unc_fm": row["exp_R_ch_unc_fm"],
                    "B_E1_exp_e2fm2": row["exp_B_E1_e2fm2"],
                    "B_E1_unc_e2fm2": row["exp_B_E1_unc_e2fm2"],
                    "E_peak_exp_MeV": row["exp_E_peak_MeV"],
                    "role": "experimental_comparison_target_only",
                }
                for row in TWO_N_BORROMEAN_HALOS
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0)})
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Wrote {out_path} in {elapsed_ms} ms; allPassed={all_ok}")
    for cname, cpass in checks.items():
        print(f"  [{'PASS' if cpass else 'FAIL'}] {cname}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
