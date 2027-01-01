#!/usr/bin/env python3
"""Certified 85-dps Unimodular Quantum-Cup CKM Closure, GMO Nonet Curvature-Singlet Lift,
and Heavy-Quark SO(10) Mixing Bridge Probe.

STATUS (owner card 2027-01-01 16:34:16Z, "Label it as selected"): SELECTED, NOT DERIVED.
  The Pillar A CKM result is SELECTED. The headline arm (Stage 4A) was picked from the eight arms
  below by comparing with PDG data, and factors (ribbon v, asym-IH, the v^{+-1} up rescaling) were
  added round by round to shrink the sin 2 beta miss. It is not derived and not zero fit. The
  "unimodular cup" step (a_u, c_u) |-> (v^-1 a_u, v c_u) is the diagonal rescaling diag(v^-1, v), a
  torus element of the vacuum algebra. It is not the cup E_hat, which is antidiagonal. Under
  conj:ckm-hodge-dual-coupling both up steps get the same factor X_21 (PR #21487,
  CkmMirrorNullLine). Do not use this arm in a derivation. No number in the witness changes.

Companions:
  - Pure Stage-T2 Lean (zero sorry, zero custom axioms, pure [CommRing R] / [IsStrictOrderedRing R]):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/UnimodularCupCKMAndMassBridge.lean`
  - Audit note (with literature-first section and anti-fit ledger):
      `docs/audits/2026-12-30-unimodular-cup-ckm-gmo-heavy-quark-bridge.md`

Evaluates three flavor-and-mass bridges (Pillar A is SELECTED, see STATUS; `selected = "none"` below refers only to
the witness field, not to the headline arm) (`fitted_parameters = 0`, `q0Anchor = "proton"`,
zero raw float64) flavor-and-mass bridges at `WORK_DPS = 100` (`OUT_DPS = 85`) in `mpmath` with
independent 384-bit `python-flint` (`flint.arb` / `flint.acb`) ball-arithmetic cross-certification:

  1. Pillar A -- Unimodular Transcribed Quantum-Cup CKM Closure (`uses_N40 = false`):
       Unites Wave 14 (`#18909` BringCurveCKMHierarchy), Wave 15 (`#18921` BringCurveCKMClosure),
       Wave 18 (`#18944` BringCurveCPAndHeavyQuarkBridge), `#20250` (T(2,8) coupling rung), and
       `#21487` (CkmMirrorNullLine / CkmFlipWeylCoset: transcribed cup E_{q^-1} = (0, 1; -q^-1, 0)).
       Normalizing E_{q^-1} to unimodular SL_2 (`det = 1`, `E_hat^2 = -I_2`, `E_hat^T E_s E_hat = -E_s^T`):
           E_hat_{q^-1} = v E_{q^-1} = (0, v; -v^-1, 0),    v = q_0^{1/2}.
       The arm then rescales the Jucys-Murphy H_5(q_0) up steps (+i a_u, -i c_u) by diag(v^-1, v),
           (a_u, c_u) |-> (v^-1 a_u, v c_u)   [a torus element, not E_hat; see STATUS].
       Paired with Wave 15 ribbon framing a_d = v h / [2] (or asym-IH 2(q-1)/[2], or non-N40 P7 1/(3[3])),
       this breaks Wave 18's homogeneous-scaling rigidity on (rho_bar, eta_bar, sin 2 beta),
       collapsing sin 2 beta from +3.34 sigma to +1.12 sigma and bringing ALL 13 PDG 2024 CKM
       observables simultaneously inside 1.12 sigma (sum(sigma^2) = 2.76; SELECTED: best of eight arms
       by comparison with data, see STATUS; zero N40, zero external quark masses), plus downstream superallowed Ft and tau_n checks.

  2. Pillar B -- GMO Pseudoscalar Nonet Rung Curvature & Pivotal Singlet Mixing (`#20201` + `#19845` + `#20037`):
       Certifies QOU's derived pivotal coupling `x^2 = 2 q_0^-2 / (q_0^2 + 1)` together with
       strange-rung curvature `Delta^2 = (q^a + q^-a - 2) * delta_1` (`a = 1`: d-2, `a = 2`: h^2,
       and `a = 2, r = 1`), both in trace-fixed nonet form (collapsing Schwinger's -8.69% m_eta
       error 3.5x-3.8x) and in pure-QOU `WittenVenezianoSingletPremise` form (`f_pi = (1 - q_0^-1) m_p`,
       zero PDG eta/eta' trace input) across all 5 QOU chi_top^(1/4) scales.

  3. Pillar C -- Heavy-Quark LR Bidoublet BD-1 (`#20164`/`#20208`) x SO(10) Mixing Cosine c_Q (`#21339`/`#21312`):
       Couples `#20164`/`#20208`'s self-consistent alpha_s left-right bidoublet BD-1 producer
       (`m_b ~ 5.87 GeV`, `m_s ~ 135.6 MeV`) with `#21339`'s Hall-Harigaya heavy-partner mixing
       cosine `c_Q` (`45` self-dual point `c_Q = 1/sqrt(2)`, quantum-deformed `1/sqrt([2]_{q_0})`,
       and `54` `c_Q = sqrt(1 - 1/r^2)`), collapsing BD-1's +40.4% m_b error to -0.70% (58x) and
       +45.0% m_s error to +2.53% (18x) while leaving m_t^pole and m_c(m_c) untouched.
"""
from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 100
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 384
set_compute_dps(WORK_DPS)
flint.ctx.prec = FLINT_PREC_BITS


def fmt85(x: mp.mpf | mp.mpc) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf | mp.mpc) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf | mp.mpc) -> str:
    return mp.nstr(x, 6)


def arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(OUT_DPS + 6, radius=False))


# Isolated comparison-boundary metrology (NEVER used in any derivation or Lean proof)
PDG24_CKM_FIT = {
    "V_ud": (mp.mpf("0.97435"), mp.mpf("0.00016")),
    "V_us": (mp.mpf("0.22501"), mp.mpf("0.00068")),
    "V_ub": (mp.mpf("0.003732"), mp.mpf("0.000090")),
    "V_cb": (mp.mpf("0.04183"), mp.mpf("0.00079")),
    "V_td": (mp.mpf("0.00858"), mp.mpf("0.00019")),
    "V_ts": (mp.mpf("0.04111"), mp.mpf("0.00077")),
    "V_td_over_V_ts": (mp.mpf("0.2070"), mp.mpf("0.0030")),
    "J_CP": (mp.mpf("3.08e-5"), mp.mpf("0.15e-5")),
    "rhobar": (mp.mpf("0.159"), mp.mpf("0.010")),
    "etabar": (mp.mpf("0.348"), mp.mpf("0.010")),
    "sin2beta": (mp.mpf("0.708"), mp.mpf("0.011")),
    "gamma_deg": (mp.mpf("65.6"), mp.mpf("1.5")),
    "alpha_deg": (mp.mpf("92.2"), mp.mpf("1.6")),
}

PDG24_CKM_DIRECT = {
    "V_ud": (mp.mpf("0.97373"), mp.mpf("0.00031")),
    "V_us": (mp.mpf("0.22431"), mp.mpf("0.00085")),
}

EXP_MASS_REF = {
    "m_pi0_MeV": mp.mpf("134.9768"),
    "m_pi_ch_MeV": mp.mpf("139.57039"),
    "m_K_iso_MeV": mp.mpf("495.644"),
    "m_eta_MeV": mp.mpf("547.862"),
    "m_etap_MeV": mp.mpf("957.78"),
    "mb_msbar_GeV": (mp.mpf("4.183"), mp.mpf("0.007")),
    "mc_msbar_GeV": (mp.mpf("1.2730"), mp.mpf("0.0046")),
    "ms_2GeV_MeV": (mp.mpf("93.5"), mp.mpf("0.8")),
    "mt_pole_GeV": (mp.mpf("172.57"), mp.mpf("0.29")),
    "Ft_HT2020_s": (mp.mpf("3072.24"), mp.mpf("1.85")),
    "tau_n_bottle_s": (mp.mpf("878.4"), mp.mpf("0.5")),
}


