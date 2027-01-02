#!/usr/bin/env python3
# polynomial_q_not_applicable: Standard-Model radiative relation (Passarino-Veltman B0 integrals, logarithms)
# evaluated on QOU masses; the q-dependence enters only through the upstream witnesses.
"""MS-bar sin^2 theta_W(M_Z) from QOU's on-shell M_W/M_Z through the full-SM rho-hat (kappa-hat route).

Conditional on conj:wz-carrier-fibre-surface-mass (the M_Z/M_W ratio (P3/P2)([2]_q/2)^2) and
ident:electroweak-higgs-torus-link-triplet. Owner card 2026-12-18 15:49:59Z, option "Promote, record
t28 negative".

Relation (Degrassi-Fanchiotti-Sirlin 1991; Degrassi-Gambino-Giardino 2015 [DGG], arXiv:1411.7040,
eqs. 3, 33-35):  rho-hat = c^2_OS / c-hat^2 = 1/(1 - Y),  so  s-hat^2(mu) = 1 - c^2_OS (1 - Y),
Y = Y1 + Y_ho, with
  Y1   = DGG eq. (A4), complete SM one loop (light fermions massless), B0 finite part (A5), mu = M_Z;
  Y_ho = DGG eq. (41) fit (full two-loop Y(2), O(alpha alpha_s), leading three-loop terms).
s-hat^2 is solved self-consistently. DGG's MS-bar does not decouple the top; the PDG s-hat^2_Z does.
Conversion (one-loop vector gamma-Z top vacuum polarisation, q^2 << m_t^2):
  s-hat^2_Z = s-hat^2_ND - (alpha-hat/pi)(N_c Q_t / 3)(1/4 - (2/3) s-hat^2) ln(m_t^2/mu^2).

Inputs and their status (recorded in the witness):
  * M_W, M_Z, s^2_OS, alpha(0): QOU (weinberg-two-stage-chiral-threshold witness).
  * M_t pole: QOU top row arm y_t(M_R) = g_U, N_H = 2 (heavy-quark-unification-rg witness).
  * m_H: QOU tree (on-shell) reading of the Plancherel premise, 124.9034 GeV, key
    m_H_plancherel_bare_GeV_85dps (higgs-quartic-plancherel-rg witness); owner tap 2027-01-01 23:46:20Z,
    "Yes, use the tree value", the same reading as the Higgs row.
  * alpha_s(M_Z): QOU 2L-4L bracket midpoint (strong-coupling-upward-rg-audit witness); its row is
    Selected because measured charm and bottom masses enter as thresholds.
  * m_b: QOU MS-bar m_b(m_b), P2 rung y_b = y_tau at M_U = Lambda_EWB (heavy-quark-unification-rg witness).
  * EXTERNAL (not QOU): Delta alpha_had^(5)(M_Z^2) = 0.02783 +- 0.00006 (PDG 2024), entering only the
    alpha-hat prefactor of Y1 through the DGG eq. (43) fit; the DGG fit constants and CODATA alpha(0)
    used to rescale that fit to QOU's alpha(0).
The comparison value (PDG s-hat^2_Z = 0.23129 +- 0.00004) is read only after the value is computed.

Port of the preregistered scripts kappa_dgg.py / kappa_route.py (2026-12-18), at 60 working digits,
with one change: B0 is evaluated in closed form instead of by quadrature. The preregistered quadrature
did not split at the zeros of the integrand above threshold, so B0(M_Z^2; m_b, m_b) was off by 4e-4,
which moved s-hat^2_Z by about -7e-8 (0.23124723 -> 0.23124716). No float64 enters a
reported value.

Usage: python3 computations/standard_model/sin2_thetaw_kappa_hat_dgg.py
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import sys
from pathlib import Path

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

WORK_DPS = 60
OUT_DPS = 50

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

from mpmath import mp, mpc, mpf, log, pi, sqrt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402

SM = "computations/standard_model"
W_TWO_STAGE = f"{SM}/weinberg-two-stage-chiral-threshold.witness.json"
W_HEAVY = f"{SM}/heavy-quark-unification-rg.witness.json"
W_HIGGS = f"{SM}/higgs-quartic-plancherel-rg.witness.json"
W_ALPHA_S = f"{SM}/strong-coupling-upward-rg-audit.witness.json"

# External inputs (not QOU), shared with higgs_quartic_plancherel_rg_probe.py, which evaluates the same
# kappa-hat route at its own q so that its reference s-hat^2(M_Z) is the SM image of its own M_W/M_Z.
DA5_HAD_EXTERNAL = "0.02783"  # Delta alpha_had^(5)(M_Z^2), PDG 2024
DA5_HAD_EXTERNAL_UNC = "0.00006"
INV_ALPHA0_CODATA = "137.035999177"  # only rescales the DGG eq. (43) alpha-hat fit to QOU alpha(0)
MT_POLE_PATH = "top_sector_arms/type_b_alpha_s_mid__NH2/arms/yt_MR_eq_gU/mt_pole_1loop_yuk_gbgs2_gev"
MB_MSBAR_PATH = ("bottom_charm_georgi_jarlskog_arms/type_b_alpha_s_mid__type_b_leptons__NH2/thresholds/"
                 "MU_Lambda_EWB_cubic/mb_msbar_mb_gev")  # P2 rung (owner tap 2027-01-02; F19 window retired)
ALPHA_S_PATH = ("side_by_side_ir_anchor_arms/arm_type_b_gluon_reflection_dressed/"
                "perturbative_2loop_4loop_bracket_midpoint_at_MZ/alpha_s_MZ")


# ---------------------------------------------------------------------------
# DGG 2015 (arXiv:1411.7040): Y = Y1 (eq. A4) + Y_ho (eq. 41 fit). Faithful port of kappa_dgg.py.
# ---------------------------------------------------------------------------

def lnb(x, mu2):
    return log(x / mu2)


def B0(s, x, y, mu2):
    """Finite part of the Passarino-Veltman B0 (DGG eq. A5), real part, in closed form.

    DGG eq. (A5) is B0(s; x, y) = -int_0^1 ln|t x + (1 - t) y - t(1 - t) s| / mu^2 dt (x, y squared masses).
    Its closed form ('t Hooft-Veltman; Denner 1993, eq. 4.23, with the divergence Delta removed) is
      2 - ln(m0 m1 / mu^2) + (m0^2 - m1^2)/s ln(m1/m0) - (m0 m1 / s)(1/r - r) ln r,
    r, 1/r the roots of z^2 - (m0^2 + m1^2 - s)/(m0 m1) z + 1 = 0 (checked: B0(m^2; m, m) = 2 - pi/sqrt 3); the real part does not depend on the
    branch of ln r (below threshold |r| = 1 and (1/r - r) ln r is real; above it r < 0 and 1/r - r is
    real). No quadrature."""
    m0, m1 = sqrt(y), sqrt(x)
    b = (y + x - s) / (m0 * m1)
    disc = mp.sqrt(mpc(b * b - 4))
    r = (b + disc) / 2
    val = (2 - log(m0 * m1 / mu2) + (y - x) / s * log(m1 / m0)
           - (m0 * m1 / s) * (1 / r - r) * mp.log(r))
    return mp.re(val)


def Y1(mW, mZ, mH, mt, mb, ahat, s2hat, mu=None):
    """DGG eq. (A4): complete SM one-loop Y1, transcribed term by term (10 bosonic, 10 fermionic)."""
    mu2 = (mZ if mu is None else mu) ** 2
    W2, Z2, H2, T2, b2 = mW**2, mZ**2, mH**2, mt**2, mb**2
    c2 = W2 / Z2
    ch2 = 1 - s2hat
    zW, zZ = H2 / W2, H2 / Z2
    bW, bZ = b2 / W2, b2 / Z2
    tW, tZ = T2 / W2, T2 / Z2
    L = lambda x: lnb(x, mu2)
    Nc = 3
    t = []
    t.append((1 + 8 * ch2) / (12 * c2**2))
    t.append((175 - 416 * ch2 + 240 * ch2**2) / (36 * c2))
    t.append((262 - 288 * ch2 + 3 * zW**2 - 3 * zW * zZ) / 36)
    t.append(((1 + 8 * ch2) / (12 * c2) + (zW - 30 + 64 * ch2 - 48 * ch2**2) / 12) * L(W2))
    t.append(-((1 + 8 * ch2) / (12 * c2**2) + (zZ + 34 - 96 * ch2 + 48 * ch2**2) / (12 * c2)) * L(Z2))
    t.append(-zW**2 * (1 - c2) / 12 * L(H2))  # 's^2' read as on-shell s^2 (transcription check, eq. 44)
    t.append(((11 * ch2 + 1) / (3 * c2) + 4 * ch2 - (8 * ch2 + 1) / (12 * c2**2) - 1 / ch2 + 2) * B0(W2, Z2, W2, mu2))
    t.append(((1 - 4 * ch2 - 36 * ch2**2) / (12 * c2) + (5 - 8 * ch2 - 12 * ch2**2) / 3) * B0(Z2, W2, W2, mu2))
    t.append(-((zW - 4) * zW / 12 + 1) * B0(W2, H2, W2, mu2))
    t.append(((zZ - 4) * zW / 12 + 1 / ch2) * B0(Z2, H2, Z2, mu2))
    boson = sum(t)
    f = []
    f.append((11 - 22 * ch2 + 20 * ch2**2) / (9 * c2))
    f.append(-(tW - bW) ** 2 / 6)
    f.append(mpf(-1))
    f.append(mpf(2) / 3 * L(W2))
    f.append(-(40 * ch2**2 - 44 * ch2 + 22) / (27 * c2) * L(Z2))
    f.append((9 * (bW - tW) - 8 - 8 * ch2 + 16 * ch2**2) / 54 * bW * L(b2))
    f.append((9 * (tW - bW) + 16 - 80 * ch2 + 64 * ch2**2) / 54 * tW * L(T2))
    f.append((5 - 4 * ch2 + 8 * ch2**2 + (16 * ch2**2 - 8 * ch2 - 17) * bZ) / (54 * c2) * B0(Z2, b2, b2, mu2))
    f.append((17 - 40 * ch2 + 32 * ch2**2 + (64 * ch2**2 - 80 * ch2 + 7) * tZ) / (54 * c2) * B0(Z2, T2, T2, mu2))
    f.append(((tW - bW) ** 2 + bW + tW - 2) / 6 * B0(W2, T2, b2, mu2))
    ferm = Nc * sum(f)
    pref = ahat / (4 * pi * s2hat)
    return pref * (boson + ferm), pref * boson, pref * ferm


def Yho(mt, mH, als, s2hat):
    """DGG eq. (41): higher-order fit, 1e-4 (y0 + y1 ds + y2 dt + y3 dH + y4 das)."""
    ds = s2hat / mpf("0.231") - 1
    dt = (mt / mpf("173.34")) ** 2 - 1
    dH = log(mH / mpf("125.15"))
    das = als / mpf("0.1184") - 1
    y = [mpf("-18.616753"), mpf("15.972019"), mpf("-16.216781"), mpf("0.0152367"), mpf("-13.633472")]
    return mpf("1e-4") * (y[0] + y[1] * ds + y[2] * dt + y[3] * dH + y[4] * das)


def s2hat_from_masses(mW, mZ, mH, mt, mb, ahat, als, ho=True, s0=mpf("0.231"), mu=None):
    """Self-consistent s-hat^2_ND = 1 - c^2_OS (1 - Y(s-hat^2))."""
    c2 = (mW / mZ) ** 2
    s = s0
    tol = mpf(10) ** (-(WORK_DPS - 10))
    for _ in range(200):
        Y = Y1(mW, mZ, mH, mt, mb, ahat, s, mu)[0] + (Yho(mt, mH, als, s) if ho else 0)
        snew = 1 - c2 * (1 - Y)
        if abs(snew - s) < tol:
            s = snew
            break
        s = snew
    else:
        raise RuntimeError("s-hat^2 iteration did not converge")
    return s, Y


def ahat_dgg(mt, mH, als, da5, a0_scale=mpf(1)):
    """DGG eq. (43) fit of alpha-hat_ND(M_Z); a0_scale = alpha(0)_QOU / alpha(0)_CODATA."""
    dH = log(mH / mpf("125.15"))
    dT = log(mt / mpf("173.34"))
    das = als / mpf("0.1184") - 1
    d5 = da5 / mpf("0.02750") - 1
    a = 1 / mpf("128.13385") + mpf("1e-3") * (mpf("-0.00005246") * dH + mpf("-0.01688835") * dT
                                             + mpf("0.00014109") * das + mpf("0.22909789") * d5)
    return a * a0_scale


def decouple(s2nd, ahat, mt, mu):
    """PDG top decoupling of the gamma-Z mixing: N_c Q_t / 3 = 3 (2/3) / 3."""
    return s2nd - ahat / pi * (mpf(3) * mpf(2) / 3 / 3) * (mpf(1) / 4 - mpf(2) / 3 * s2nd) * log(mt**2 / mu**2)


def run(mW, mZ, mH, mt, mb, als, ahat, mu=None, ho=True):
    s_nd, Y = s2hat_from_masses(mW, mZ, mH, mt, mb, ahat, als, ho=ho, mu=mu)
    y1 = Y1(mW, mZ, mH, mt, mb, ahat, s_nd, mu)
    yh = Yho(mt, mH, als, s_nd)
    s_d = decouple(s_nd, ahat, mt, mZ if mu is None else mu)
    s2os = 1 - (mW / mZ) ** 2
    return dict(s2os=s2os, s_nd=s_nd, s_d=s_d, k_nd=s_nd / s2os, k_d=s_d / s2os, Y=Y, Y1=y1[0], Y1b=y1[1],
                Y1f=y1[2], Yho=yh, dec=s_d - s_nd)


def two_p(m, hv):
    """2 P_m(h) = sum_j C(m+j, 2j) h^(2j), the two-strand Plancherel trace (exact integer binomials)."""
    return sum(mp.binomial(m + j, 2 * j) * hv ** (2 * j) for j in range(m + 1))


def twist_ratio(f, qv):
    """M_Z/M_W for the carriers read with f extra full twists: 2P_(f+2) [2]_q^2 / (4 * 2P_(f+1)).
    f = 1 is StepFromHeckeTrace (the value shown); f = 0 is the leptons' bit. The bit is free
    (QOU.StandardModel.WZFibreSurfaceChoiceIndependence.wz_choice_independent)."""
    hv = qv - 1 / qv
    return two_p(f + 2, hv) * (qv + 1 / qv) ** 2 / (4 * two_p(f + 1, hv))


def _get(d, path):
    for k in path.split("/"):
        d = d[k]
    return mpf(d)


def main() -> int:
    wb = WitnessBuilder("sin2-thetaw-kappa-hat-dgg", engine="mpmath", output_dir=_HERE.parent)
    wb.set_output_dps(OUT_DPS)
    wb.set_content_block("conj:wz-carrier-fibre-surface-mass")
    two = wb.add_upstream(_ROOT / W_TWO_STAGE)["data"]
    hvy = wb.add_upstream(_ROOT / W_HEAVY)["data"]
    hig = wb.add_upstream(_ROOT / W_HIGGS)["data"]
    als_w = wb.add_upstream(_ROOT / W_ALPHA_S)["data"]

    cal = two["calibration_and_electroweak_scales"]
    MW = mpf(cal["MW_qou_onshell_GeV_85dps"])
    MZ = mpf(cal["MZ_qou_onshell_GeV_85dps"])
    s2os_w = mpf(cal["sin2_thetaW_onshell_qou_85dps"])
    inv_a0_qou = mpf(cal["inv_alpha_EM_0_form_c_85dps"])  # Form C (owner tap 2026-12-27)
    mt = _get(hvy, MT_POLE_PATH)
    mb = _get(hvy, MB_MSBAR_PATH)
    # Owner tap 2027-01-01 23:46:20Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM9VPDU7MM6vvZKL11DJRwr1, "Yes, use the
    # tree value"): the tree reading of the Plancherel premise, as on the Higgs row.
    mH = _get(hig, "arm_a_uq_su2_plancherel_higgs_predictions/m_H_plancherel_bare_GeV_85dps")
    als = _get(als_w, ALPHA_S_PATH)
    # External inputs (not QOU)
    da5, da5_err = mpf(DA5_HAD_EXTERNAL), mpf(DA5_HAD_EXTERNAL_UNC)
    inv_a0_codata = mpf(INV_ALPHA0_CODATA)
    scale = inv_a0_codata / inv_a0_qou
    ah = ahat_dgg(mt, mH, als, da5, scale)

    # 0. transcription check at DGG's own reference point (no QOU input); target DGG eq. (44) s0
    r0 = run(mpf("80.35712"), mpf("91.1876"), mpf("125.15"), mpf("173.34"), mpf("4.8"), mpf("0.1184"),
             1 / mpf("128.13385"))
    s0_dgg = mpf("0.2314483")
    transcr = abs(r0["s_nd"] - s0_dgg)

    # 1. headline
    R = run(MW, MZ, mH, mt, mb, als, ah)
    base = R["s_d"]

    # 1b. both twist readings (owner tap 2027-01-01 23:46:13Z "Name it free, show both";
    # PREREGISTRATION_sin2_kappa_hat_twist_readings.md). The f = 0 pair keeps the QOU M_Z and puts
    # M_W = M_Z / ratio; every other input is the headline's.
    q0 = q_at(WORK_DPS)
    h0 = q0 - 1 / q0
    r1, r0f = twist_ratio(1, q0), twist_ratio(0, q0)
    ratio_check = r1 - MZ / MW
    cassini = two_p(3, h0) * two_p(1, h0) - two_p(2, h0) ** 2 - h0 ** 2
    R0 = run(MZ / r0f, MZ, mH, mt, mb, als, ah)

    # 2. sensitivities (alternatives shown, never selected)
    def shift(**kw):
        p = dict(mW=MW, mZ=MZ, mH=mH, mt=mt, mb=mb, als=als, ahat=ah, mu=None, ho=True)
        p.update(kw)
        return run(**p)["s_d"] - base

    sens = {
        "delta_alpha_had_plus_1sigma_external": shift(ahat=ahat_dgg(mt, mH, als, da5 + da5_err, scale)),
        "alpha_s_qou_band_low_0p11730": shift(als=mpf("0.11730")),
        "alpha_s_qou_band_high_0p11859": shift(als=mpf("0.11859")),
        "m_t_plus_1_GeV": shift(mt=mt + 1),
        "m_b_4p8_pole": shift(mb=mpf("4.8")),
        "mu_91p1876": shift(mu=mpf("91.1876")),
        "higher_orders_dropped_pure_one_loop": shift(ho=False),
    }

    # 3. preregistered theory budget
    one_m_s2os = 1 - R["s2os"]
    th_a = mpf("0.00075") * abs(R["Y"]) * one_m_s2os
    th_b = mpf("0.1") * abs(R["Yho"]) * one_m_s2os
    th_c = als / pi * abs(R["dec"])
    th_d = transcr
    th = sqrt(th_a**2 + th_b**2 + th_c**2 + th_d**2)
    par = abs(sens["delta_alpha_had_plus_1sigma_external"])

    # 4. comparison (targets read only here)
    cmp_in = two["comparison_boundary_inputs"]
    pdg, pdg_e = mpf(cmp_in["pdg2024_sin2_msbar_mz"]), mpf(cmp_in["pdg2024_sin2_msbar_mz_unc"])
    pull = (base - pdg) / pdg_e
    pull_tot = (base - pdg) / sqrt(pdg_e**2 + th**2 + par**2)
    rel = (base - pdg) / pdg

    f = lambda x: fmt(x, OUT_DPS)
    wb.set_description(
        "MS-bar sin^2 theta_W(M_Z) (top decoupled, PDG convention) from QOU's on-shell M_W/M_Z through the "
        "full-SM rho-hat of Degrassi-Gambino-Giardino 2015 (eq. A4 one loop + eq. 41 higher-order fit), with QOU "
        "M_t, m_H, alpha_s, m_b, alpha(0). Conditional on conj:wz-carrier-fibre-surface-mass and "
        "ident:electroweak-higgs-torus-link-triplet; s-hat^2 is a corollary of s^2_OS. External input: "
        "Delta alpha_had^(5)(M_Z^2) = 0.02783 +- 0.00006 (PDG 2024). Owner card 2026-12-18 15:49:59Z.")
    wb.add_assertion("transcription_check_dgg_eq44", computed=f(r0["s_nd"]), expected=f(s0_dgg),
                     tolerance="0.0000051", source="DGG 2015 eq. (44), fit accuracy 5.1e-6")
    wb.add_assertion("s2os_witness_equals_masses", computed=f(R["s2os"] - s2os_w), expected="0",
                     tolerance="1e-45", source=W_TWO_STAGE)
    wb.add_assertion("twist_f1_ratio_equals_witness_MZ_over_MW", computed=f(ratio_check), expected="0",
                     tolerance="1e-45", source=W_TWO_STAGE + "; PREREGISTRATION_sin2_kappa_hat_twist_readings.md")
    wb.add_assertion("plancherel_cassini_h2", computed=f(cassini), expected="0", tolerance="1e-45",
                     source="QOU.StandardModel.WZFibreSurfaceChoiceIndependence.plancherelTwoP_cassini")
    wb.add_data("twist_readings", {
        "status": "the twist bit is free, proved independent "
                  "(QOU.StandardModel.WZFibreSurfaceChoiceIndependence.wz_choice_independent); both readings "
                  "shown, f = 1 is the value shown (owner tap 2027-01-01 23:46:13Z, 'Name it free, show both')",
        "preregistration": "computations/standard_model/PREREGISTRATION_sin2_kappa_hat_twist_readings.md",
        "f1_shown": {"MZ_over_MW": f(r1), "s2_OS": f(1 - 1 / r1 ** 2), "s2hat_Z_MSbar_decoupled": f(base),
                     "trace_factor": "2P_k (StepFromHeckeTrace)"},
        "f0_leptons_bit": {"MZ_over_MW": f(r0f), "s2_OS": f(R0["s2os"]), "MW_GeV_at_QOU_MZ": f(MZ / r0f),
                           "s2hat_Z_MSbar_decoupled": f(R0["s_d"]), "kappa_hat_Z": f(R0["k_d"]),
                           "trace_factor": "2P_(k-1) (the leptons' bit)",
                           "convention": "QOU M_Z fixed, M_W = M_Z / ratio; other inputs as the headline"},
    })
    wb.add_data("conditional_on", {
        "conjectures": ["conj:wz-carrier-fibre-surface-mass", "ident:electroweak-higgs-torus-link-triplet"],
        "premises": ["CarrierMassOnFibreSurface", "StepFromHeckeTrace", "MassLinear"],
        "lean": "QOU/StandardModel/CarrierFibreSurfaceMassRatio.lean (WZCarrierFibreSurfaceMass)",
        "corollary_of": "s^2_OS = 1 - M_W^2/M_Z^2; s-hat^2 carries no information beyond s^2_OS",
    })
    wb.add_data("inputs", {
        "MW_GeV": {"value": f(MW), "status": "QOU", "source": W_TWO_STAGE},
        "MZ_GeV": {"value": f(MZ), "status": "QOU", "source": W_TWO_STAGE},
        "s2_OS": {"value": f(s2os_w), "status": "QOU (conditional on the M_Z/M_W ratio)", "source": W_TWO_STAGE},
        "inv_alpha_0": {"value": f(inv_a0_qou), "status": "QOU Form B", "source": W_TWO_STAGE},
        "mt_pole_GeV": {"value": f(mt), "status": "QOU top row arm y_t(M_R) = g_U, N_H = 2 (row is Selected)",
                        "source": W_HEAVY},
        "mH_pole_GeV": {"value": f(mH), "status": "QOU tree (on-shell) reading of the Plancherel premise 6m = [3]_q v, as on the Higgs row (owner tap 2027-01-01 23:46:20Z, 'Yes, use the tree value')",
                        "source": W_HIGGS},
        "alpha_s_MZ": {"value": f(als), "status": "QOU 2L-4L bracket midpoint; its row is Selected (measured "
                       "charm and bottom masses enter as thresholds)", "source": W_ALPHA_S},
        "mb_msbar_GeV": {"value": f(mb), "status": "QOU m_b(m_b), P2 rung (b-tau at M_U = Lambda_EWB)", "source": W_HEAVY},
        "delta_alpha_had5_MZ": {"value": f(da5), "unc": f(da5_err),
                                "status": "EXTERNAL (PDG 2024), not a QOU value; enters only the alpha-hat prefactor of Y1"},
        "inv_alpha_0_codata": {"value": f(inv_a0_codata),
                               "status": "EXTERNAL, used only to rescale the DGG eq. (43) alpha-hat fit to QOU alpha(0)"},
        "inv_alpha_hat_ND_MZ": {"value": f(1 / ah), "status": "derived (DGG eq. 43 fit at the inputs above)"},
    })
    wb.add_data("result", {
        "s2hat_Z_MSbar_decoupled": f(base),
        "s2hat_ND": f(R["s_nd"]),
        "kappa_hat_Z": f(R["k_d"]),
        "kappa_hat_ND": f(R["k_nd"]),
        "Y_total": f(R["Y"]),
        "Y1": f(R["Y1"]), "Y1_bosonic": f(R["Y1b"]), "Y1_fermionic": f(R["Y1f"]),
        "Y_higher_order": f(R["Yho"]),
        "top_decoupling_shift": f(R["dec"]),
    })
    wb.add_data("theory_error_budget_preregistered", {
        "a_fit_accuracy": f(th_a), "b_missing_orders_10pct_Yho": f(th_b),
        "c_alpha_alpha_s_in_decoupling": f(th_c), "d_transcription": f(th_d), "total": f(th),
        "parametric_external_delta_alpha_had_1sigma": f(par),
    })
    wb.add_data("port_notes", {
        "source": "kappa_dgg.py / kappa_route.py (preregistered 2026-12-18, mpmath 30 dps)",
        "change": "B0 in closed form (Denner 1993 eq. 4.23 without Delta) replacing quadrature; the quadrature "
                  "missed the above-threshold zeros of B0(M_Z^2; m_b, m_b) (error 4e-4 there, about -7e-8 in s-hat^2_Z)",
        "work_dps": WORK_DPS,
    })
    wb.add_data("transcription_check", {"s2hat_ND_at_dgg_reference": f(r0["s_nd"]), "dgg_eq44_s0": f(s0_dgg),
                                        "abs_diff": f(transcr)})
    wb.add_data("sensitivities_shift_of_s2hat_Z", {k: f(v) for k, v in sens.items()})
    wb.add_data("comparison_boundary", {
        "pdg_s2hat_Z": f(pdg), "pdg_s2hat_Z_unc": f(pdg_e), "source": f"{W_TWO_STAGE} comparison_boundary_inputs",
        "diff": f(base - pdg), "rel": f(rel), "pull_sigma_pdg_only": f(pull),
        "pull_sigma_pdg_theory_parametric": f(pull_tot),
    })
    out = wb.save({"q0Anchor": "proton", "work_dps": WORK_DPS, "out_dps": OUT_DPS})
    print(f"s2hat_Z = {mp.nstr(base, 10)}  +- th {mp.nstr(th, 3)}  pull {mp.nstr(pull, 3)}  "
          f"transcription {mp.nstr(transcr, 3)}  -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
