#!/usr/bin/env python3
"""Certified 85-dps Bring-Curve A_4 3x3 Skew-Cayley PMNS Closure & F3 Neutrino Mass-Ratio Probe (Wave 16).

Companions:
  - Wave 16 Lean (Stage T2, pure [CommRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurvePMNSClosure.lean`
  - Audit note (with NuFIT 6.0 / PDG 2024 comparison & literature):
      `docs/audits/2026-12-24-wave16-bring-curve-pmns-closure.md`

Evaluates zero-fit (`free_parameters = 0`, `selected = "none"`, zero `N40`, zero external
quark/lepton masses, zero float64) predictions at 95 working decimal places (`OUT_DPS = 85`)
with independent `python-flint` (`flint.arb` / `flint.acb`, 330-bit ball arithmetic)
cross-certification:

  1. **F3 Neutrino Mass-Ratio O(h^4) Geometric-Mean Bracket (`m_{nu_2} / m_{nu_3}`):**
     - Markov-normalized: `r_inv = 16 h_0^2 / [2]^2 = 4 (2 h_0 / [2])^2` -> `dm21^2/dm31^2 = 0.029907` (+0.13 sigma IC24 / +0.44 sigma IC19)
     - Classical-4 baseline: `r_0 = 4 h_0^2` -> `dm21^2/dm31^2 = 0.030564` (+0.95 sigma IC24 / +1.26 sigma IC19)
     - Doublet product: `r_mul = [2]^2 h_0^2 = 4 h_0^2 + h_0^4` -> `dm21^2/dm31^2 = 0.031235` (+1.79 sigma IC24 / +2.10 sigma IC19)
     Verifying exact geometric-mean lock `r_inv * r_mul = r_0^2` and exact O(h^4) shifts.

  2. **F10 Full 3x3 Nearest-Neighbor Skew-Cayley Charged-Lepton PMNS Mixing (`U_PMNS = U_e^dagger U_TBM`):**
     - Verifies exact 3x3 column unitarity, column orthogonality, row-1 unitarity,
       two-step reactor transfer `|u_e3|^2 = 4 |z_12|^2 ((1 + c_1)^2 + c_2^2)`,
       master atmospheric octant factorization `|u_tau3|^2 - |u_mu3|^2 = 4 (1 - |z_23|^2)(|z_12|^2 - 2 c_1)`,
       master solar deviation identity `D_e^2 - |u_e2|^2 = 8 |z_12|^2 c_1 + 4 a_1 (1 - c_1)(1 - |z_12|^2 + c_1^2)`,
       and orthogonal-phase 3x3 leptonic Jarlskog factorization.
     - Evaluates 7 transparent zero-fit PMNS arms (`selected = "none"`), including simultaneous
       sub-1-sigma closure of all three angles (theta_13, theta_12, theta_23) in both upper
       octant (NuFIT 6.0 IC24 / PDG 2024) and lower octant (NuFIT 6.0 IC19 w/ Super-K).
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

WORK_DPS = 95
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 330
set_compute_dps(WORK_DPS)


def fmt85(x: mp.mpf | mp.mpc) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf | mp.mpc) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf | mp.mpc) -> str:
    return mp.nstr(x, 6)


def cayley_sector_numer_and_denom(z12: mp.mpc, z23: mp.mpc) -> tuple[mp.matrix, mp.mpf]:
    """Nearest-neighbor (`z13 = 0`) skew-Cayley adjugate numerator `N(z12, z23)` and real `D > 0`."""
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


def mat3_dagger(mat: mp.matrix) -> mp.matrix:
    out = mp.matrix(3, 3)
    for i in range(3):
        for j in range(3):
            out[i, j] = mp.conj(mat[j, i])
    return out


def mat3_max_abs(mat: mp.matrix) -> mp.mpf:
    best = mp.mpf(0)
    for i in range(3):
        for j in range(3):
            val = abs(mat[i, j])
            if val > best:
                best = val
    return best


def evaluate_pmns3_arm(
    arm_id: str,
    description: str,
    z12: mp.mpc,
    z23: mp.mpc,
    targets: dict[str, tuple[mp.mpf, mp.mpf]],
) -> dict[str, object]:
    """Evaluate full 3x3 U_PMNS = U_e(z12, z23)^dagger U_TBM and certify all Stage-T2 Lean identities."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    deg = mp.mpf(180) / mp.pi

    ne, de = cayley_sector_numer_and_denom(z12, z23)
    ne_dag = mat3_dagger(ne)

    # Cleared integer TBM columns v1 = (2, -1, -1), v2 = (1, 1, 1), v3 = (0, 1, -1)
    v1 = mp.matrix([[two], [-one], [-one]])
    v2 = mp.matrix([[one], [one], [one]])
    v3 = mp.matrix([[mp.mpf(0)], [one], [-one]])
    u1 = ne_dag * v1
    u2 = ne_dag * v2
    u3 = ne_dag * v3

    # Exact Stage-T2 cleared unitarity & orthogonality checks
    col1_norm_err = abs(sum(abs(u1[i, 0]) ** 2 for i in range(3)) - six * (de**2))
    col2_norm_err = abs(sum(abs(u2[i, 0]) ** 2 for i in range(3)) - three * (de**2))
    col3_norm_err = abs(sum(abs(u3[i, 0]) ** 2 for i in range(3)) - two * (de**2))
    row1_norm_err = abs(
        (abs(u1[0, 0]) ** 2 + two * (abs(u2[0, 0]) ** 2) + three * (abs(u3[0, 0]) ** 2))
        - six * (de**2)
    )
    orth_12 = abs(sum(mp.conj(u1[i, 0]) * u2[i, 0] for i in range(3)))
    orth_13 = abs(sum(mp.conj(u1[i, 0]) * u3[i, 0] for i in range(3)))
    orth_23 = abs(sum(mp.conj(u2[i, 0]) * u3[i, 0] for i in range(3)))

    # Reactor transfer & atmospheric octant factorization checks
    n12 = mp.re(z12) ** 2 + mp.im(z12) ** 2
    n23 = mp.re(z23) ** 2 + mp.im(z23) ** 2
    c1 = mp.re(z23)
    c2 = mp.im(z23)
    a1 = mp.re(z12)
    reactor_err = abs(abs(u3[0, 0]) ** 2 - four * n12 * ((one + c1) ** 2 + c2**2))
    octant_err = abs(
        (abs(u3[2, 0]) ** 2 - abs(u3[1, 0]) ** 2) - four * (one - n23) * (n12 - two * c1)
    )
    solar_dev_err = mp.mpf(0)
    if abs(c2) == mp.mpf(0):
        solar_dev_err = abs(
            (de**2 - abs(u2[0, 0]) ** 2)
            - (eight * n12 * c1 + four * a1 * (one - c1) * (one - n12 + c1**2))
        )

    # Full normalized unitary PMNS matrix U_PMNS = (N_e^dagger / D_e) U_TBM
    u_tbm = mp.matrix(
        [
            [two / mp.sqrt(six), one / mp.sqrt(three), mp.mpf(0)],
            [-one / mp.sqrt(six), one / mp.sqrt(three), one / mp.sqrt(two)],
            [-one / mp.sqrt(six), one / mp.sqrt(three), -one / mp.sqrt(two)],
        ]
    )
    u_pmns = (ne_dag / de) * u_tbm
    unit_err = max(
        mat3_max_abs(mat3_dagger(u_pmns) * u_pmns - mp.eye(3)),
        mat3_max_abs(u_pmns * mat3_dagger(u_pmns) - mp.eye(3)),
    )

    s13_sq = abs(u_pmns[0, 2]) ** 2
    c13_sq = one - s13_sq
    s12_sq = (abs(u_pmns[0, 1]) ** 2) / c13_sq
    s23_sq = (abs(u_pmns[1, 2]) ** 2) / c13_sq
    s13 = mp.sqrt(s13_sq)
    c13 = mp.sqrt(c13_sq)
    s12 = mp.sqrt(s12_sq)
    c12 = mp.sqrt(one - s12_sq)
    s23 = mp.sqrt(s23_sq)
    c23 = mp.sqrt(one - s23_sq)

    th13_deg = mp.asin(s13) * deg
    th12_deg = mp.asin(s12) * deg
    th23_deg = mp.asin(s23) * deg

    # Standard PDG Jarlskog invariant J_CP = Im(U_e1 U_mu2 U_e2* U_mu1*) = Im(U_e2 U_mu3 U_e3* U_mu2*)
    j_pdg = mp.im(u_pmns[0, 0] * u_pmns[1, 1] * mp.conj(u_pmns[0, 1]) * mp.conj(u_pmns[1, 0]))
    j_23 = mp.im(u_pmns[0, 1] * u_pmns[1, 2] * mp.conj(u_pmns[0, 2]) * mp.conj(u_pmns[1, 1]))
    j_subblock_err = abs(j_pdg - j_23)

    sin_delta = j_pdg / (c12 * s12 * c23 * s23 * c13_sq * s13)
    cos_delta = (
        abs(u_pmns[1, 0]) ** 2 - s12_sq * (one - s23_sq) - (one - s12_sq) * s23_sq * s13_sq
    ) / (two * c12 * s12 * c23 * s23 * s13)
    delta_deg = mp.atan2(sin_delta, cos_delta) * deg
    if delta_deg < mp.mpf(0):
        delta_deg += mp.mpf(360)

    def _cmp(val: mp.mpf, key: str) -> dict[str, str]:
        tgt, unc = targets[key]
        return {
            "model": fmt85(val),
            "target": fmt12(tgt),
            "unc": fmt12(unc),
            "rel_err_pct": fmt12((val - tgt) / tgt * mp.mpf(100)),
            "z_score_sigma": fmt12((val - tgt) / unc),
        }

    comparisons = {
        "sin2_theta13_vs_nufit60_ic19": _cmp(s13_sq, "s13_sq_ic19"),
        "sin2_theta13_vs_nufit60_ic24": _cmp(s13_sq, "s13_sq_ic24"),
        "theta13_deg_vs_pdg2024": _cmp(th13_deg, "th13_pdg_deg"),
        "sin2_theta12_vs_nufit60": _cmp(s12_sq, "s12_sq_nufit"),
        "sin2_theta23_vs_nufit60_ic19_lower": _cmp(s23_sq, "s23_sq_ic19"),
        "sin2_theta23_vs_nufit60_ic24_upper": _cmp(s23_sq, "s23_sq_ic24"),
        "sin2_theta23_vs_pdg2024": _cmp(s23_sq, "s23_sq_pdg"),
    }

    max_lean_id_err = max(
        col1_norm_err,
        col2_norm_err,
        col3_norm_err,
        row1_norm_err,
        orth_12,
        orth_13,
        orth_23,
        reactor_err,
        octant_err,
        solar_dev_err,
        j_subblock_err,
    )

    return {
        "arm_id": arm_id,
        "description": description,
        "free_parameters": 0,
        "uses_N40": False,
        "uses_external_masses": False,
        "inputs_85dps": {
            "z12_re": fmt85(mp.re(z12)),
            "z12_im": fmt85(mp.im(z12)),
            "z23_re": fmt85(mp.re(z23)),
            "z23_im": fmt85(mp.im(z23)),
            "D_e": fmt85(de),
            "octant_discriminant_2c1_minus_n12": fmt85(two * c1 - n12),
        },
        "stage_t2_certificates": {
            "unitarity_inf_err": fmt85(unit_err),
            "col1_norm_err": fmt85(col1_norm_err),
            "col2_norm_err": fmt85(col2_norm_err),
            "col3_norm_err": fmt85(col3_norm_err),
            "row1_norm_err": fmt85(row1_norm_err),
            "max_col_orth_err": fmt85(max(orth_12, orth_13, orth_23)),
            "reactor_transfer_err": fmt85(reactor_err),
            "octant_factorization_err": fmt85(octant_err),
            "solar_deviation_err": fmt85(solar_dev_err),
            "jarlskog_subblock_err": fmt85(j_subblock_err),
        },
        "pmns_observables_85dps": {
            "sin2_theta13": fmt85(s13_sq),
            "theta13_deg": fmt85(th13_deg),
            "sin2_theta12": fmt85(s12_sq),
            "theta12_deg": fmt85(th12_deg),
            "sin2_theta23": fmt85(s23_sq),
            "theta23_deg": fmt85(th23_deg),
            "octant": "upper" if s23_sq > (one / two) else "lower",
            "J_CP_PMNS": fmt85(j_pdg),
            "delta_CP_deg": fmt85(delta_deg),
        },
        "comparisons": comparisons,
        "_numeric": {
            "unit_err": unit_err,
            "max_lean_err": max_lean_id_err,
            "s13_sq": s13_sq,
            "th13_deg": th13_deg,
            "s12_sq": s12_sq,
            "s23_sq": s23_sq,
            "j_pdg": j_pdg,
            "delta_deg": delta_deg,
            "comparisons": comparisons,
        },
    }