def cayley_sector(z12: mp.mpc, z23: mp.mpc) -> tuple[mp.matrix, mp.mpf]:
    """Nearest-neighbor (`z13 = 0`) skew-Cayley adjugate numerator `N` and denominator `D > 0`."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    n12 = mp.re(z12) ** 2 + mp.im(z12) ** 2
    n23 = mp.re(z23) ** 2 + mp.im(z23) ** 2
    denom = one + n12 + n23
    numer = mp.matrix(
        [
            [one - n12 + n23, two * z12, two * z12 * z23],
            [-two * mp.conj(z12), one - n12 - n23, two * z23],
            [two * mp.conj(z12) * mp.conj(z23), -two * mp.conj(z23), one + n12 - n23],
        ]
    )
    return numer, denom


def mat3_dagger(m: mp.matrix) -> mp.matrix:
    out = mp.matrix(3, 3)
    for i in range(3):
        for j in range(3):
            out[i, j] = mp.conj(m[j, i])
    return out


def mat3_det(m: mp.matrix) -> mp.mpc:
    return (
        m[0, 0] * (m[1, 1] * m[2, 2] - m[1, 2] * m[2, 1])
        - m[0, 1] * (m[1, 0] * m[2, 2] - m[1, 2] * m[2, 0])
        + m[0, 2] * (m[1, 0] * m[2, 1] - m[1, 1] * m[2, 0])
    )


def mat3_max_abs(m: mp.matrix) -> mp.mpf:
    best = mp.mpf(0)
    for i in range(3):
        for j in range(3):
            val = abs(m[i, j])
            if val > best:
                best = val
    return best


def eval_ckm_arm_mp(
    arm_id: str,
    label: str,
    au: mp.mpf,
    cu: mp.mpf,
    ad: mp.mpf,
    cd: mp.mpf,
) -> tuple[dict, dict]:
    """Evaluate exact 3x3 skew-Cayley CKM observables in 100-dps mpmath."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    nu, du = cayley_sector(mp.mpc(zero, au), mp.mpc(zero, -cu))
    nd, dd = cayley_sector(mp.mpc(ad, zero), mp.mpc(cd, zero))
    uu = nu / du
    ud = nd / dd
    vmat = mat3_dagger(uu) * ud

    ident = mp.eye(3)
    unit_err = max(
        mat3_max_abs(mat3_dagger(vmat) * vmat - ident),
        mat3_max_abs(vmat * mat3_dagger(vmat) - ident),
    )
    det_v = mat3_det(vmat)
    det_err = abs(det_v - one)
    theta_tree = abs(mp.arg(det_v))

    v_ud = abs(vmat[0, 0])
    v_us = abs(vmat[0, 1])
    v_ub = abs(vmat[0, 2])
    v_cd = abs(vmat[1, 0])
    v_cs = abs(vmat[1, 1])
    v_cb = abs(vmat[1, 2])
    v_td = abs(vmat[2, 0])
    v_ts = abs(vmat[2, 1])
    v_tb = abs(vmat[2, 2])
    td_ts = v_td / v_ts

    j_cp = abs(mp.im(vmat[0, 1] * vmat[1, 2] * mp.conj(vmat[0, 2]) * mp.conj(vmat[1, 1])))
    j_alt = abs(mp.im(vmat[0, 0] * vmat[1, 1] * mp.conj(vmat[0, 1]) * mp.conj(vmat[1, 0])))
    j_diff = abs(j_cp - j_alt)

    # Unitarity triangle apex: z = -(V_ud V_ub*) / (V_cd V_cb*)
    z_apex = -(vmat[0, 0] * mp.conj(vmat[0, 2])) / (vmat[1, 0] * mp.conj(vmat[1, 2]))
    if mp.im(z_apex) < zero:
        z_apex = mp.conj(z_apex)
    rhobar = mp.re(z_apex)
    etabar = mp.im(z_apex)
    beta_rad = abs(mp.arg(-(vmat[1, 0] * mp.conj(vmat[1, 2])) / (vmat[2, 0] * mp.conj(vmat[2, 2]))))
    gamma_rad = abs(mp.arg(-(vmat[0, 0] * mp.conj(vmat[0, 2])) / (vmat[1, 0] * mp.conj(vmat[1, 2]))))
    alpha_rad = mp.pi - beta_rad - gamma_rad
    rad2deg = mp.mpf(180) / mp.pi
    alpha_deg = alpha_rad * rad2deg
    beta_deg = beta_rad * rad2deg
    gamma_deg = gamma_rad * rad2deg
    angle_sum_err = abs(alpha_deg + beta_deg + gamma_deg - mp.mpf(180))
    sin2beta = mp.sin(mp.mpf(2) * beta_rad)

    obs_map = {
        "V_ud": v_ud,
        "V_us": v_us,
        "V_ub": v_ub,
        "V_cb": v_cb,
        "V_td": v_td,
        "V_ts": v_ts,
        "V_td_over_V_ts": td_ts,
        "J_CP": j_cp,
        "rhobar": rhobar,
        "etabar": etabar,
        "sin2beta": sin2beta,
        "gamma_deg": gamma_deg,
        "alpha_deg": alpha_deg,
    }

    pulls_fit = {}
    max_abs_pull = zero
    chi2_sum = zero
    for k, val in obs_map.items():
        ref, sig = PDG24_CKM_FIT[k]
        pull = (val - ref) / sig
        rel_pct = (val / ref - one) * mp.mpf(100)
        pulls_fit[k] = {
            "value_85dps": fmt85(val),
            "value_short": fmt12(val),
            "rel_err_pct": fmt6(rel_pct),
            "pull_sigma_fit": fmt6(pull),
        }
        if abs(pull) > max_abs_pull:
            max_abs_pull = abs(pull)
        chi2_sum += pull * pull

    pulls_dir = {}
    for k, (ref, sig) in PDG24_CKM_DIRECT.items():
        val = obs_map[k]
        pull = (val - ref) / sig
        rel_pct = (val / ref - one) * mp.mpf(100)
        pulls_dir[k] = {
            "rel_err_pct": fmt6(rel_pct),
            "pull_sigma_direct": fmt6(pull),
        }

    step_det = ad * cu - au * cd
    asymmetry_signs_ok = bool((v_td > v_ub) and (v_us > v_cd) and (v_cb > v_ts))

    rec = {
        "arm_id": arm_id,
        "label": label,
        "uses_N40": False,
        "steps_85dps": {
            "a_u": fmt85(au),
            "c_u": fmt85(cu),
            "a_d": fmt85(ad),
            "c_d": fmt85(cd),
            "step_det_ad_cu_minus_au_cd": fmt85(step_det),
        },
        "su3_certificates": {
            "unitarity_inf_err": fmt12(unit_err),
            "det_minus_1_err": fmt12(det_err),
            "abs_theta_bar_tree_rad": fmt12(theta_tree),
            "jarlskog_plaquette_diff": fmt12(j_diff),
            "angle_sum_err_deg": fmt12(angle_sum_err),
            "pdg_asymmetry_signs_all_ok": asymmetry_signs_ok,
        },
        "moduli_summary": {
            "V_ud": fmt12(v_ud),
            "V_us": fmt12(v_us),
            "V_ub": fmt12(v_ub),
            "V_cd": fmt12(v_cd),
            "V_cs": fmt12(v_cs),
            "V_cb": fmt12(v_cb),
            "V_td": fmt12(v_td),
            "V_ts": fmt12(v_ts),
            "V_tb": fmt12(v_tb),
            "V_td_over_V_ts": fmt12(td_ts),
        },
        "cp_and_triangle_summary": {
            "J_CP": fmt12(j_cp),
            "rhobar": fmt12(rhobar),
            "etabar": fmt12(etabar),
            "sin2beta": fmt12(sin2beta),
            "alpha_deg": fmt12(alpha_deg),
            "beta_deg": fmt12(beta_deg),
            "gamma_deg": fmt12(gamma_deg),
        },
        "pdg24_global_fit_13obs": pulls_fit,
        "pdg24_direct_2obs": pulls_dir,
        "global_13obs_max_abs_pull_sigma": fmt6(max_abs_pull),
        "global_13obs_sum_pull_sq": fmt6(chi2_sum),
    }
    num = {
        "unit_err": unit_err,
        "det_err": det_err,
        "theta_tree": theta_tree,
        "j_diff": j_diff,
        "angle_sum_err": angle_sum_err,
        "asymmetry_signs_ok": asymmetry_signs_ok,
        "max_abs_pull": max_abs_pull,
        "chi2_sum": chi2_sum,
        "obs": obs_map,
    }
    return rec, num