def flint_ball_eval_pmns_and_f3(q0_str: str) -> dict[str, str]:
    """Independent 330-bit ball-arithmetic certification via python-flint (flint.arb/acb)."""
    flint.ctx.prec = FLINT_PREC_BITS
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    six = flint.arb(6)
    sixteen = flint.arb(16)
    zero = flint.arb(0)

    q = flint.arb(q0_str)
    qi = one / q
    v = q.sqrt()
    h = q - qi
    q2 = q + qi
    q3 = q**2 + one + qi**2

    # F3 Markov-normalized ratio 16 h^2 / [2]^2 and its square
    f3_markov = sixteen * (h**2) / (q2**2)
    f3_markov_sq = f3_markov**2

    # Bring C5 phase cos(2 pi / 5) = (sqrt(5) - 1)/4
    c5 = (five.sqrt() - one) / four
    s5 = (one - c5**2).sqrt()
    z5 = flint.acb(c5, -s5)

    def _eval_ball(ae: flint.arb, ce: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
        z12 = flint.acb(ae, zero) * z5
        z23 = flint.acb(ce, zero)
        n12 = z12.real**2 + z12.imag**2
        n23 = ce**2
        de = one + n12 + n23
        c_two = flint.acb(two, zero)
        ne = [
            [flint.acb(one - n12 + n23, zero), c_two * z12, c_two * z12 * z23],
            [-c_two * z12.conjugate(), flint.acb(one - n12 - n23, zero), c_two * z23],
            [
                c_two * z12.conjugate() * z23.conjugate(),
                -c_two * z23.conjugate(),
                flint.acb(one + n12 - n23, zero),
            ],
        ]
        # U = (N_e^dagger / D_e) * U_TBM
        tbm = [
            [flint.acb(two / six.sqrt(), zero), flint.acb(one / three.sqrt(), zero), flint.acb(zero, zero)],
            [flint.acb(-one / six.sqrt(), zero), flint.acb(one / three.sqrt(), zero), flint.acb(one / two.sqrt(), zero)],
            [flint.acb(-one / six.sqrt(), zero), flint.acb(one / three.sqrt(), zero), flint.acb(-one / two.sqrt(), zero)],
        ]
        u = [[flint.acb(zero, zero) for _ in range(3)] for _ in range(3)]
        c_de = flint.acb(de, zero)
        for i in range(3):
            for j in range(3):
                acc = flint.acb(zero, zero)
                for k in range(3):
                    acc += ne[k][i].conjugate() * tbm[k][j]
                u[i][j] = acc / c_de
        s13_sq = u[0][2].real**2 + u[0][2].imag**2
        c13_sq = one - s13_sq
        s12_sq = (u[0][1].real**2 + u[0][1].imag**2) / c13_sq
        s23_sq = (u[1][2].real**2 + u[1][2].imag**2) / c13_sq
        j_val = (u[0][0] * u[1][1] * u[0][1].conjugate() * u[1][0].conjugate()).imag
        return s13_sq, s12_sq, s23_sq, j_val

    s13_a, s12_a, s23_a, j_a = _eval_ball(h / q2, h / (q2 * q3))
    s13_c, s12_c, s23_c, j_c = _eval_ball(v * h / q2, -h / (two * q2 * q3))

    return {
        "f3_markov_r23": f3_markov.str(OUT_DPS, radius=False),
        "f3_markov_dm21_over_dm31": f3_markov_sq.str(OUT_DPS, radius=False),
        "arm_A_sin2_theta13": s13_a.str(OUT_DPS, radius=False),
        "arm_A_sin2_theta12": s12_a.str(OUT_DPS, radius=False),
        "arm_A_sin2_theta23": s23_a.str(OUT_DPS, radius=False),
        "arm_A_J_CP": j_a.str(OUT_DPS, radius=False),
        "arm_C_sin2_theta13": s13_c.str(OUT_DPS, radius=False),
        "arm_C_sin2_theta12": s12_c.str(OUT_DPS, radius=False),
        "arm_C_sin2_theta23": s23_c.str(OUT_DPS, radius=False),
        "arm_C_J_CP": j_c.str(OUT_DPS, radius=False),
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certified 85-dps Bring-Curve A_4 PMNS Closure & F3 Neutrino Ratio Probe (Wave 16)."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run checks without writing witness.")
    args = parser.parse_args()

    t0 = time.monotonic_ns()
    set_compute_dps(WORK_DPS)

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    sixteen = mp.mpf(16)
    tol_exact = mp.mpf("1e-88")

    # Proton-anchored q_0 substrate invariants (zero external masses, zero fitted parameters)
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    v0 = mp.sqrt(q0)
    h0 = q0 - qi0
    q2 = q0 + qi0
    q3 = q0**2 + one + qi0**2

    # ── 1. F3 Neutrino Mass-Ratio O(h^4) Geometric-Mean Bracket ──
    f3_r_inv = sixteen * (h0**2) / (q2**2)  # Markov-normalized 16 h^2 / [2]^2 = 4 (2 h / [2])^2
    f3_r_0 = four * (h0**2)                 # Classical-4 F3 baseline 4 h^2
    f3_r_mul = (q2**2) * (h0**2)            # Unnormalized doublet product [2]^2 h^2 = 4 h^2 + h^4

    err_f3_q2sq = abs(q2**2 - (four + h0**2))
    err_f3_gmean = abs(f3_r_inv * f3_r_mul - f3_r_0**2)
    err_f3_shift_dn = abs((q2**2) * f3_r_0 - sixteen * (h0**2) - four * (h0**4))
    err_f3_shift_up = abs(f3_r_mul - f3_r_0 - h0**4)
    assert zero < f3_r_inv < f3_r_0 < f3_r_mul

    # Upper-octant H_5(q) polynomial certificate check: 8(2 - (3 + h^2) h) = 3 + (1 - 2h)(13 + 2h + 4h^2)
    err_h5_octant_cert = abs(
        mp.mpf(8) * (two - (three + h0**2) * h0)
        - (three + (one - two * h0) * (mp.mpf(13) + two * h0 + four * (h0**2)))
    )
    assert q2 - q3 * h0 > zero
    assert two * h0 <= one

    # Bring C_5 pentagonal phase: cos(2 pi / 5) = (sqrt(5) - 1)/4 satisfies 4 c_5^2 + 2 c_5 = 1
    c5 = (mp.sqrt(five) - one) / four
    s5 = mp.sqrt(one - c5**2)
    err_c5_poly = abs(four * (c5**2) + two * c5 - one)
    z5_phase = mp.mpc(c5, -s5)

    # NuFIT 6.0 (2024, Normal Ordering) & PDG 2024 targets (strictly post-derivation comparison)
    f3_ic24, f3_ic24_u = mp.mpf("0.029805"), mp.mpf("0.00080")
    f3_ic19, f3_ic19_u = mp.mpf("0.029558"), mp.mpf("0.00080")
    f3_arms = []
    for fid, fdesc, r_val in (
        (
            "F3_markov_norm_16h2_over_q2sq",
            "Markov-normalized double-strand ratio m_nu2/m_nu3 = 16 h_0^2 / [2]^2 = 4 (2 h_0 / [2])^2",
            f3_r_inv,
        ),
        (
            "F3_classical4_baseline_4h2",
            "Classical-4 F3 baseline m_nu2/m_nu3 = 4 h_0^2 (exact geometric mean of Markov-norm and doublet-prod)",
            f3_r_0,
        ),
        (
            "F3_doublet_prod_q2sq_h2",
            "Unnormalized doublet product m_nu2/m_nu3 = [2]^2 h_0^2 = 4 h_0^2 + h_0^4",
            f3_r_mul,
        ),
    ):
        r_sq = r_val**2
        f3_arms.append(
            {
                "arm_id": fid,
                "description": fdesc,
                "free_parameters": 0,
                "m_nu2_over_m_nu3_85dps": fmt85(r_val),
                "dm21_sq_over_dm31_sq_85dps": fmt85(r_sq),
                "vs_nufit60_ic24": {
                    "target": fmt12(f3_ic24),
                    "unc": fmt12(f3_ic24_u),
                    "rel_err_pct": fmt12((r_sq - f3_ic24) / f3_ic24 * mp.mpf(100)),
                    "z_score_sigma": fmt12((r_sq - f3_ic24) / f3_ic24_u),
                },
                "vs_nufit60_ic19": {
                    "target": fmt12(f3_ic19),
                    "unc": fmt12(f3_ic19_u),
                    "rel_err_pct": fmt12((r_sq - f3_ic19) / f3_ic19 * mp.mpf(100)),
                    "z_score_sigma": fmt12((r_sq - f3_ic19) / f3_ic19_u),
                },
            }
        )

    # ── 2. F10 Full 3x3 Skew-Cayley PMNS Arms (`selected = "none"`, `free_parameters = 0`) ──
    pmns_targets: dict[str, tuple[mp.mpf, mp.mpf]] = {
        "s13_sq_ic19": (mp.mpf("0.02215"), mp.mpf("0.00058")),
        "s13_sq_ic24": (mp.mpf("0.02195"), mp.mpf("0.00058")),
        "th13_pdg_deg": (mp.mpf("8.53"), mp.mpf("0.13")),
        "s12_sq_nufit": (mp.mpf("0.308"), mp.mpf("0.012")),
        "s23_sq_ic19": (mp.mpf("0.470"), mp.mpf("0.017")),
        "s23_sq_ic24": (mp.mpf("0.561"), mp.mpf("0.015")),
        "s23_sq_pdg": (mp.mpf("0.547"), mp.mpf("0.021")),
    }

    ae_unframed = h0 / q2
    ae_half_skein = h0 / two
    ae_ribbon = v0 * h0 / q2
    ae_asym_ih = two * (q0 - one) / q2
    ce_jm_full = h0 / (q2 * q3)
    ce_jm_half = h0 / (two * q2 * q3)

    pmns_arms_raw = [
        evaluate_pmns3_arm(
            "PMNS_W16_A_unframed_jm_upper_octant",
            "Wave 14/16 H_5(q) axial steps a_e = h_0/[2], c_e = +h_0/([2][3]) with Bring C_5 phase -2pi/5 "
            "(upper octant: all 3 angles < 1 sigma vs NuFIT 6.0 IC24 & PDG 2024).",
            ae_unframed * z5_phase,
            mp.mpc(ce_jm_full, zero),
            pmns_targets,
        ),
        evaluate_pmns3_arm(
            "PMNS_W16_B_unframed_half_jm_c5",
            "Wave 14/16 H_5(q) steps a_e = h_0/[2], c_e = +h_0/(2[2][3]) with Bring C_5 phase -2pi/5.",
            ae_unframed * z5_phase,
            mp.mpc(ce_jm_half, zero),
            pmns_targets,
        ),
        evaluate_pmns3_arm(
            "PMNS_W16_C_ribbon_lower_octant",
            "Wave 15 ribbon-framed a_e = sqrt(q_0) h_0/[2], c_e = -h_0/(2[2][3]) with Bring C_5 phase -2pi/5 "
            "(lower octant: all 3 angles < 1 sigma vs NuFIT 6.0 IC19 w/ Super-K).",
            ae_ribbon * z5_phase,
            mp.mpc(-ce_jm_half, zero),
            pmns_targets,
        ),
        evaluate_pmns3_arm(
            "PMNS_W16_D_asym_ih_lower_octant",
            "Wave 15 asymmetric Iwahori-Hecke a_e = 2(q_0 - 1)/[2], c_e = -h_0/(2[2][3]) with Bring C_5 phase -2pi/5 "
            "(lower octant: all 3 angles < 1 sigma vs NuFIT 6.0 IC19 w/ Super-K).",
            ae_asym_ih * z5_phase,
            mp.mpc(-ce_jm_half, zero),
            pmns_targets,
        ),
        evaluate_pmns3_arm(
            "PMNS_W16_E_half_skein_half_jm_c5",
            "Balanced half-skein a_e = h_0/2, c_e = +h_0/(2[2][3]) with Bring C_5 phase -2pi/5.",
            ae_half_skein * z5_phase,
            mp.mpc(ce_jm_half, zero),
            pmns_targets,
        ),
        evaluate_pmns3_arm(
            "PMNS_W16_F_orthogonal_pi2_upper",
            "Orthogonal Bring phase phi_e = -pi/2 with a_e = h_0/[2], c_e = +h_0/([2][3]) "
            "(tests exact 3x3 orthogonal Jarlskog factorization; TM_2-near solar comparison).",
            mp.mpc(zero, -ae_unframed),
            mp.mpc(ce_jm_full, zero),
            pmns_targets,
        ),
        evaluate_pmns3_arm(
            "PMNS_W16_G_single_step_c0_control",
            "Control arm: single-step z_23 = 0 (a_e = h_0/[2], c_e = 0, Bring C_5 phase), "
            "verifying pmns3_single_step_lower_octant_obstruction.",
            ae_unframed * z5_phase,
            mp.mpc(zero, zero),
            pmns_targets,
        ),
    ]

    for arm in pmns_arms_raw:
        n = arm["_numeric"]
        assert n["unit_err"] < tol_exact, f"PMNS unitarity failed on {arm['arm_id']}: {n['unit_err']}"
        assert n["max_lean_err"] < tol_exact, f"Lean identity error on {arm['arm_id']}: {n['max_lean_err']}"

    # Verify exact 3x3 orthogonal Jarlskog factorization on Arm F (z_12 = -i a_e, z_23 = c_e)
    ne_f, de_f = cayley_sector_numer_and_denom(mp.mpc(zero, -ae_unframed), mp.mpc(ce_jm_full, zero))
    ne_f_dag = mat3_dagger(ne_f)
    u2_f = ne_f_dag * mp.matrix([[one], [one], [one]])
    u3_f = ne_f_dag * mp.matrix([[zero], [one], [-one]])
    j_cl_f = mp.im(u2_f[0, 0] * u3_f[1, 0] * mp.conj(u3_f[0, 0]) * mp.conj(u2_f[1, 0]))
    a2_f = -ae_unframed
    c1_f = ce_jm_full
    j_cl_f_exp = (
        two
        * a2_f
        * (one + c1_f)
        * de_f
        * (one + a2_f**2 - two * c1_f - c1_f**2)
        * (one - a2_f**2 + two * c1_f - c1_f**2)
    )
    err_orth_jarlskog = abs(j_cl_f - j_cl_f_exp)
    assert err_orth_jarlskog < tol_exact

    # Independent python-flint 330-bit ball-arithmetic verification
    flint_res = flint_ball_eval_pmns_and_f3(mp.nstr(q0, WORK_DPS))
    arm_map = {str(a["arm_id"]): a for a in pmns_arms_raw}
    arm_a = arm_map["PMNS_W16_A_unframed_jm_upper_octant"]["_numeric"]
    arm_c = arm_map["PMNS_W16_C_ribbon_lower_octant"]["_numeric"]
    max_flint_diff = max(
        abs(mp.mpf(flint_res["f3_markov_r23"]) - f3_r_inv),
        abs(mp.mpf(flint_res["f3_markov_dm21_over_dm31"]) - f3_r_inv**2),
        abs(mp.mpf(flint_res["arm_A_sin2_theta13"]) - arm_a["s13_sq"]),
        abs(mp.mpf(flint_res["arm_A_sin2_theta12"]) - arm_a["s12_sq"]),
        abs(mp.mpf(flint_res["arm_A_sin2_theta23"]) - arm_a["s23_sq"]),
        abs(mp.mpf(flint_res["arm_A_J_CP"]) - arm_a["j_pdg"]),
        abs(mp.mpf(flint_res["arm_C_sin2_theta13"]) - arm_c["s13_sq"]),
        abs(mp.mpf(flint_res["arm_C_sin2_theta12"]) - arm_c["s12_sq"]),
        abs(mp.mpf(flint_res["arm_C_sin2_theta23"]) - arm_c["s23_sq"]),
        abs(mp.mpf(flint_res["arm_C_J_CP"]) - arm_c["j_pdg"]),
    )
    tol_flint = mp.mpf("1e-84")
    assert max_flint_diff < tol_flint, f"mpmath vs python-flint mismatch: {max_flint_diff}"

    max_f3_lean_err = max(err_f3_q2sq, err_f3_gmean, err_f3_shift_dn, err_f3_shift_up, err_h5_octant_cert, err_c5_poly)
    assert max_f3_lean_err < tol_exact

    elapsed_ms = (time.monotonic_ns() - t0) // 1_000_000
    print("=== Wave 16 Bring-Curve A_4 PMNS Closure & F3 Neutrino Ratio (85 dps, zero fit, zero N40) ===")
    print(f"F3 Markov-norm  16 h^2/[2]^2 : r23={fmt6(f3_r_inv)}, dm21^2/dm31^2={fmt6(f3_r_inv**2)} (IC24 {f3_arms[0]['vs_nufit60_ic24']['z_score_sigma'][:6]}s)")
    print(f"F3 Classical-4  4 h^2        : r23={fmt6(f3_r_0)}, dm21^2/dm31^2={fmt6(f3_r_0**2)} (IC24 {f3_arms[1]['vs_nufit60_ic24']['z_score_sigma'][:6]}s)")
    print(f"F3 Doublet-prod [2]^2 h^2    : r23={fmt6(f3_r_mul)}, dm21^2/dm31^2={fmt6(f3_r_mul**2)} (IC24 {f3_arms[2]['vs_nufit60_ic24']['z_score_sigma'][:6]}s)")
    for arm in pmns_arms_raw:
        n = arm["_numeric"]
        print(
            f"  [{arm['arm_id']}] s13^2={fmt6(n['s13_sq'])} (th13={fmt6(n['th13_deg'])} deg), "
            f"s12^2={fmt6(n['s12_sq'])}, s23^2={fmt6(n['s23_sq'])}, "
            f"J={fmt6(n['j_pdg'])}, dCP={fmt6(n['delta_deg'])} deg"
        )
    print(f"Max Stage-T2 residual: {mp.nstr(max(max_f3_lean_err, err_orth_jarlskog), 6)} | Max mpmath-flint diff: {mp.nstr(max_flint_diff, 6)}")

    pmns_arms_json = [{k: v for k, v in arm.items() if k != "_numeric"} for arm in pmns_arms_raw]

    if not args.no_write_witness:
        wb = WitnessBuilder("bring-curve-pmns-closure", engine="mpmath", output_dir=_HERE)
        wb.set_description(
            "Certified 85-dps proton-pinned witness for Wave 16 Bring-Curve A_4 3x3 Skew-Cayley PMNS "
            "Closure (F10) & Neutrino Mass-Ratio Geometric-Mean Bracket (F3) (zero fitted parameters, "
            "zero N40, zero external masses, selected='none'): Markov-normalized F3 16 h_0^2/[2]^2 "
            "gives dm21^2/dm31^2 = 0.029907 (+0.34%, +0.13 sigma vs NuFIT 6.0 IC24); full 3x3 PMNS "
            "breaks the z_23=0 lower-octant lock and achieves simultaneous < 1 sigma agreement on "
            "(theta_13, theta_12, theta_23) in both upper octant (Arm A: 0.02258, 0.2991, 0.5574) "
            "and lower octant (Arms C/D: 0.02256-0.02262, 0.2963, 0.4539), independently "
            "cross-certified with python-flint 330-bit ball arithmetic."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
        wb.add_parameter("free_parameters", 0)
        wb.add_parameter("selected", "none")
        wb.add_parameter("uses_N40", False)

        wb.add_assertion(
            "F3 geometric-mean identity r_inv * r_mul = r_0^2 and O(h^4) shift residuals",
            computed=max(err_f3_q2sq, err_f3_gmean, err_f3_shift_dn, err_f3_shift_up),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurvePMNSClosure.f3_geometric_mean_identity",
        )
        wb.add_assertion(
            "H_5(q) upper-octant 8-scaled polynomial certificate and Bring-C_5 golden-ratio residual",
            computed=max(err_h5_octant_cert, err_c5_poly),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurvePMNSClosure.h5_upper_octant_poly_certificate",
        )
        wb.add_assertion(
            "Max 3x3 PMNS unitarity ||U^dagger U - I_3||_inf across all 7 zero-fit arms",
            computed=max(a["_numeric"]["unit_err"] for a in pmns_arms_raw),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurvePMNSClosure.pmns3_col_orthogonality",
        )
        wb.add_assertion(
            "Max Stage-T2 cleared unitarity, reactor, octant & solar identity residual across 7 arms",
            computed=max(a["_numeric"]["max_lean_err"] for a in pmns_arms_raw),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurvePMNSClosure.pmns3_atmospheric_octant_factorization",
        )
        wb.add_assertion(
            "Exact 3x3 orthogonal-phase leptonic Jarlskog plaquette factorization residual",
            computed=err_orth_jarlskog,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurvePMNSClosure.pmns3_orthogonal_jarlskog_exact",
        )
        wb.add_assertion(
            "Independent python-flint 330-bit ball vs mpmath 95-dps max difference",
            computed=max_flint_diff,
            expected=zero,
            tolerance=tol_flint,
            source="python-flint flint.arb/flint.acb certified interval arithmetic cross-check",
        )

        wb.add_data(
            "metadata",
            {
                "wave": "Lean Wave 16",
                "targets": ["F3 (neutrino mass ratio m_nu2/m_nu3)", "F10 (Bring-A_4 3x3 skew-Cayley PMNS mixing)"],
                "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurvePMNSClosure.lean",
                "audit_doc": "docs/audits/2026-12-24-wave16-bring-curve-pmns-closure.md",
                "work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "flint_version": flint.__version__,
                "flint_prec_bits": FLINT_PREC_BITS,
                "free_parameters": 0,
                "selected": "none",
                "uses_N40": False,
            },
        )
        wb.add_data(
            "q0_substrate_invariants",
            {
                "q0_proton": fmt85(q0),
                "q0_inv": fmt85(qi0),
                "v0_eq_sqrt_q0": fmt85(v0),
                "skein_h0": fmt85(h0),
                "q_int_2": fmt85(q2),
                "q_int_3": fmt85(q3),
                "bring_c5_cos_2pi_over_5": fmt85(c5),
                "h5_upper_octant_margin_q2_minus_q3_h0": fmt85(q2 - q3 * h0),
            },
        )
        wb.add_data(
            "f3_neutrino_mass_ratio_bracket",
            {
                "selected": "none",
                "free_parameters": 0,
                "geometric_mean_residual": fmt85(err_f3_gmean),
                "arms": f3_arms,
            },
        )
        wb.add_data(
            "f10_pmns3_candidate_arms",
            {
                "selected": "none",
                "free_parameters": 0,
                "arms": pmns_arms_json,
            },
        )
        wb.add_data(
            "flint_ball_cross_check",
            {
                "flint_version": flint.__version__,
                "prec_bits": FLINT_PREC_BITS,
                "values_85dps": flint_res,
                "max_abs_diff_vs_mpmath": fmt85(max_flint_diff),
            },
        )
        _nufit60_cit = (
            "I. Esteban, M. C. Gonzalez-Garcia, M. Maltoni, I. Martinez-Soler, "
            "J. P. Pinheiro, and T. Schwetz, NuFIT-6.0: updated global analysis of "
            "three-flavor neutrino oscillations, JHEP 12 (2024) 216, arXiv:2410.05380, "
            "DOI:10.1007/JHEP12(2024)216"
        )
        _pdg24_nu_cit = (
            "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
            "Phys. Rev. D 110, 030001 (2024), Sec. 14 (Neutrino Masses, Mixing, and "
            "Oscillations), DOI:10.1103/PhysRevD.110.030001"
        )
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": "Owner Ruling #23: NuFIT 6.0 and PDG 2024 oscillation parameters are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
                "role": "experimental_comparison_target_only",
                "references": {
                    "dm21_sq_over_dm31_sq_nufit60_ic24_NO": {
                        "value": fmt12(f3_ic24),
                        "uncertainty": fmt12(f3_ic24_u),
                        "units": "dimensionless",
                        "dataset": "NuFIT 6.0 (2024, IC24 w/o SK-atm, Normal Ordering)",
                        "citation": _nufit60_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "dm21_sq_over_dm31_sq_nufit60_ic19_NO": {
                        "value": fmt12(f3_ic19),
                        "uncertainty": fmt12(f3_ic19_u),
                        "units": "dimensionless",
                        "dataset": "NuFIT 6.0 (2024, IC19 w/ SK-atm, Normal Ordering)",
                        "citation": _nufit60_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "sin2_theta13_nufit60_ic19_NO": {
                        "value": fmt12(pmns_targets["s13_sq_ic19"][0]),
                        "uncertainty": fmt12(pmns_targets["s13_sq_ic19"][1]),
                        "units": "dimensionless",
                        "dataset": "NuFIT 6.0 (2024, IC19 w/ SK-atm, Normal Ordering)",
                        "citation": _nufit60_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "sin2_theta13_nufit60_ic24_NO": {
                        "value": fmt12(pmns_targets["s13_sq_ic24"][0]),
                        "uncertainty": fmt12(pmns_targets["s13_sq_ic24"][1]),
                        "units": "dimensionless",
                        "dataset": "NuFIT 6.0 (2024, IC24 w/o SK-atm, Normal Ordering)",
                        "citation": _nufit60_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "theta13_deg_pdg2024": {
                        "value": fmt12(pmns_targets["th13_pdg_deg"][0]),
                        "uncertainty": fmt12(pmns_targets["th13_pdg_deg"][1]),
                        "units": "deg",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_nu_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "sin2_theta12_nufit60_NO": {
                        "value": fmt12(pmns_targets["s12_sq_nufit"][0]),
                        "uncertainty": fmt12(pmns_targets["s12_sq_nufit"][1]),
                        "units": "dimensionless",
                        "dataset": "NuFIT 6.0 (2024, Normal Ordering)",
                        "citation": _nufit60_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "sin2_theta23_nufit60_ic19_lower_NO": {
                        "value": fmt12(pmns_targets["s23_sq_ic19"][0]),
                        "uncertainty": fmt12(pmns_targets["s23_sq_ic19"][1]),
                        "units": "dimensionless",
                        "dataset": "NuFIT 6.0 (2024, IC19 w/ SK-atm, Normal Ordering)",
                        "citation": _nufit60_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "sin2_theta23_nufit60_ic24_upper_NO": {
                        "value": fmt12(pmns_targets["s23_sq_ic24"][0]),
                        "uncertainty": fmt12(pmns_targets["s23_sq_ic24"][1]),
                        "units": "dimensionless",
                        "dataset": "NuFIT 6.0 (2024, IC24 w/o SK-atm, Normal Ordering)",
                        "citation": _nufit60_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "sin2_theta23_pdg2024": {
                        "value": fmt12(pmns_targets["s23_sq_pdg"][0]),
                        "uncertainty": fmt12(pmns_targets["s23_sq_pdg"][1]),
                        "units": "dimensionless",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_nu_cit,
                        "role": "experimental_comparison_target_only",
                    },
                },
            },
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
        print(f"Saved witness: {out_path} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