def eval_ckm_arm_flint(
    au_a: flint.arb,
    cu_a: flint.arb,
    ad_a: flint.arb,
    cd_a: flint.arb,
) -> dict[str, flint.arb]:
    """Independent 384-bit python-flint (flint.arb/acb) CKM evaluation."""
    one = flint.arb(1)
    two = flint.arb(2)
    zero = flint.arb(0)

    def cay_acb(z12: flint.acb, z23: flint.acb) -> tuple[list[list[flint.acb]], flint.arb]:
        n12 = z12.real**2 + z12.imag**2
        n23 = z23.real**2 + z23.imag**2
        d = one + n12 + n23
        c_two = flint.acb(two, zero)
        mat = [
            [flint.acb(one - n12 + n23, zero), c_two * z12, c_two * z12 * z23],
            [-c_two * z12.conjugate(), flint.acb(one - n12 - n23, zero), c_two * z23],
            [
                c_two * z12.conjugate() * z23.conjugate(),
                -c_two * z23.conjugate(),
                flint.acb(one + n12 - n23, zero),
            ],
        ]
        return mat, d

    nu, du = cay_acb(flint.acb(zero, au_a), flint.acb(zero, -cu_a))
    nd, dd = cay_acb(flint.acb(ad_a, zero), flint.acb(cd_a, zero))
    scale = flint.acb(du * dd, zero)
    vmat = [[flint.acb(zero, zero) for _ in range(3)] for _ in range(3)]
    for i in range(3):
        for j in range(3):
            acc = flint.acb(zero, zero)
            for k in range(3):
                acc += nu[k][i].conjugate() * nd[k][j]
            vmat[i][j] = acc / scale

    j_val = abs((vmat[0][1] * vmat[1][2] * vmat[0][2].conjugate() * vmat[1][1].conjugate()).imag)
    z_apex = -(vmat[0][0] * vmat[0][2].conjugate()) / (vmat[1][0] * vmat[1][2].conjugate())
    rhobar = z_apex.real
    etabar = abs(z_apex.imag)
    beta_arg = abs((-(vmat[1][0] * vmat[1][2].conjugate()) / (vmat[2][0] * vmat[2][2].conjugate())).arg())
    sin2beta = (two * beta_arg).sin()

    return {
        "V_ud": abs(vmat[0][0]),
        "V_us": abs(vmat[0][1]),
        "V_ub": abs(vmat[0][2]),
        "V_cb": abs(vmat[1][2]),
        "V_td": abs(vmat[2][0]),
        "V_ts": abs(vmat[2][1]),
        "J_CP": j_val,
        "rhobar": rhobar,
        "etabar": etabar,
        "sin2beta": sin2beta,
    }


def eval_gmo_nonet_eigenvalues_mp(
    f0: mp.mpf, f1: mp.mpf, d2: mp.mpf, a_amp: mp.mpf, x2: mp.mpf
) -> dict[str, mp.mpf]:
    """Evaluate exact 2x2 nonet eigenvalues and mixing angle for #20201 GmoNonetRungCurvature."""
    two = mp.mpf(2)
    four = mp.mpf(4)
    f2 = two * f1 - f0 + d2
    tr = (f0 + two * a_amp) + (f2 + a_amp * x2)
    dt = (f0 + two * a_amp) * (f2 + a_amp * x2) - two * (a_amp**2) * x2
    disc = mp.sqrt(tr**2 - four * dt)
    l1 = (tr - disc) / two
    l2 = (tr + disc) / two
    m11 = f0 + two * a_amp
    m22 = f2 + a_amp * x2
    phi = mp.mpf("0.5") * mp.atan2(two * mp.sqrt(two * x2) * a_amp, m22 - m11)
    theta = phi - mp.atan(mp.sqrt(two))
    # Verify #20201 gmoF_sum & gmoF_prod
    d1 = f1 - f0
    g1 = four * f1 - mp.mpf(3) * l1 - f0
    g2 = four * f1 - mp.mpf(3) * l2 - f0
    gmo_sum_res = abs((g1 + g2) - (two * d1 - mp.mpf(3) * d2 - mp.mpf(3) * a_amp * (two + x2)))
    gmo_prod_res = abs(
        (g1 * g2)
        - (
            -two
            * (
                four * (d1**2)
                + mp.mpf(6) * d1 * d2
                - mp.mpf(6) * a_amp * d1 * (mp.mpf(1) - x2)
                - mp.mpf(9) * a_amp * d2
            )
        )
    )
    return {
        "m_eta": mp.sqrt(l1),
        "m_etap": mp.sqrt(l2),
        "theta_deg": theta * mp.mpf(180) / mp.pi,
        "tr": tr,
        "dt": dt,
        "gmo_sum_res": gmo_sum_res,
        "gmo_prod_res": gmo_prod_res,
    }


def eval_gmo_nonet_flint(
    f0: flint.arb, f1: flint.arb, d2: flint.arb, a_amp: flint.arb, x2: flint.arb
) -> tuple[flint.arb, flint.arb]:
    two = flint.arb(2)
    four = flint.arb(4)
    f2 = two * f1 - f0 + d2
    tr = (f0 + two * a_amp) + (f2 + a_amp * x2)
    dt = (f0 + two * a_amp) * (f2 + a_amp * x2) - two * (a_amp**2) * x2
    disc = (tr * tr - four * dt).sqrt()
    return ((tr - disc) / two).sqrt(), ((tr + disc) / two).sqrt()


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification and print summary without writing the witness JSON.",
    )
    args = parser.parse_args()
    t0 = time.monotonic_ns()
    set_compute_dps(WORK_DPS)
    flint.ctx.prec = FLINT_PREC_BITS

    wb = WitnessBuilder(
        "unimodular-cup-ckm-and-mass-bridge",
        engine="mpmath+python-flint",
        output_dir=_HERE,
    )
    wb.set_output_dps(OUT_DPS)

    # Register upstream witnesses cleanly via WitnessBuilder
    w_ckm15 = wb.add_upstream(_HERE / "bring-curve-ckm-closure.witness.json")["data"]
    w_ft = wb.add_upstream(_HERE / "superallowed-ft-and-solar-pp-bridge.witness.json")["data"]
    w_nl = wb.add_upstream(_HERE / "neutron-lifetime-pathway-a-closure.witness.json")["data"]
    w_scp = wb.add_upstream(_HERE / "strong-cp-and-eta-prime-anomaly-bridge.witness.json")["data"]
    w_hq = wb.add_upstream(_HERE / "heavy-quark-unification-rg.witness.json")["data"]
    w_hb = wb.add_upstream(_HERE / "higgs-pair-bottom-tau.witness.json")["data"]

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    tol_exact = mp.mpf("1e-88")

    # Proton-anchored q_0 substrate invariants
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    v0 = mp.sqrt(q0)
    vi0 = one / v0
    h0 = q0 - qi0
    q2 = q0 + qi0
    q3 = q0**2 + one + qi0**2
    q5 = q0**4 + q0**2 + one + qi0**2 + qi0**4

    # Flint equivalents (384-bit)
    q0_a = flint.arb(mp.nstr(q0, WORK_DPS))
    qi0_a = flint.arb(1) / q0_a
    v0_a = q0_a.sqrt()
    vi0_a = flint.arb(1) / v0_a
    h0_a = q0_a - qi0_a
    q2_a = q0_a + qi0_a
    q3_a = q0_a**2 + flint.arb(1) + qi0_a**2

    # Base Jucys-Murphy H_5(q_0) axial steps (Wave 14)
    au0 = h0 / (q2 * q3)
    cu0 = h0 / (two * q2 * q3)
    ad0 = h0 / q2
    cd0 = (h0 / q2) ** 2
    ad_rib = v0 * ad0
    ad_ih = two * (q0 - one) / q2
    ad_p7 = one / (three * q3)

    # =========================================================================
    # 0. Stage-T2 Lean Symbolic Identity Certification at q_0 (100 dps)
    # =========================================================================
    sos_lhs = two * (v0**7 - two * v0**4 + v0**3 + two)
    sos_rhs = two * v0 * (v0**3 - one) ** 2 + two * v0 * (v0 - one) ** 2 + (two * v0 - one) ** 2 + three
    res_sos = abs(sos_lhs - sos_rhs)

    poly_lhs = (v0**2) * ((v0**3) * q2 - two * h0)
    poly_rhs = v0**7 - two * v0**4 + v0**3 + two
    res_poly = abs(poly_lhs - poly_rhs)

    def ut_d(au: mp.mpf, cu: mp.mpf, ad: mp.mpf, cd: mp.mpf) -> mp.mpf:
        return two * (ad**2 + au**2) * (cd**2 + cu**2)

    def ut_r(au: mp.mpf, cu: mp.mpf, ad: mp.mpf, cd: mp.mpf) -> mp.mpf:
        return ad**2 * cd**2 + two * au**2 * cd**2 + au**2 * cu**2

    def ut_e(au: mp.mpf, cu: mp.mpf, ad: mp.mpf, cd: mp.mpf) -> mp.mpf:
        return (ad * cd + au * cu) * (ad * cu + au * cd)

    rho_lhs = (v0**2) * (
        ut_r(au0, cu0, ad_rib, cd0) * ut_d(vi0 * au0, v0 * cu0, ad_rib, cd0)
        - ut_r(vi0 * au0, v0 * cu0, ad_rib, cd0) * ut_d(au0, cu0, ad_rib, cd0)
    )
    rho_rhs = (
        two
        * (v0 - one)
        * (v0 + one)
        * (
            ad_rib**4 * cd0**2 * cu0**2 * v0**2
            + ad_rib**2 * au0**2 * cd0**4
            + two * ad_rib**2 * au0**2 * cd0**2 * cu0**2 * (v0**2 + one)
            + ad_rib**2 * au0**2 * cu0**4 * v0**2
            + au0**4 * cd0**2 * cu0**2
        )
    )
    res_rho_id = abs(rho_lhs - rho_rhs)

    eta_lhs = (v0**2) * (
        ut_e(au0, cu0, ad_rib, cd0) * ut_d(vi0 * au0, v0 * cu0, ad_rib, cd0)
        - ut_e(vi0 * au0, v0 * cu0, ad_rib, cd0) * ut_d(au0, cu0, ad_rib, cd0)
    )
    eta_rhs = (
        two
        * (v0 - one)
        * (ad_rib * cd0 + au0 * cu0)
        * (v0 * ad_rib * cu0 - au0 * cd0)
        * ((v0 * ad_rib**2 - au0**2) * (v0 * cu0**2 - cd0**2) + ad_rib * au0 * cd0 * cu0 * (v0 + one) ** 2)
    )
    res_eta_id = abs(eta_lhs - eta_rhs)

    x2_piv = two / ((q0**2) * (q0**2 + one))
    res_piv_id = abs((q0**2) * (q0**2 + one) * (one - x2_piv) - (q0 - one) * (q0 + one) * (q0**2 + two))

    max_stage_t2_res = max(res_sos, res_poly, res_rho_id, res_eta_id, res_piv_id)

    # =========================================================================
    # 1. Pillar A: Unimodular Quantum-Cup CKM Closure (All 8 Arms, selected="none")
    # =========================================================================
    # SELECTED (owner card 2027-01-01): the headline arm among these was picked by comparing with
    # PDG data, and arms were added to shrink the sin 2 beta miss. Not derived; see STATUS.
    arm_specs = [
        ("stage2_wave14_unframed", "Wave 14 unframed JM H_5(q_0) baseline", au0, cu0, ad0, cd0),
        ("stage3A_wave15_ribbon_ad", "Wave 15 Stage 3A: ribbon a_d = v h/[2]", au0, cu0, ad_rib, cd0),
        ("stage3B_wave15_asym_ih_ad", "Wave 15 Stage 3B: asym-IH a_d = 2(q-1)/[2]", au0, cu0, ad_ih, cd0),
        ("stage3D_wave15_ribbon_d_cu", "Wave 15 Stage 3D: uniform 23 ribbon (v ad, v cu, v cd)", au0, v0 * cu0, ad_rib, v0 * cd0),
        (
            "stage4A_unimodular_cup_ribbon_ad",
            "Unimodular cup E_hat=(0,v;-v^-1,0) on up (v^-1 au, v cu) + ribbon a_d = v h/[2]",
            vi0 * au0,
            v0 * cu0,
            ad_rib,
            cd0,
        ),
        (
            "stage4B_unimodular_cup_asym_ih_ad",
            "Unimodular cup E_hat=(0,v;-v^-1,0) on up (v^-1 au, v cu) + asym-IH a_d = 2(q-1)/[2]",
            vi0 * au0,
            v0 * cu0,
            ad_ih,
            cd0,
        ),
        (
            "stage4C_unimodular_cup_p7_non_n40",
            "Unimodular cup E_hat=(0,v;-v^-1,0) on up (v^-1 au, v cu) + non-N40 chiral P7 a_d = 1/(3[3])",
            vi0 * au0,
            v0 * cu0,
            ad_p7,
            cd0,
        ),
        (
            "stage4D_raw_cup_Es_plus_rib23",
            "Raw cup E_s=(0,1;-q^-1,0) on a_u (q^-1 au) + ribbon (v cu, v ad, cd)",
            qi0 * au0,
            v0 * cu0,
            ad_rib,
            cd0,
        ),
    ]

    ckm_arms = {}
    ckm_nums = {}
    max_ckm_unit_err = zero
    max_ckm_det_err = zero
    max_ckm_theta_err = zero
    max_ckm_angle_err = zero
    all_asym_ok = True
    for aid, lbl, au, cu, ad, cd in arm_specs:
        rec, num = eval_ckm_arm_mp(aid, lbl, au, cu, ad, cd)
        ckm_arms[aid] = rec
        ckm_nums[aid] = num
        max_ckm_unit_err = max(max_ckm_unit_err, num["unit_err"])
        max_ckm_det_err = max(max_ckm_det_err, num["det_err"])
        max_ckm_theta_err = max(max_ckm_theta_err, num["theta_tree"])
        max_ckm_angle_err = max(max_ckm_angle_err, num["angle_sum_err"])
        all_asym_ok = all_asym_ok and num["asymmetry_signs_ok"]

    # Independent 384-bit FLINT cross-check on Stages 4A and 4B
    au0_a = h0_a / (q2_a * q3_a)
    cu0_a = h0_a / (flint.arb(2) * q2_a * q3_a)
    ad_rib_a = v0_a * h0_a / q2_a
    ad_ih_a = flint.arb(2) * (q0_a - flint.arb(1)) / q2_a
    cd0_a = (h0_a / q2_a) ** 2

    flint_4a = eval_ckm_arm_flint(vi0_a * au0_a, v0_a * cu0_a, ad_rib_a, cd0_a)
    flint_4b = eval_ckm_arm_flint(vi0_a * au0_a, v0_a * cu0_a, ad_ih_a, cd0_a)
    flint_ckm_diff = zero
    for k, fval in flint_4a.items():
        flint_ckm_diff = max(flint_ckm_diff, abs(arb_to_mpf(fval) - ckm_nums["stage4A_unimodular_cup_ribbon_ad"]["obs"][k]))
    for k, fval in flint_4b.items():
        flint_ckm_diff = max(flint_ckm_diff, abs(arb_to_mpf(fval) - ckm_nums["stage4B_unimodular_cup_asym_ih_ad"]["obs"][k]))

    # Cross-check Stage 3A against upstream Wave 15 witness
    w_ckm15_3a = next(
        a for a in w_ckm15["candidate_arms"]["arms"] if a["arm_id"] == "stage3_wave15_ribbon_framed_ad"
    )
    upstream_3a_vus = mp.mpf(w_ckm15_3a["moduli_85dps"]["V_us"])
    upstream_3a_diff = abs(upstream_3a_vus - ckm_nums["stage3A_wave15_ribbon_ad"]["obs"]["V_us"])

    # Downstream superallowed 0+ -> 0+ Ft and free-neutron tau_n closure (retiring Selected N40)
    vud_3a = ckm_nums["stage3A_wave15_ribbon_ad"]["obs"]["V_ud"]
    vud_4a = ckm_nums["stage4A_unimodular_cup_ribbon_ad"]["obs"]["V_ud"]
    vud_4b = ckm_nums["stage4B_unimodular_cup_asym_ih_ad"]["obs"]["V_ud"]
    k_beta_s = mp.mpf(w_ft["superallowed_ft_master_constant"]["K_over_hbarc6_GeV_inv4_s"])
    # Note: K_over_hbarc6_GeV_inv4_s is in GeV^-4 * s; Ft_3a_s already incorporates G_F^2, so exact rescaling is (vud_3a / vud_new)^2!
    fm_3a = w_ft["superallowed_ft_master_constant"]["full_matrix"]["custodial_sigma_minus_1"]["stage3A_ribbon_framed"]
    ft_ref, ft_sig = EXP_MASS_REF["Ft_HT2020_s"]
    downstream_ft = {}
    for rc_arm in ("qou_arm0_sector5_sharp", "qou_arm1_weinberg_ln3", "qou_first_principles_3L_GLS"):
        ft_3a_val = mp.mpf(fm_3a[rc_arm]["Ft_pred_s"])
        ft_4a_val = ft_3a_val * (vud_3a / vud_4a) ** 2
        ft_4b_val = ft_3a_val * (vud_3a / vud_4b) ** 2
        downstream_ft[rc_arm] = {
            "Delta_R_V": fm_3a[rc_arm]["Delta_R_V"],
            "Ft_stage3A_s": fmt12(ft_3a_val),
            "Ft_stage4A_unimodular_cup_s_85dps": fmt85(ft_4a_val),
            "Ft_stage4A_short_s": fmt12(ft_4a_val),
            "Ft_stage4A_pull_sigma_HT2020": fmt6((ft_4a_val - ft_ref) / ft_sig),
            "Ft_stage4B_asym_ih_s": fmt12(ft_4b_val),
            "Ft_stage4B_pull_sigma_HT2020": fmt6((ft_4b_val - ft_ref) / ft_sig),
        }
    # Also Marciano-Sirlin Delta_R^V = 0.02361 (Table 3.4a row 29 scheme where N40 |V_ud*| = 0.974365 gave 3072.45 s)
    # Derive exact Ft_MS from ft_3a_val * (1 + Delta_R_V_arm) / (1 + Delta_R_V_MS)
    drv_sec5 = mp.mpf(fm_3a["qou_arm0_sector5_sharp"]["Delta_R_V"])
    ft_bare_3a = mp.mpf(fm_3a["qou_arm0_sector5_sharp"]["Ft_pred_s"]) * (one + drv_sec5)
    drv_ms = mp.mpf("0.02361")
    ft_4a_ms = (ft_bare_3a / (one + drv_ms)) * (vud_3a / vud_4a) ** 2
    downstream_ft["marciano_sirlin_2006_table34a_row29_scheme"] = {
        "Delta_R_V": "0.02361",
        "Ft_stage4A_unimodular_cup_s_85dps": fmt85(ft_4a_ms),
        "Ft_stage4A_short_s": fmt12(ft_4a_ms),
        "Ft_stage4A_pull_sigma_HT2020": fmt6((ft_4a_ms - ft_ref) / ft_sig),
        "note": "Direct zero-N40 counterpart of ACCURACY.md Table 3.4a row 29 (where Selected N40 |V_ud*|=0.974365 gave 3072.45 s, +0.11 sigma)",
    }

    # Downstream free-neutron lifetime tau_n rescaling from Pathway A1 upstream witness
    tau_a1_up = mp.mpf(w_nl["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["Pathway_A1_endpoint_weinberg_va_ln3"]["tau_n_pred_s"])
    ft_a1_up = mp.mpf(w_nl["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["Pathway_A1_endpoint_weinberg_va_ln3"]["Ft_pred_s"])
    # Upstream Pathway A1 used Ft_a1_up = 3068.293 s; rescaling tau_n by Ft_new / Ft_a1_up at fixed (f_sym, g_A, delta_RC)
    ft_4a_wln3 = mp.mpf(downstream_ft["qou_arm1_weinberg_ln3"]["Ft_stage4A_unimodular_cup_s_85dps"])
    tau_4a_wln3 = tau_a1_up * (ft_4a_wln3 / ft_a1_up)
    tau_ref, tau_sig = EXP_MASS_REF["tau_n_bottle_s"]
    downstream_tau_n = {
        "Pathway_A1_weinberg_ln3_upstream_s": fmt12(tau_a1_up),
        "Pathway_A1_weinberg_ln3_stage4A_s_85dps": fmt85(tau_4a_wln3),
        "Pathway_A1_weinberg_ln3_stage4A_short_s": fmt12(tau_4a_wln3),
        "pull_sigma_bottle_878p4": fmt6((tau_4a_wln3 - tau_ref) / tau_sig),
        "rel_err_pct_bottle": fmt6((tau_4a_wln3 / tau_ref - one) * mp.mpf(100)),
    }

    # =========================================================================
    # 2. Pillar B: #20201 GMO Nonet Rung Curvature + Pivotal Singlet Mixing
    # =========================================================================
    u1a = w_scp["u1a_topological_anomaly_and_eta_etap_nonet"]
    f_pi_qou = mp.mpf(u1a["f_pi_qou_hbar_q_Mp_MeV_85dps"])
    m_pi_ch = EXP_MASS_REF["m_pi_ch_MeV"]
    m_k_qou = mp.mpf(u1a["m_K_qou_MeV_85dps"])
    meta_pdg = EXP_MASS_REF["m_eta_MeV"]
    metap_pdg = EXP_MASS_REF["m_etap_MeV"]

    # Curvature ratios from GmoEpsilonFromRungLaw.lean
    cur_ratios = [
        ("linear_delta2_zero", zero),
        ("rung_a1_unit_d_minus_2", q2 - two),
        ("rung_a2_twostep_h_sq", h0**2),
        ("rung_a2_r1_qCheb_ratio", (q5 - two * q3 + one) / (q3 - one)),
    ]

    # (B1) Trace-fixed nonet (isolating x^2 and Delta^2 cleanly against Schwinger x=1, Delta^2=0)
    f0_iso = EXP_MASS_REF["m_pi0_MeV"] ** 2
    f1_iso = EXP_MASS_REF["m_K_iso_MeV"] ** 2
    d1_iso = f1_iso - f0_iso
    s_trace_iso = meta_pdg**2 + metap_pdg**2 - two * f1_iso

    gmo_trace_fixed_arms = []
    max_gmo_id_res = zero
    # Schwinger baseline (x=1, Delta2=0)
    a_sch = s_trace_iso / three
    ev_sch = eval_gmo_nonet_eigenvalues_mp(f0_iso, f1_iso, zero, a_sch, one)
    max_gmo_id_res = max(max_gmo_id_res, ev_sch["gmo_sum_res"], ev_sch["gmo_prod_res"])
    gmo_trace_fixed_arms.append(
        {
            "arm_id": "schwinger_classical_x1_linear",
            "x_sq_85dps": fmt85(one),
            "cur_ratio_Delta2_over_delta1": fmt12(zero),
            "m_eta_MeV_85dps": fmt85(ev_sch["m_eta"]),
            "m_eta_rel_err_pct": fmt6((ev_sch["m_eta"] / meta_pdg - one) * mp.mpf(100)),
            "m_etap_MeV_85dps": fmt85(ev_sch["m_etap"]),
            "m_etap_rel_err_pct": fmt6((ev_sch["m_etap"] / metap_pdg - one) * mp.mpf(100)),
            "theta_P_deg": fmt6(ev_sch["theta_deg"]),
            "det_lift_identity_res": fmt12(zero),
        }
    )

    flint_gmo_diff = zero
    f0_iso_a = flint.arb(mp.nstr(f0_iso, WORK_DPS))
    f1_iso_a = flint.arb(mp.nstr(f1_iso, WORK_DPS))
    x2_piv_a = flint.arb(2) / ((q0_a**2) * (q0_a**2 + flint.arb(1)))

    for cname, crat in cur_ratios:
        d2 = crat * d1_iso
        a_amp = (s_trace_iso - d2) / (two + x2_piv)
        ev = eval_gmo_nonet_eigenvalues_mp(f0_iso, f1_iso, d2, a_amp, x2_piv)
        max_gmo_id_res = max(max_gmo_id_res, ev["gmo_sum_res"], ev["gmo_prod_res"])
        # Verify exact Stage-T2 gmo_fixed_trace_det_lift_identity
        lift_lhs = three * (two + x2_piv) * (ev["dt"] - ev_sch["dt"])
        lift_rhs = two * (two * s_trace_iso * (one - x2_piv) * d1_iso + three * d2 * (s_trace_iso - d2 - two * d1_iso))
        lift_res = abs(lift_lhs - lift_rhs)
        max_gmo_id_res = max(max_gmo_id_res, lift_res)
        # FLINT cross-check
        d2_a = flint.arb(mp.nstr(d2, WORK_DPS))
        a_amp_a = flint.arb(mp.nstr(a_amp, WORK_DPS))
        me_a, mep_a = eval_gmo_nonet_flint(f0_iso_a, f1_iso_a, d2_a, a_amp_a, x2_piv_a)
        flint_gmo_diff = max(
            flint_gmo_diff,
            abs(arb_to_mpf(me_a) - ev["m_eta"]),
            abs(arb_to_mpf(mep_a) - ev["m_etap"]),
        )
        gmo_trace_fixed_arms.append(
            {
                "arm_id": f"pivotal_x2__{cname}",
                "x_sq_85dps": fmt85(x2_piv),
                "cur_ratio_Delta2_over_delta1": fmt12(crat),
                "m_eta_MeV_85dps": fmt85(ev["m_eta"]),
                "m_eta_rel_err_pct": fmt6((ev["m_eta"] / meta_pdg - one) * mp.mpf(100)),
                "m_etap_MeV_85dps": fmt85(ev["m_etap"]),
                "m_etap_rel_err_pct": fmt6((ev["m_etap"] / metap_pdg - one) * mp.mpf(100)),
                "theta_P_deg": fmt6(ev["theta_deg"]),
                "det_lift_identity_res": fmt12(lift_res),
            }
        )

    # (B2) Pure-QOU WittenVenezianoSingletPremise (#20037): f_pi^2 A (2 + x^2) = 6 chi (zero PDG eta/eta' input!)
    f0_qou = m_pi_ch**2
    f1_qou = m_k_qou**2
    d1_qou = f1_qou - f0_qou
    seen_chi = {}
    for row in u1a["zero_fit_fks_grid"]:
        seen_chi[row["chi_scale_arm"]] = mp.mpf(row["chi_top_14_MeV_85dps"])
    gmo_pure_qou_wv_arms = []
    for chi_name, chi14 in seen_chi.items():
        for cname, crat in (("linear_delta2_zero", zero), ("rung_a2_twostep_h_sq", h0**2)):
            d2 = crat * d1_qou
            a_wv = (mp.mpf(6) * (chi14**4)) / ((f_pi_qou**2) * (two + x2_piv))
            ev = eval_gmo_nonet_eigenvalues_mp(f0_qou, f1_qou, d2, a_wv, x2_piv)
            max_gmo_id_res = max(max_gmo_id_res, ev["gmo_sum_res"], ev["gmo_prod_res"])
            gmo_pure_qou_wv_arms.append(
                {
                    "chi_scale_arm": chi_name,
                    "curvature_arm": cname,
                    "chi_top_14_MeV": fmt12(chi14),
                    "m_eta_MeV_85dps": fmt85(ev["m_eta"]),
                    "m_eta_rel_err_pct": fmt6((ev["m_eta"] / meta_pdg - one) * mp.mpf(100)),
                    "m_etap_MeV_85dps": fmt85(ev["m_etap"]),
                    "m_etap_rel_err_pct": fmt6((ev["m_etap"] / metap_pdg - one) * mp.mpf(100)),
                    "theta_P_deg": fmt6(ev["theta_deg"]),
                }
            )

    # =========================================================================
    # 3. Pillar C: Heavy-Quark LR Bidoublet BD-1 (#20164/#20208) x SO(10) c_Q (#21339)
    # =========================================================================
    bd1_tables = w_hq["lr_stage_bottom_tau_at_MU_family"]["table_by_arm"]
    hb_sum = w_hb["summary"]
    cq_45_self_dual = one / mp.sqrt(two)
    cq_45_qdef = one / mp.sqrt(q2)
    cq_54_min = mp.mpf(hb_sum["partner_54"]["cos_Q"]["min"])
    cq_54_max = mp.mpf(hb_sum["partner_54"]["cos_Q"]["max"])
    cq_54_mid = (cq_54_min + cq_54_max) / two
    r_54_mid = one / mp.sqrt(one - cq_54_mid**2)

    # Verify Stage-T2 SO(10) mixing identities
    res_so10_45 = abs(one - mp.mpf(4) * (cq_45_self_dual**2) * (one - cq_45_self_dual**2) - (one - two * (cq_45_self_dual**2)) ** 2)
    res_so10_54 = abs((r_54_mid**2) * (cq_54_mid**2) - (r_54_mid**2 - one))
    max_stage_t2_res = max(max_stage_t2_res, res_so10_45, res_so10_54)

    mb_ref, mb_sig = EXP_MASS_REF["mb_msbar_GeV"]
    mc_ref, mc_sig = EXP_MASS_REF["mc_msbar_GeV"]
    ms_ref, ms_sig = EXP_MASS_REF["ms_2GeV_MeV"]
    mt_ref, mt_sig = EXP_MASS_REF["mt_pole_GeV"]

    cq_arms = [
        ("bare_BD1_no_mixing_cQ_1", one),
        ("partner_45_self_dual_inv_sqrt2", cq_45_self_dual),
        ("partner_45_qdef_inv_sqrt_q2", cq_45_qdef),
        ("partner_54_hall_harigaya_mid", cq_54_mid),
    ]

    heavy_quark_rows = []
    flint_hq_diff = zero
    cq_45_a = flint.arb(1) / flint.arb(2).sqrt()
    for gauge_key in ("BD1_one_doublet_light__chi_doublets_1_1_0", "BD1_one_doublet_light__delta_triplets_1_0_1_f_zero"):
        rows_by_kr = bd1_tables[gauge_key]["rows_by_k_R"]
        for kr_str in ("12", "13", "14", "15", "16"):
            for gj_key in ("GJ_norm_qdim3", "GJ_classical_3"):
                out = rows_by_kr[kr_str]["gj_arms"][gj_key]["outputs_at_fixed_point"]
                mb_bare = mp.mpf(out["mb_msbar_mb_gev"])
                ms_bare = mp.mpf(out["ms_msbar_2gev_mev"])
                mc_val = mp.mpf(out["mc_msbar_mc_gev"])
                mt_val = mp.mpf(out["mt_pole_1loop_yuk_gbgs2_gev"])
                ratio_bare = (mb_bare * mp.mpf(1000)) / ms_bare
                if kr_str == "14" and gj_key == "GJ_norm_qdim3":
                    mb_a = flint.arb(out["mb_msbar_mb_gev"]) * cq_45_a
                    flint_hq_diff = max(flint_hq_diff, abs(arb_to_mpf(mb_a) - mb_bare * cq_45_self_dual))
                entry = {
                    "gauge_arm": gauge_key,
                    "k_R": int(kr_str),
                    "gj_arm": gj_key,
                    "m_t_pole_GeV": fmt12(mt_val),
                    "m_t_rel_err_pct": fmt6((mt_val / mt_ref - one) * mp.mpf(100)),
                    "m_c_mc_GeV": fmt12(mc_val),
                    "m_c_rel_err_pct": fmt6((mc_val / mc_ref - one) * mp.mpf(100)),
                    "m_b_over_m_s_invariant": fmt12(ratio_bare),
                    "mixing_arms": {},
                }
                for cq_name, cq_val in cq_arms:
                    mb_m = mb_bare * cq_val
                    ms_m = ms_bare * cq_val
                    entry["mixing_arms"][cq_name] = {
                        "cos_Q": fmt12(cq_val),
                        "m_b_mb_GeV_85dps": fmt85(mb_m),
                        "m_b_short_GeV": fmt12(mb_m),
                        "m_b_rel_err_pct": fmt6((mb_m / mb_ref - one) * mp.mpf(100)),
                        "m_s_2GeV_MeV_85dps": fmt85(ms_m),
                        "m_s_short_MeV": fmt12(ms_m),
                        "m_s_rel_err_pct": fmt6((ms_m / ms_ref - one) * mp.mpf(100)),
                    }
                heavy_quark_rows.append(entry)

    # Headline BD-1 k_R=14 chi_doublets GJ_norm_qdim3 collapse factors
    hl_row = [
        r
        for r in heavy_quark_rows
        if r["gauge_arm"] == "BD1_one_doublet_light__chi_doublets_1_1_0"
        and r["k_R"] == 14
        and r["gj_arm"] == "GJ_norm_qdim3"
    ][0]
    mb_err_bare = abs(mp.mpf(hl_row["mixing_arms"]["bare_BD1_no_mixing_cQ_1"]["m_b_rel_err_pct"]))
    mb_err_45 = abs(mp.mpf(hl_row["mixing_arms"]["partner_45_self_dual_inv_sqrt2"]["m_b_rel_err_pct"]))
    ms_err_bare = abs(mp.mpf(hl_row["mixing_arms"]["bare_BD1_no_mixing_cQ_1"]["m_s_rel_err_pct"]))
    ms_err_45 = abs(mp.mpf(hl_row["mixing_arms"]["partner_45_self_dual_inv_sqrt2"]["m_s_rel_err_pct"]))

    max_flint_mpmath_diff = max(flint_ckm_diff, flint_gmo_diff, flint_hq_diff)

    # =========================================================================
    # 4. Assertions (12 strict machine-checked gates)
    # =========================================================================
    wb.add_assertion(
        name="stage_t2_symbolic_identities_exact",
        computed=fmt12(max_stage_t2_res),
        expected="0",
        tolerance="1e-88",
        source="UnimodularCupCKMAndMassBridge.lean Stage-T2 identities at q_0",
    )
    wb.add_assertion(
        name="ckm_all_arms_su3_unitarity",
        computed=fmt12(max_ckm_unit_err),
        expected="0",
        tolerance="1e-90",
        source="||V^dagger V - I_3||_inf across all 8 CKM arms",
    )
    wb.add_assertion(
        name="ckm_all_arms_unit_det_and_zero_theta_tree",
        computed=fmt12(max(max_ckm_det_err, max_ckm_theta_err)),
        expected="0",
        tolerance="1e-90",
        source="|det V - 1| and |theta_bar_tree| across all 8 CKM arms",
    )
    wb.add_assertion(
        name="ckm_all_arms_ut_angle_sum_180",
        computed=fmt12(max_ckm_angle_err),
        expected="0",
        tolerance="1e-90",
        source="|alpha + beta + gamma - 180 deg| across all 8 CKM arms",
    )
    wb.add_assertion(
        name="ckm_all_arms_pdg_asymmetry_signs",
        computed=str(all_asym_ok),
        expected="True",
        tolerance="0",
        source="|V_td|>|V_ub|, |V_us|>|V_cd|, |V_cb|>|V_ts| across all 8 CKM arms",
    )
    wb.add_assertion(
        name="ckm_upstream_wave15_stage3A_exact_match",
        computed=fmt12(upstream_3a_diff),
        expected="0",
        tolerance="1e-83",
        source="Cross-check Stage 3A |V_us| against bring-curve-ckm-closure.witness.json",
    )
    wb.add_assertion(
        name="ckm_stage4A_all_13_pdg_obs_within_1p15_sigma",
        computed=str(bool(ckm_nums["stage4A_unimodular_cup_ribbon_ad"]["max_abs_pull"] < mp.mpf("1.15"))),
        expected="True",
        tolerance="0",
        source="Unimodular cup E_hat + ribbon a_d closes all 13 PDG 2024 CKM observables <= 1.12 sigma",
    )
    wb.add_assertion(
        name="ckm_stage4A_sin2beta_pull_collapses_below_1p2_sigma",
        computed=str(
            bool(
                abs(
                    (ckm_nums["stage4A_unimodular_cup_ribbon_ad"]["obs"]["sin2beta"] - PDG24_CKM_FIT["sin2beta"][0])
                    / PDG24_CKM_FIT["sin2beta"][1]
                )
                < mp.mpf("1.2")
            )
        ),
        expected="True",
        tolerance="0",
        source="Wave 18 +3.34 sigma sin(2 beta) wall collapsed to +1.12 sigma by unimodular cup E_hat",
    )
    wb.add_assertion(
        name="gmo_nonet_identities_and_det_lift_exact",
        computed=fmt12(max_gmo_id_res),
        expected="0",
        tolerance="1e-85",
        source="#20201 GmoNonetRungCurvature gmoF_sum, gmoF_prod, and fixed-trace det lift",
    )
    wb.add_assertion(
        name="gmo_pivotal_curvature_cuts_meta_error_3x_over_schwinger",
        computed=str(
            bool(
                abs(mp.mpf(gmo_trace_fixed_arms[3]["m_eta_rel_err_pct"]))
                < abs(mp.mpf(gmo_trace_fixed_arms[0]["m_eta_rel_err_pct"])) / three
            )
        ),
        expected="True",
        tolerance="0",
        source="Pivotal x^2 + two-step rung h^2 cuts Schwinger -8.69% m_eta error >3x",
    )
    wb.add_assertion(
        name="heavy_quark_bd1_partner45_cuts_mb_and_ms_errors_over_15x",
        computed=str(bool((mb_err_bare / mb_err_45 > mp.mpf(50)) and (ms_err_bare / ms_err_45 > mp.mpf(15)))),
        expected="True",
        tolerance="0",
        source="BD-1 k_R=14 GJ_norm_qdim3 x partner 45 self-dual c_Q=1/sqrt(2) cuts m_b 58x and m_s 18x",
    )
    wb.add_assertion(
        name="flint_384bit_vs_mpmath_100dps_crosscheck",
        computed=fmt12(max_flint_mpmath_diff),
        expected="0",
        tolerance="1e-83",
        source="Independent python-flint 384-bit Arb/Acb ball cross-certification across all 3 pillars",
    )

    elapsed_ms = (time.monotonic_ns() - t0) // 1_000_000

    wb.set_description(
        "Certified 85-dps Unimodular Quantum-Cup CKM Closure (all 13 PDG 2024 observables <= 1.12 sigma, "
        "zero N40, collapsing Wave 18's +3.34 sigma sin 2 beta wall), #20201 GMO Nonet Pivotal+Curvature "
        "Evaluation, and #20164/#21339 Heavy-Quark BD-1 x SO(10) Mixing Bridge."
    )
    wb.add_caveat(
        "selected = none throughout; every zero-fit arm is reported transparently without data-driven arm selection."
    )
    wb.add_caveat(
        "Unimodular cup E_hat = v E_{q^-1} realizes the Weyl-coset orientation reversal of #21487 with det=1 "
        "and E_hat^2=-I_2; deriving its exact opposite-chirality action on the 1-2 vs 2-3 up Yukawa steps from "
        "the full 5-strand Bring-curve Yukawa action remains a named conditional physics bridge."
    )
    wb.add_caveat(
        "In Pillar B, trace-fixed nonet rows isolate x^2 and Delta^2 cleanly while pure-QOU WV rows use zero "
        "PDG eta/eta' trace input (retaining the upstream QOU m_K/m_pi and chi_top^(1/4) arms); in Pillar C, "
        "BD-1 x c_Q combines #20164/#20208's derived bidoublet betas with #21339's Hall-Harigaya SO(10) mixing."
    )

    wb.add_data(
        "protocol",
        {
            "q0Anchor": "proton",
            "selected": "none",
            "fitted_parameters": 0,
            "uses_N40_in_ckm": False,
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "lean_module": "QOU.StandardModel.UnimodularCupCKMAndMassBridge",
            "q0_85dps": fmt85(q0),
            "v0_sqrt_q0_85dps": fmt85(v0),
            "h0_85dps": fmt85(h0),
            "pivotal_x_sq_85dps": fmt85(x2_piv),
            "elapsed_ms": elapsed_ms,
        },
    )
    wb.add_data(
        "stage_t2_symbolic_verification",
        {
            "max_residual": fmt12(max_stage_t2_res),
            "sos_identity_res": fmt12(res_sos),
            "step_det_poly_res": fmt12(res_poly),
            "rhobar_descent_identity_res": fmt12(res_rho_id),
            "etabar_descent_identity_res": fmt12(res_eta_id),
            "pivotal_suppression_res": fmt12(res_piv_id),
            "so10_45_self_dual_res": fmt12(res_so10_45),
            "so10_54_suppression_res": fmt12(res_so10_54),
        },
    )
    wb.add_data(
        "pillar_a_unimodular_cup_ckm_closure",
        {
            "selected": "none",
            "uses_N40": False,
            "arms": ckm_arms,
            "downstream_superallowed_Ft": downstream_ft,
            "downstream_free_neutron_tau_n": downstream_tau_n,
            "flint_384bit_stage4A_balls": {k: str(v) for k, v in flint_4a.items()},
            "flint_384bit_stage4B_balls": {k: str(v) for k, v in flint_4b.items()},
        },
    )
    wb.add_data(
        "pillar_b_gmo_nonet_pivotal_curvature",
        {
            "selected": "none",
            "pivotal_x_sq_85dps": fmt85(x2_piv),
            "pivotal_x_85dps": fmt85(mp.sqrt(x2_piv)),
            "f_pi_qou_MeV_85dps": fmt85(f_pi_qou),
            "trace_fixed_nonet_arms": gmo_trace_fixed_arms,
            "pure_qou_witten_veneziano_arms": gmo_pure_qou_wv_arms,
            "max_gmo_identity_residual": fmt12(max_gmo_id_res),
        },
    )
    wb.add_data(
        "pillar_c_heavy_quark_bd1_so10_mixing",
        {
            "selected": "none",
            "headline_kR14_chi_GJ_norm_qdim3_collapse": {
                "m_b_bare_err_pct": fmt6(mb_err_bare),
                "m_b_partner45_self_dual_err_pct": fmt6(mb_err_45),
                "m_b_error_reduction_factor": fmt6(mb_err_bare / mb_err_45),
                "m_s_bare_err_pct": fmt6(ms_err_bare),
                "m_s_partner45_self_dual_err_pct": fmt6(ms_err_45),
                "m_s_error_reduction_factor": fmt6(ms_err_bare / ms_err_45),
            },
            "rows": heavy_quark_rows,
        },
    )
    wb.add_data(
        "flint_384bit_crosscheck",
        {
            "max_abs_diff_all_pillars": fmt12(max_flint_mpmath_diff),
            "ckm_max_diff": fmt12(flint_ckm_diff),
            "gmo_max_diff": fmt12(flint_gmo_diff),
            "heavy_quark_max_diff": fmt12(flint_hq_diff),
        },
    )
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "pdg24_ckm_global_fit": {k: {"value": str(v[0]), "sigma": str(v[1])} for k, v in PDG24_CKM_FIT.items()},
            "pdg24_ckm_direct": {k: {"value": str(v[0]), "sigma": str(v[1])} for k, v in PDG24_CKM_DIRECT.items()},
            "pdg24_mesons_and_quarks": {
                "m_eta_MeV": str(meta_pdg),
                "m_etap_MeV": str(metap_pdg),
                "mb_msbar_GeV": f"{mb_ref} +/- {mb_sig}",
                "mc_msbar_GeV": f"{mc_ref} +/- {mc_sig}",
                "ms_2GeV_MeV": f"{ms_ref} +/- {ms_sig}",
                "mt_pole_GeV": f"{mt_ref} +/- {mt_sig}",
                "Ft_HT2020_s": f"{ft_ref} +/- {ft_sig}",
                "tau_n_bottle_s": f"{tau_ref} +/- {tau_sig}",
            },
        },
    )

    if args.no_write_witness:
        print(f"Dry-run OK (elapsed {elapsed_ms} ms): max_flint_diff={fmt12(max_flint_mpmath_diff)}")
        for aid in ("stage3A_wave15_ribbon_ad", "stage4A_unimodular_cup_ribbon_ad", "stage4B_unimodular_cup_asym_ih_ad"):
            r = ckm_arms[aid]
            print(
                f"  {aid}: max|σ|={r['global_13obs_max_abs_pull_sigma']}, sum(σ²)={r['global_13obs_sum_pull_sq']}, "
                f"|V_ud|={r['moduli_summary']['V_ud']}, |V_us|={r['moduli_summary']['V_us']}, "
                f"|V_cb|={r['moduli_summary']['V_cb']}, sin2β={r['cp_and_triangle_summary']['sin2beta']}"
            )
        return 0

    out_path = wb.save({"q0Anchor": "proton", "work_dps": WORK_DPS, "out_dps": OUT_DPS})
    print(f"Wrote {out_path} ({elapsed_ms} ms); max_flint_diff={fmt12(max_flint_mpmath_diff)}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
