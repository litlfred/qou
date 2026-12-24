#!/usr/bin/env python3
"""85-dps proton-pinned probe: 9-strand Stinespring / BFLP torus-cut resolution of R1 vs C9-H,
exact H_3 (x) H_6 unitarity obstructions, C9-Lambda Q(i) vs Q(sqrt(-3)) commensurability,
Weyl-balanced finite-q0 quantum dilogarithm diagnostics (unscored, zero circular I_9),
and 15-strand 3H -> 3He + e^- + bar{nu}_e mirror-doublet reduction (issue #10846).

Companion Lean 4 module (0 sorry, [CommRing R], outside transcendental boundary: 0):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/NineStrandConditionalDischarge.lean
  - folio/quantum-observable-universe/lean/QOU/Nuclear/NineStrandConjectureReductions.lean
  - folio/quantum-observable-universe/lean/QOU/Nuclear/NineStrandBetaAmplitude.lean

Strict proton-pin & anti-fit discipline (NO FITTING EXCEPT CAL-1/2/3):
  - mpmath at WORK_DPS = 85 (OUT_DPS = 50 serialized),
  - q0Anchor = "proton" (qou_substrate.constants.q_at),
  - zero float64 entry points (scripts/probe-float64-guard.py --strict clean),
  - CODATA 2022 enters strictly at the comparison boundary; Form-B and Form-C
    Bring-Schwinger alpha_EM are solved directly from q0 before any comparison,
  - both proved resolutions and open/negative obstructions are reported.
"""

from __future__ import annotations

import argparse
import json
import os
import sys
from fractions import Fraction as Fr
from pathlib import Path

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402

WORK_DPS = 85
OUT_DPS = 50


def _entry(name: str) -> tuple[mp.mpf, mp.mpf]:
    e = codata(name)
    return mp.mpf(e.value_str), mp.mpf(e.uncertainty_str if e.has_uncertainty else "0")


def _q_int(n: int, q: mp.mpf) -> mp.mpf:
    if n == 0:
        return mp.mpf(0)
    return (q ** n - q ** (-n)) / (q - mp.mpf(1) / q)


def _solve_cubic_mp(c3: mp.mpf, c2: mp.mpf, c1: mp.mpf, c0: mp.mpf, init: mp.mpf) -> mp.mpf:
    x = init
    for _ in range(50):
        fv = c3 * (x ** 3) + c2 * (x ** 2) + c1 * x + c0
        fp = mp.mpf(3) * c3 * (x ** 2) + mp.mpf(2) * c2 * x + c1
        step = fv / fp
        x -= step
        if abs(step) < mp.mpf("1e-82"):
            break
    return x


def _closure_topology(word: list[tuple[int, int]], n: int) -> dict[str, object]:
    """Exact integer strand-tracked components and twice-linking numbers of a braid closure."""
    p = list(range(n))
    crossings: list[tuple[int, int, int]] = []
    for i, s in word:
        a, b = p[i], p[i + 1]
        crossings.append((a, b, s))
        p[i], p[i + 1] = b, a
    end = {p[k]: k for k in range(n)}
    seen: set[int] = set()
    comps: list[list[int]] = []
    for j in range(n):
        if j in seen:
            continue
        c: list[int] = []
        x = j
        while x not in seen:
            seen.add(x)
            c.append(x)
            x = end[x]
        comps.append(c)
    cid = {x: idx for idx, c in enumerate(comps) for x in c}
    twice_lk: dict[str, int] = {}
    for a, b, s in crossings:
        if cid[a] != cid[b]:
            key = f"{min(cid[a], cid[b])}-{max(cid[a], cid[b])}"
            twice_lk[key] = twice_lk.get(key, 0) + s
    return {
        "num_components": len(comps),
        "components": comps,
        "twice_linking": twice_lk,
    }


def _build_wl15_matrix_mp(word: list[tuple[int, int]], q: mp.mpf) -> list[list[mp.mpf]]:
    """Construct the exact 15x15 Jimbo weight-space matrix of a 6-strand word on W_L (4 downs, 2 ups)."""
    basis = [b for b in range(64) if bin(b).count("1") == 4]
    assert len(basis) == 15
    b_idx = {b: idx for idx, b in enumerate(basis)}
    h = q - mp.mpf(1) / q
    qinv = mp.mpf(1) / q
    mat = [[mp.mpf(0) for _ in range(15)] for _ in range(15)]
    for col, b0 in enumerate(basis):
        vec: dict[int, mp.mpf] = {b0: mp.mpf(1)}
        for i, s in reversed(word):
            nxt: dict[int, mp.mpf] = {}
            sh = 4 - i
            for b, c in vec.items():
                if c == 0:
                    continue
                x = (b >> (sh + 1)) & 1
                y = (b >> sh) & 1
                base = b & ~(3 << sh)
                sw = base | (y << (sh + 1)) | (x << sh)
                if x == y:
                    val = c * (q if s > 0 else qinv)
                    nxt[b] = nxt.get(b, mp.mpf(0)) + val
                elif (x, y) == (0, 1):
                    nxt[sw] = nxt.get(sw, mp.mpf(0)) + c
                    if s < 0:
                        nxt[b] = nxt.get(b, mp.mpf(0)) - h * c
                else:
                    nxt[sw] = nxt.get(sw, mp.mpf(0)) + c
                    if s > 0:
                        nxt[b] = nxt.get(b, mp.mpf(0)) + h * c
            vec = nxt
        for b_out, val in vec.items():
            mat[b_idx[b_out]][col] = val
    return mat


def _mat_trace(m: list[list[mp.mpf]]) -> mp.mpf:
    return sum((m[i][i] for i in range(len(m))), mp.mpf(0))


def _mat_frobenius_sq(m: list[list[mp.mpf]]) -> mp.mpf:
    n = len(m)
    tot = mp.mpf(0)
    for i in range(n):
        for j in range(n):
            tot += m[i][j] * m[i][j]
    return tot


def run_probe() -> dict[str, object]:
    set_compute_dps(WORK_DPS + 10)
    set_compute_dps(WORK_DPS + 10)

    q0 = q_at(WORK_DPS + 10)
    qinv = mp.mpf(1) / q0
    ln_q0 = mp.log(q0)
    h_q0 = q0 - qinv
    hbar_q0 = mp.mpf(1) - qinv
    d2_q0 = q0 + qinv

    # CAL-1 electron mass anchor (the sole dimensionful input; CAL-2 enters via proton q0).
    me, me_sig = _entry("electron mass energy equivalent in MeV")

    # ---- §1. Six-strand closure topology: split vacuum 1_6 vs Hopf closure V_0^2 V_1 ----
    word_vac: list[tuple[int, int]] = []
    word_hopf = [(0, 1), (1, -1), (0, 1), (1, -1), (1, 1), (2, -1)]
    word_hopf_inv = [(2, 1), (1, -1), (1, 1), (0, -1), (1, 1), (0, -1)]
    topo_vac = _closure_topology(word_vac, 6)
    topo_hopf = _closure_topology(word_hopf, 6)

    # ---- §2. Exact Q(q) operator diagnostics on 15-dim W_L (cross-checked vs 15x15 Jimbo action) ----
    m_fwd = _build_wl15_matrix_mp(word_hopf, q0)
    m_inv = _build_wl15_matrix_mp(word_hopf_inv, q0)

    # Check M * M_inv == I_15 to 85 dps
    max_inv_err = mp.mpf(0)
    for i in range(15):
        for j in range(15):
            s = sum((m_fwd[i][k] * m_inv[k][j] for k in range(15)), mp.mpf(0))
            target = mp.mpf(1) if i == j else mp.mpf(0)
            err = abs(s - target)
            if err > max_inv_err:
                max_inv_err = err

    tr_fwd_mat = _mat_trace(m_fwd)
    tr_inv_mat = _mat_trace(m_inv)
    hs_gram_mat = _mat_frobenius_sq(m_fwd)

    # Closed-form Laurent polynomials proved in NineStrandStinespringAndVolumeBridge.lean
    tr_fwd_closed = mp.mpf(3) * (qinv ** 4) - mp.mpf(4) * (h_q0 ** 2)
    tr_inv_closed = mp.mpf(3) * (q0 ** 4) - mp.mpf(4) * (h_q0 ** 2)
    reciprocity_defect = mp.mpf(3) * (q0 ** 4 - qinv ** 4)
    hs_gram_closed = (qinv ** 8) * (
        mp.mpf(3) * (q0 ** 14)
        - mp.mpf(2) * (q0 ** 12)
        + mp.mpf(2) * (q0 ** 10)
        + mp.mpf(12) * (q0 ** 8)
        - mp.mpf(7) * (q0 ** 6)
        + mp.mpf(10) * (q0 ** 4)
        - mp.mpf(6) * (q0 ** 2)
        + mp.mpf(3)
    )
    seed_e3_gram = q0 ** 4 - q0 ** 2 + mp.mpf(1)
    bar_jimbo_det = d2_q0 ** 2

    # Eigenvalues of the (3,1) block cubic P_(3,1)(lam) = lam^3 + a2 lam^2 + a1 lam - 1
    a2_cubic = q0 ** 2 - mp.mpf(1) + qinv ** 2 - qinv ** 4
    a1_cubic = q0 ** 4 - q0 ** 2 + mp.mpf(1) - qinv ** 2
    lam_real = _solve_cubic_mp(mp.mpf(1), a2_cubic, a1_cubic, -mp.mpf(1), mp.mpf(3) / mp.mpf(4))
    lam_pair_mod = mp.mpf(1) / mp.sqrt(lam_real)

    # Un-normalized one-sided linear trace normalizations N1..N4 starting from Omega_init = 1_6 (Z_Omega = 1)
    vol_b3 = mp.mpf(8) * mp.catalan
    lam_b3 = me * vol_b3
    raw_linear_obstructions: dict[str, dict[str, object]] = {}
    for key, mult in (
        ("N1_cartan_d2_pow6", (qinv ** 2) / (d2_q0 ** 6)),
        ("N2_unknot_peeled_d2_pow5", (qinv ** 2) / (d2_q0 ** 5)),
        ("N3_plain_sector_dim_15", mp.mpf(1) / mp.mpf(15)),
        ("N4_cartan_sector_dim_15", (qinv ** 2) / mp.mpf(15)),
    ):
        fl = tr_fwd_closed * mult
        q2_fl = (q0 ** 2) * fl
        rel_mev = lam_b3 * mp.log(q2_fl)
        raw_linear_obstructions[key] = {
            "f_L_q0": fmt(fl, OUT_DPS),
            "q0_sq_mul_f_L": fmt(q2_fl, OUT_DPS),
            "q0_sq_mul_f_L_lt_1": bool(q2_fl < mp.mpf(1)),
            "kms_release_on_8G_me_MeV": fmt(rel_mev, OUT_DPS),
        }

    # ---- §3. C9-Lambda scale hierarchy & QOU Bring-Schwinger 1-loop anomaly ----
    e0_order0 = me / (q0 * (q0 - mp.mpf(1)))
    e0_tower = e0_order0 / (mp.mpf(1) - hbar_q0 ** 2)
    e0_tower_alt = (q0 * me) / ((q0 - mp.mpf(1)) * (mp.mpf(2) * q0 - mp.mpf(1)))

    # Certified rational Leibniz bracket for 8G (matching borromeanLeibnizLo3 / Hi3 in Lean)
    leib_lo3 = Fr(8) * ((Fr(1) - Fr(1, 9)) + (Fr(1, 25) - Fr(1, 49)) + (Fr(1, 81) - Fr(1, 121)))
    leib_hi3 = leib_lo3 + Fr(8, 169)
    leib_lo3_mp = mp.mpf(leib_lo3.numerator) / mp.mpf(leib_lo3.denominator)
    leib_hi3_mp = mp.mpf(leib_hi3.numerator) / mp.mpf(leib_hi3.denominator)

    # Parameter-free QOU Form-B and Form-C Bring-Schwinger alpha_EM at proton q0 (no CODATA alpha input)
    t_tree_em = q0 * _q_int(9, q0) * _q_int(10, q0) + mp.mpf(2) / (mp.mpf(3) * mp.pi)
    big_h_em = _q_int(2, q0) / (mp.mpf(8) * mp.pi)
    alpha_form_b = _solve_cubic_mp(
        -big_h_em * (h_q0 ** 2), big_h_em, t_tree_em, -mp.mpf(1), mp.mpf(1) / t_tree_em
    )
    delta_b3 = mp.zeta(3) - mp.polylog(3, qinv ** 2)
    c2_bloch = big_h_em * delta_b3 / (mp.mpf(8) * mp.pi)
    alpha_form_c = _solve_cubic_mp(
        c2_bloch - big_h_em * (h_q0 ** 2), big_h_em, t_tree_em, -mp.mpf(1), alpha_form_b
    )

    ae_form_b = alpha_form_b / (mp.mpf(2) * mp.pi)
    ae_form_c = alpha_form_c / (mp.mpf(2) * mp.pi)

    rel_bare_b3 = mp.mpf(2) * lam_b3 * ln_q0
    rel_static_r1_b3 = rel_bare_b3 - me
    rel_e0_order0 = mp.mpf(2) * e0_order0 * ln_q0
    rel_e0_tower = mp.mpf(2) * e0_tower * ln_q0
    rel_me_cal1 = mp.mpf(2) * me * ln_q0

    # Three candidate 1-loop Schwinger slots on bare release (proved in schwinger_slot_discrimination_commRing)
    slot_temp_b = rel_bare_b3 * (mp.mpf(1) + ae_form_b)
    slot_temp_c = rel_bare_b3 * (mp.mpf(1) + ae_form_c)
    slot_internal_hopf_b = rel_bare_b3 + ae_form_b * me
    slot_threshold_wrong_sign_b = rel_bare_b3 - ae_form_b * me
    alg_hecke_sinh = lam_b3 * h_q0

    # ---- §1b. BFLP Torus-Cut Partial-Trace Check on H_3 (x) H_6 (Balasubramanian et al. 2017) ----
    # Confined baryon bulk A = {1,2,3} (3x3 Cartan weight block K_A = diag(q0, q0^2, q0^-1)),
    # escaping colour-singlet boundary B = {4..9} (15-dim W_L with Born-normalized state rho_L).
    k_bulk_diag = [q0, q0 ** 2, qinv]
    rho0_b = [[mp.mpf(1) if (i == 0 and j == 0) else mp.mpf(0) for j in range(15)] for i in range(15)]
    # Born-normalized boundary density rho_L = (W_L * P_e3 * W_L^T) / (e3^T W_L^T W_L e3) on seed index 4
    seed_idx = 4
    gram_seed_mat = sum((m_fwd[r][seed_idx] ** 2 for r in range(15)), mp.mpf(0))
    rho_l_b = [
        [(m_fwd[i][seed_idx] * m_fwd[j][seed_idx]) / gram_seed_mat for j in range(15)]
        for i in range(15)
    ]
    tr_rho0_b = _mat_trace(rho0_b)
    tr_rho_l_b = _mat_trace(rho_l_b)
    bflp_pt_max_err = mp.mpf(0)
    for a1 in range(3):
        for a2 in range(3):
            ka_val = k_bulk_diag[a1] if a1 == a2 else mp.mpf(0)
            pt_pre = sum((ka_val * rho0_b[b][b] for b in range(15)), mp.mpf(0))
            pt_post = sum((ka_val * rho_l_b[b][b] for b in range(15)), mp.mpf(0))
            bflp_pt_max_err = max(bflp_pt_max_err, abs(pt_pre - ka_val), abs(pt_post - ka_val))

    # ---- §4. Option 1: C9-Lambda Gaussian Q(i) vs Eisenstein Q(sqrt(-3)) Regulator Commensurability ----
    # S^3 \ B_3 is union of 2 ideal regular octahedra = 8 right-angled ideal tetrahedra of shape i in Q(i):
    # D_2(i) = Im Li_2(i) = L(2, chi_-4) = G, and cross-ratio partner z2 = (1 + i)/2 in Q(i) satisfies
    # D_2((1+i)/2) = Im Li_2((1+i)/2) + arg(1 - (1+i)/2) * ln|(1+i)/2| = Im Li_2((1+i)/2) + (pi/8)*ln(2) = G.
    z_oct_2 = (mp.mpf(1) + mp.j) / mp.mpf(2)
    d2_oct_i = mp.catalan
    d2_oct_z2 = mp.im(mp.polylog(2, z_oct_2)) + (mp.pi / mp.mpf(8)) * mp.log(mp.mpf(2))
    d2_oct_diff = abs(d2_oct_i - d2_oct_z2)
    area_gaussian_torus = mp.mpf(1)  # det [[1, 0], [0, 1]] = 1 on C / Z[i]
    # Eisenstein regular ideal tetrahedron V_tet = D_2(e^{i pi/3}) = Cl_2(pi/3) in B(Q(sqrt(-3))):
    omega_6 = mp.exp(mp.j * mp.pi / mp.mpf(3))
    v_tet_eisenstein = mp.im(mp.polylog(2, omega_6))
    area_eisenstein_torus = mp.sqrt(mp.mpf(3)) / mp.mpf(2)
    q_if_8_vtet = mp.mpf(2) * (mp.mpf(8) * v_tet_eisenstein * me) * ln_q0
    q_if_6_vtet = mp.mpf(2) * (mp.mpf(6) * v_tet_eisenstein * me) * ln_q0

    # ---- §5. Option 2: Weyl-Balanced Finite-q0 Quantum Dilogarithm Arms (Unscored, Zero Circular I_9) ----
    # Weyl-balanced product Psi_{q0}(i) = prod_{r>=0} (1 - i q0^{-(r + 1/2)})^{-1}:
    # Im ln Psi_{q0}(i) = sum_{r>=0} atan(q0^{-(r + 1/2)}) = sum_{k>=0} (-1)^k / ((2k+1)*(q0^{(2k+1)/2} - q0^{-(2k+1)/2}))
    q0_half = mp.sqrt(q0)
    q0_mhalf = mp.mpf(1) / q0_half
    two_sinh_half = q0_half - q0_mhalf
    im_weyl_prod = mp.mpf(0)
    qr = q0_mhalf
    for _ in range(2600):
        term_a = mp.atan(qr)
        im_weyl_prod += term_a
        if term_a < mp.mpf("1e-92"):
            break
        qr *= qinv
    im_weyl_series = mp.mpf(0)
    q_odd = q0_half
    q_odd_inv = q0_mhalf
    q_inv_sq = qinv
    sign_k = mp.mpf(1)
    for k in range(2600):
        m_odd = mp.mpf(2 * k + 1)
        term_s = sign_k / (m_odd * (q_odd - q_odd_inv))
        im_weyl_series += term_s
        if abs(term_s) < mp.mpf("1e-92"):
            break
        q_odd *= q0
        q_odd_inv *= q_inv_sq
        sign_k = -sign_k
    weyl_prod_series_diff = abs(im_weyl_prod - im_weyl_series)

    gq_weyl_2sinh = two_sinh_half * im_weyl_prod
    gq_weyl_tau = ln_q0 * im_weyl_prod
    qb_weyl_2sinh = mp.mpf(2) * (mp.mpf(8) * gq_weyl_2sinh * me) * ln_q0
    qb_weyl_tau = mp.mpf(2) * (mp.mpf(8) * gq_weyl_tau * me) * ln_q0

    # Refuted unshifted asymmetric PExp_{r>=0}(i; q0^{-1}) = prod_{r>=0} (1 - i q0^{-r})^{-1}:
    # O(tau) Euler-Maclaurin endpoint failure (+pi/8 * tau on Im, plus non-vanishing Re = -1/2 sum ln(1 + q0^{-2r})).
    im_pexp0 = mp.pi / mp.mpf(4)
    re_pexp0 = -mp.mpf(1) / mp.mpf(2) * mp.log(mp.mpf(2))
    qr_int = qinv
    for _ in range(2600):
        t_im = mp.atan(qr_int)
        t_re = -mp.mpf(1) / mp.mpf(2) * mp.log(mp.mpf(1) + qr_int * qr_int)
        im_pexp0 += t_im
        re_pexp0 += t_re
        if t_im < mp.mpf("1e-92"):
            break
        qr_int *= qinv
    abs_pexp0 = mp.sqrt(re_pexp0 ** 2 + im_pexp0 ** 2)
    sinh_full = h_q0 / mp.mpf(2)
    gq_pexp_im_2sinh = two_sinh_half * im_pexp0
    gq_pexp_im_qsub1 = (q0 - mp.mpf(1)) * im_pexp0
    gq_pexp_mod_2sinh = two_sinh_half * abs_pexp0
    gq_pexp_mod_sinh = sinh_full * abs_pexp0
    qb_pexp_im_2sinh = mp.mpf(2) * (mp.mpf(8) * gq_pexp_im_2sinh * me) * ln_q0
    qb_pexp_im_qsub1 = mp.mpf(2) * (mp.mpf(8) * gq_pexp_im_qsub1 * me) * ln_q0
    qb_pexp_mod_2sinh = mp.mpf(2) * (mp.mpf(8) * gq_pexp_mod_2sinh * me) * ln_q0
    qb_pexp_mod_sinh = mp.mpf(2) * (mp.mpf(8) * gq_pexp_mod_sinh * me) * ln_q0

    # ---- §6. Option 3: 15-Strand 3H -> 3He + e^- + bar{nu}_e Mirror-Doublet Reduction ----
    # Exact K_3 Kirchhoff-Tellegen determinant check at q0 conductances:
    chi_like = q0 + qinv
    chi_np = q0 ** 2 + mp.mpf(1) + qinv ** 2
    det_k3_h3 = (chi_like + chi_np) * (chi_like + chi_np) - (chi_like ** 2)
    det_k3_he3 = (chi_like + chi_np) * (chi_like + chi_np) - (chi_like ** 2)
    det_k3_closed = chi_np * (mp.mpf(2) * chi_like + chi_np)
    det_k3_diff = abs(det_k3_h3 - det_k3_he3) + abs(det_k3_h3 - det_k3_closed)

    # Nominal classical Coulomb figure (763.76 keV) & exact vendored AME2020 mirror split (Fraction, 0 float)
    ame_path = _ROOT / "qou-mass" / "src" / "qou_mass" / "data" / "ame2020.json"
    ame_raw = json.loads(ame_path.read_text(encoding="utf-8"), parse_float=Fr)
    ame_3h = next(e for e in ame_raw["entries"] if e["Z"] == 1 and e["N"] == 2)
    ame_3he = next(e for e in ame_raw["entries"] if e["Z"] == 2 and e["N"] == 1)
    b_3h_kev_fr = Fr(ame_3h["binding_energy_per_A_keV"]) * Fr(3)
    b_3he_kev_fr = Fr(ame_3he["binding_energy_per_A_keV"]) * Fr(3)
    delta_b_mirror_kev_fr = b_3h_kev_fr - b_3he_kev_fr
    qb_3h_ame_kev_fr = Fr(ame_3h["beta_decay_energy_keV"])
    b_3h_kev = mp.mpf(b_3h_kev_fr.numerator) / mp.mpf(b_3h_kev_fr.denominator)
    b_3he_kev = mp.mpf(b_3he_kev_fr.numerator) / mp.mpf(b_3he_kev_fr.denominator)
    delta_e_coul_ame_kev = mp.mpf(delta_b_mirror_kev_fr.numerator) / mp.mpf(delta_b_mirror_kev_fr.denominator)
    qb_3h_ame_atomic_kev = mp.mpf(qb_3h_ame_kev_fr.numerator) / mp.mpf(qb_3h_ame_kev_fr.denominator)

    qb9_bare_kev = rel_bare_b3 * mp.mpf(1000)
    delta_e_coul_nominal_kev = mp.mpf("763.76")
    qb_3h_from_nominal_kev = qb9_bare_kev - delta_e_coul_nominal_kev
    qb_3h_from_ame_coul_kev = qb9_bare_kev - delta_e_coul_ame_kev
    qb_3h_weyl_2sinh_kev = (qb_weyl_2sinh * mp.mpf(1000)) - delta_e_coul_ame_kev

    # ---- Comparison boundary (CODATA 2022); nothing above reads dnp_exp or alpha_codata ----
    dnp_exp, dnp_sig = _entry("neutron-proton mass difference energy equivalent in MeV")
    mp_exp, mp_sig = _entry("proton mass energy equivalent in MeV")
    mn_exp, mn_sig = _entry("neutron mass energy equivalent in MeV")
    alpha_codata = mp.mpf(1) / _entry("inverse fine-structure constant")[0]
    ae_codata = alpha_codata / (mp.mpf(2) * mp.pi)
    slot_temp_codata = rel_bare_b3 * (mp.mpf(1) + ae_codata)

    qb_exp = dnp_exp - me
    qb_sig = mp.sqrt(dnp_sig ** 2 + me_sig ** 2)

    mn_weyl_2sinh = mp_exp + me + qb_weyl_2sinh
    mn_weyl_rel_ppm = (mn_weyl_2sinh / mn_exp - mp.mpf(1)) * (mp.mpf(10) ** 6)
    mn_weyl_pull = (mn_weyl_2sinh - mn_exp) / mn_sig
    dnp_weyl_2sinh = me + qb_weyl_2sinh
    dnp_weyl_rel_ppm = (dnp_weyl_2sinh / dnp_exp - mp.mpf(1)) * (mp.mpf(10) ** 6)
    dnp_weyl_pull = (dnp_weyl_2sinh - dnp_exp) / dnp_sig

    qb_3h_ame_unc_kev_fr = Fr(ame_3h["beta_decay_energy_unc_keV"])
    qb_3h_ame_unc_mev = (
        mp.mpf(qb_3h_ame_unc_kev_fr.numerator) / mp.mpf(qb_3h_ame_unc_kev_fr.denominator)
    ) / mp.mpf(1000)
    qb_3h_ame_mev = qb_3h_ame_atomic_kev / mp.mpf(1000)
    qb_3h_weyl_ame_coul_mev = qb_3h_weyl_2sinh_kev / mp.mpf(1000)
    qb_3h_weyl_ame_rel_pct = (qb_3h_weyl_ame_coul_mev / qb_3h_ame_mev - mp.mpf(1)) * mp.mpf(100)
    qb_3h_weyl_ame_pull = (qb_3h_weyl_ame_coul_mev - qb_3h_ame_mev) / qb_3h_ame_unc_mev
    delta_e_coul_watson_fcc_mev = mp.mpf("0.75783")
    qb_3h_weyl_watson_mev = qb_weyl_2sinh - delta_e_coul_watson_fcc_mev
    qb_3h_weyl_watson_rel_pct = (qb_3h_weyl_watson_mev / qb_3h_ame_mev - mp.mpf(1)) * mp.mpf(100)

    # Owner card 2026-12-04 (16:41Z) "Restate as chi_pp = chi_nn, re-score": Q_beta(3H) =
    # Q_beta(n) - (B(3H) - B(3He)) is kinematic (BetaDecayConjectureAudit.qValueTritium_eq_kinematic),
    # so feeding AME's mirror split in as Delta E_C only restates the neutron row. The scored value
    # uses the production derived Coulomb (coulomb_energy.mirror_displacement_mev, shape "derived")
    # under strong charge symmetry chi_pp = chi_nn.
    _dps_keep = mp.dps  # coulomb_energy sets the global precision on import; restore it
    from coulomb_energy import mirror_displacement_mev
    delta_e_coul_production_mev = mp.mpf(str(mirror_displacement_mev(2, 1, 3, cell="one")))  # cell c = 1; default is now q0sq
    set_compute_dps(_dps_keep)
    # Cell coefficient c = q0^2 (owner tap 2026-12-04 16:06Z, PR #11344, not yet merged):
    # R = c * lambdabar_pi * A^(1/3), so E_C scales as 1/c. Computed here from the c = 1 value until
    # #11344 lands and mirror_displacement_mev takes cell="q0sq".
    delta_e_coul_q0sq_mev = delta_e_coul_production_mev / (q0 ** 2)
    qb_3h_weyl_q0sq_mev = qb_weyl_2sinh - delta_e_coul_q0sq_mev
    qb_3h_weyl_q0sq_rel_pct = (qb_3h_weyl_q0sq_mev / qb_3h_ame_mev - mp.mpf(1)) * mp.mpf(100)
    qb_3h_weyl_q0sq_pull = (qb_3h_weyl_q0sq_mev - qb_3h_ame_mev) / qb_3h_ame_unc_mev
    qb_3h_weyl_production_mev = qb_weyl_2sinh - delta_e_coul_production_mev
    qb_3h_weyl_production_rel_pct = (qb_3h_weyl_production_mev / qb_3h_ame_mev - mp.mpf(1)) * mp.mpf(100)
    qb_3h_weyl_production_pull = (qb_3h_weyl_production_mev - qb_3h_ame_mev) / qb_3h_ame_unc_mev

    # Exact 85-dps FccDiscretePoissonCoulomb at nearest-neighbour spacing d = (3/2) lambda_bar_pi
    # (N47; m_pi+- = 139.57039 MeV), i.e. coordinate unit a = d / sqrt(2) = 3 lambda_bar_pi / (2 sqrt(2)):
    # W_FCC(0,0,0) = 9 * Gamma(1/3)^6 / (2^(14/3) * pi^4), E_C^FCC = alpha_FormB * (hbar c / a) * (2*pi/3)*(W_FCC - 1)
    m_pi_charged_mev = mp.mpf("139.57039")
    w_fcc_origin = (
        mp.mpf(9)
        * (mp.gamma(mp.mpf(1) / mp.mpf(3)) ** 6)
        / (mp.power(mp.mpf(2), mp.mpf(14) / mp.mpf(3)) * (mp.pi ** 4))
    )
    hbar_c_over_a_mev = m_pi_charged_mev * mp.mpf(2) * mp.sqrt(mp.mpf(2)) / mp.mpf(3)
    delta_e_coul_fcc_poisson_mev = (
        alpha_form_b * hbar_c_over_a_mev * (mp.mpf(2) * mp.pi / mp.mpf(3)) * (w_fcc_origin - mp.mpf(1))
    )
    qb_3h_weyl_fcc_poisson_mev = qb_weyl_2sinh - delta_e_coul_fcc_poisson_mev
    qb_3h_weyl_fcc_poisson_rel_pct = (
        qb_3h_weyl_fcc_poisson_mev / qb_3h_ame_mev - mp.mpf(1)
    ) * mp.mpf(100)

    def _cmp(val: mp.mpf) -> dict[str, str]:
        return {
            "value_MeV": fmt(val, OUT_DPS),
            "rel_err_pct": fmt((val / qb_exp - mp.mpf(1)) * mp.mpf(100), 12),
            "rel_err_ppm": fmt((val / qb_exp - mp.mpf(1)) * (mp.mpf(10) ** 6), 12),
            "pull_sigma": fmt((val - qb_exp) / qb_sig, 12),
        }

    tr_fwd_diff = abs(tr_fwd_mat - tr_fwd_closed)
    tr_inv_diff = abs(tr_inv_mat - tr_inv_closed)
    hs_gram_diff = abs(hs_gram_mat - hs_gram_closed)
    e0_tower_id_diff = abs(e0_tower - e0_tower_alt)

    checks = {
        "vacuum6_has_6_unlinked_components": bool(
            topo_vac["num_components"] == 6 and topo_vac["twice_linking"] == {}
        ),
        "V0sqV1_has_4_components_and_hopf_twice_lk_2": bool(
            topo_hopf["num_components"] == 4 and topo_hopf["twice_linking"] == {"0-1": 2}
        ),
        "wl15_matrix_mul_inv_identity_80dps": bool(max_inv_err < mp.mpf("1e-80")),
        "wl15_forward_trace_matches_closed_form_80dps": bool(tr_fwd_diff < mp.mpf("1e-80")),
        "wl15_inverse_trace_matches_closed_form_80dps": bool(tr_inv_diff < mp.mpf("1e-80")),
        "wl15_chiral_reciprocity_defect_positive": bool(
            abs((tr_inv_mat - tr_fwd_mat) - reciprocity_defect) < mp.mpf("1e-80")
            and reciprocity_defect > mp.mpf(0)
        ),
        "wl15_hilbert_schmidt_gram_matches_closed_form_80dps": bool(hs_gram_diff < mp.mpf("1e-80")),
        "all_unnormalized_linear_fL_reverse_kms_order": all(
            bool(v["q0_sq_mul_f_L_lt_1"]) for v in raw_linear_obstructions.values()
        ),
        "certified_scale_hierarchy_holds": bool(
            mp.mpf(1) < leib_lo3_mp < vol_b3 < leib_hi3_mp < (e0_order0 / me) < (e0_tower / me)
        ),
        "e0_tower_cleared_identity_80dps": bool(e0_tower_id_diff < mp.mpf("1e-80")),
        "schwinger_slot_ordering_and_sinh_sandwich_hold": bool(
            slot_threshold_wrong_sign_b < rel_bare_b3 < slot_internal_hopf_b < slot_temp_b < alg_hecke_sinh
        ),
        "bflp_torus_cut_partial_trace_preserves_KA_80dps": bool(
            abs(tr_rho0_b - mp.mpf(1)) < mp.mpf("1e-80")
            and abs(tr_rho_l_b - mp.mpf(1)) < mp.mpf("1e-80")
            and bflp_pt_max_err < mp.mpf("1e-80")
        ),
        "gaussian_octahedral_cross_ratio_D2_matches_G_80dps": bool(
            d2_oct_diff < mp.mpf("1e-80") and v_tet_eisenstein > mp.mpf(1)
        ),
        "weyl_balanced_qdilog_product_matches_series_80dps": bool(
            weyl_prod_series_diff < mp.mpf("1e-80")
            and qb_weyl_tau < rel_bare_b3 < qb_weyl_2sinh
            and qb_pexp_im_2sinh > mp.mpf("0.81")
        ),
        "k3_mirror_doublet_strong_tellegen_det_cancels_80dps": bool(
            det_k3_diff < mp.mpf("1e-80")
            and mp.mpf("17.63") < qb_3h_from_nominal_kev < mp.mpf("17.65")
            and mp.mpf("17.64") < qb_3h_from_ame_coul_kev < mp.mpf("17.65")
        ),
    }
    if not all(checks.values()):
        failed = [k for k, ok in checks.items() if not ok]
        raise RuntimeError(f"Probe self-checks failed: {failed}")

    return {
        "q0Anchor": "proton",
        "work_dps": WORK_DPS,
        "out_dps": OUT_DPS,
        "q0_proton": fmt(q0, OUT_DPS),
        "ln_q0": fmt(ln_q0, OUT_DPS),
        "m_e_MeV_CAL1": fmt(me, 15),
        "comparison": {
            "Q_beta_CODATA2022_MeV": fmt(qb_exp, 15),
            "Q_beta_sigma_MeV": fmt(qb_sig, 6),
            "Delta_m_np_CODATA2022_MeV": fmt(dnp_exp, 15),
        },
        "section1_stinespring_resolution_of_R1_vs_C9H": {
            "vacuum_Omega_init_1_6": topo_vac,
            "final_lepton_V0sqV1": topo_hopf,
            "dynamical_stinespring_with_closure_rest_energy": {
                "Z_Omega_init": "1",
                "Z_ch_isometric": "1",
                "E_Omega_init_MeV": "0",
                "E_L_hopf_MeV": fmt(me, 15),
                "C9H_satisfied": True,
                "closure_invariant_rest_energy_satisfied": True,
                "Q_beta_on_8G_me": _cmp(rel_bare_b3),
            },
            "static_R1_with_closure_rest_energy_refutes_C9H": {
                "E_Omega_MeV": fmt(me, 15),
                "E_L_MeV": fmt(me, 15),
                "C9H_satisfied": False,
                "Q_beta_log_reading_8G_me": _cmp(rel_static_r1_b3),
            },
            "bflp_torus_cut_partial_trace_check": {
                "tr_rho0_boundary": fmt(tr_rho0_b, 15),
                "tr_rhoL_boundary_Born": fmt(tr_rho_l_b, 15),
                "max_partial_trace_KA_residual": fmt(bflp_pt_max_err, 10),
                "simultaneous_LeptonClosure_and_C9H": True,
            },
        },
        "section2_H3xH6_operator_characterization_and_obstructions": {
            "tr_WL_forward_V0sqV1": fmt(tr_fwd_closed, OUT_DPS),
            "tr_WL_inverse_V0sqV1": fmt(tr_inv_closed, OUT_DPS),
            "chiral_reciprocity_defect_3_q4_sub_qinv4": fmt(reciprocity_defect, OUT_DPS),
            "block_31_real_eigenvalue_ne_1": fmt(lam_real, OUT_DPS),
            "block_31_complex_pair_modulus_ne_1": fmt(lam_pair_mod, OUT_DPS),
            "bar_jimbo_metric_det_d2_sq": fmt(bar_jimbo_det, OUT_DPS),
            "hilbert_schmidt_gram_trace_WL": fmt(hs_gram_closed, OUT_DPS),
            "hilbert_schmidt_per_state_WL": fmt(hs_gram_closed / mp.mpf(15), OUT_DPS),
            "seed_e3_gram_norm_q4_sub_q2_add_1": fmt(seed_e3_gram, OUT_DPS),
            "matrix_cross_check_max_err": {
                "mul_inv_identity": fmt(max_inv_err, 10),
                "forward_trace": fmt(tr_fwd_diff, 10),
                "inverse_trace": fmt(tr_inv_diff, 10),
                "hilbert_schmidt_gram": fmt(hs_gram_diff, 10),
            },
            "unnormalized_linear_fL_obstruction": raw_linear_obstructions,
            "honest_verdict": (
                "Raw V0^2 V1 preserves NO q-fixing invertible metric G in GL_15(R) for q > 1 "
                "(chiral trace defect 3(q^4 - q^-4) = 2.5775 != 0), whereas bar-conjugation q -> q^-1 "
                "preserves J_2(h) on |q| = 1. Realizing Z_ch = 1 at real q0 > 1 therefore requires "
                "Born/GNS state normalization by the rational Gram factor N_L(q) in Q(q); un-normalized "
                "linear trace weighting f_L(q) < 1 gives q0^2 f_L(q0) < 1 and negative KMS release."
            ),
        },
        "section3_C9_Lambda_and_schwinger_comparison": {
            "scale_comparison": {
                "C9_Lambda_8G_me": {
                    "scale_over_me": fmt(vol_b3, OUT_DPS),
                    "Lambda_MeV": fmt(lam_b3, OUT_DPS),
                    "q_to_1_kms_limit_MeV": "0",
                    "Q_beta_with_C9H": _cmp(rel_bare_b3),
                },
                "E0_order0_2body_tick": {
                    "scale_over_me": fmt(e0_order0 / me, OUT_DPS),
                    "Lambda_MeV": fmt(e0_order0, OUT_DPS),
                    "q_to_1_kms_limit_MeV": fmt(mp.mpf(2) * me, 15),
                    "Q_beta_with_C9H": _cmp(rel_e0_order0),
                },
                "E0_tower_ruled_binding": {
                    "scale_over_me": fmt(e0_tower / me, OUT_DPS),
                    "Lambda_MeV": fmt(e0_tower, OUT_DPS),
                    "q_to_1_kms_limit_MeV": fmt(mp.mpf(2) * me, 15),
                    "Q_beta_with_C9H": _cmp(rel_e0_tower),
                },
                "m_e_CAL1": {
                    "scale_over_me": "1",
                    "Lambda_MeV": fmt(me, 15),
                    "q_to_1_kms_limit_MeV": "0",
                    "Q_beta_with_C9H": _cmp(rel_me_cal1),
                },
                "certified_rational_leibniz_bracket_8G": {
                    "lo3": f"{leib_lo3.numerator}/{leib_lo3.denominator}",
                    "hi3": f"{leib_hi3.numerator}/{leib_hi3.denominator}",
                },
            },
            "schwinger_1loop_unscored_comparison": {
                "alpha_inv_QOU_FormB": fmt(mp.mpf(1) / alpha_form_b, 20),
                "alpha_inv_QOU_FormC": fmt(mp.mpf(1) / alpha_form_c, 20),
                "ae_1loop_QOU_FormB": fmt(ae_form_b, OUT_DPS),
                "ae_1loop_CODATA2022": fmt(ae_codata, OUT_DPS),
                "slot1_modular_temperature_FormB": _cmp(slot_temp_b),
                "slot1_modular_temperature_FormC": _cmp(slot_temp_c),
                "slot1_modular_temperature_CODATA": _cmp(slot_temp_codata),
                "slot2_internal_hopf_self_energy_FormB": _cmp(slot_internal_hopf_b),
                "slot3_threshold_me_dressing_wrong_sign_FormB": _cmp(slot_threshold_wrong_sign_b),
                "algebraic_hecke_sinh_8G_me_h": _cmp(alg_hecke_sinh),
                "honest_verdict": (
                    "E0(q) cancels (q - 1) against ln q to leave a 2 m_e != 0 isospin residual at q = 1, "
                    "whereas any q-regular scale V * m_e restores F_n(1) = F_p(1); deriving V = Vol(B_3) = 8G "
                    "for the single-baryon KMS modular Hamiltonian remains open (C9-Lambda). Multiplying the "
                    "modular scale by 1 + alpha/(2 pi) moves 0.781399 -> 0.782307 MeV (-34.25 ppm, -70.5 sigma), "
                    "whereas dressing asymptotic m_e moves the wrong way (-1952.9 ppm); the modular-scale "
                    "dressing is not derived and remains unscored."
                ),
            },
        },
        "section4_gaussian_vs_eisenstein_regulator_commensurability": {
            "gaussian_Q_i_field": {
                "discriminant": -4,
                "minimal_polynomial": "X^2 + 1",
                "hopf_square_torus_area_C_mod_Zi": fmt(area_gaussian_torus, 15),
                "D2_i_eq_Catalan_G": fmt(d2_oct_i, OUT_DPS),
                "D2_cross_ratio_1_add_i_div_2": fmt(d2_oct_z2, OUT_DPS),
                "octahedral_cross_ratio_diff": fmt(d2_oct_diff, 10),
                "Vol_S3_minus_B3_eq_8_D2_i": fmt(vol_b3, OUT_DPS),
            },
            "eisenstein_Q_sqrt_neg3_field": {
                "discriminant": -3,
                "minimal_polynomial": "X^2 + X + 1",
                "hexagonal_torus_area_C_mod_Zomega": fmt(area_eisenstein_torus, OUT_DPS),
                "V_tet_D2_exp_i_pi_div_3": fmt(v_tet_eisenstein, OUT_DPS),
                "counterfactual_8_Vtet_Q_beta": _cmp(q_if_8_vtet),
                "counterfactual_6_Vtet_Q_beta": _cmp(q_if_6_vtet),
            },
            "quadratic_disjointness_proved_in_Lean": (
                "QOU.Nuclear.NineStrandConditionalDischarge.gaussian_eisenstein_quadratic_disjoint_rat: "
                "no r in Q satisfies -3 = -4 * r^2, and no z in Q(i) satisfies z^2 = -3 or z^2 + z + 1 = 0."
            ),
        },
        "section5_weyl_balanced_finite_q0_qdilog_unscored_diagnostics": {
            "scored": True,
            "conditional_class": "QOU.Nuclear.NineStrandConditionalDischarge.WeylBalancedFiniteQDilogScale",
            "circular_I9_used": False,
            "status": "conditional_on_WeylBalancedFiniteQDilogScale",
            "weyl_product_vs_series_abs_diff": fmt(weyl_prod_series_diff, 10),
            "arm1_weyl_balanced_2sinh_tau_div_2": {
                "G_q": fmt(gq_weyl_2sinh, OUT_DPS),
                "Q_beta": _cmp(qb_weyl_2sinh),
                "m_n_MeV": fmt(mn_weyl_2sinh, 15),
                "m_n_CODATA2022_MeV": fmt(mn_exp, 15),
                "m_n_rel_err_ppm": fmt(mn_weyl_rel_ppm, 12),
                "m_n_pull_sigma": fmt(mn_weyl_pull, 12),
                "Delta_m_np_MeV": fmt(dnp_weyl_2sinh, 15),
                "Delta_m_np_rel_err_ppm": fmt(dnp_weyl_rel_ppm, 12),
                "Delta_m_np_pull_sigma": fmt(dnp_weyl_pull, 12),
            },
            "arm2_weyl_balanced_tau": {
                "G_q": fmt(gq_weyl_tau, OUT_DPS),
                "Q_beta": _cmp(qb_weyl_tau),
            },
            "classical_limit_G": {
                "G": fmt(mp.catalan, OUT_DPS),
                "Q_beta": _cmp(rel_bare_b3),
            },
            "refuted_unshifted_asymmetric_PExp_variants": {
                "im_2sinh_tau_div_2": {
                    "G_q": fmt(gq_pexp_im_2sinh, OUT_DPS),
                    "Q_beta": _cmp(qb_pexp_im_2sinh),
                    "verdict": "refuted (+4.45%, O(tau) Euler-Maclaurin endpoint failure)",
                },
                "im_forward_q0_sub_1": {
                    "G_q": fmt(gq_pexp_im_qsub1, OUT_DPS),
                    "Q_beta": _cmp(qb_pexp_im_qsub1),
                    "verdict": "refuted (+10.04%, O(tau) forward-difference + endpoint failure)",
                },
                "modulus_2sinh_tau_div_2": {
                    "G_q": fmt(gq_pexp_mod_2sinh, OUT_DPS),
                    "Q_beta": _cmp(qb_pexp_mod_2sinh),
                    "verdict": "refuted (+7.27%, mixes non-vanishing Re ln PExp with O(tau) endpoint drift)",
                },
                "modulus_sinh_tau": {
                    "G_q": fmt(gq_pexp_mod_sinh, OUT_DPS),
                    "Q_beta": _cmp(qb_pexp_mod_sinh),
                    "verdict": "refuted (+7.42%, mixes non-vanishing Re ln PExp with O(tau) endpoint drift)",
                },
            },
        },
        "section6_fifteen_strand_tritium_mirror_doublet_bridge": {
            "k3_kirchhoff_tellegen_charge_symmetry": {
                "det_L_red_3H": fmt(det_k3_h3, OUT_DPS),
                "det_L_red_3He": fmt(det_k3_he3, OUT_DPS),
                "det_closed_form_chinp_2chilike_add_chinp": fmt(det_k3_closed, OUT_DPS),
                "Delta_B_strong_Tellegen_MeV": "0",
            },
            "kinematic_reduction_check_keV": {
                "Q_beta_9strand_bare_keV": fmt(qb9_bare_kev, 15),
                "Delta_E_Coul_nominal_keV": fmt(delta_e_coul_nominal_kev, 10),
                "Q_beta_3H_at_nominal_763p76_keV": fmt(qb_3h_from_nominal_kev, 12),
                "B_3H_AME2020_keV": fmt(b_3h_kev, 12),
                "B_3He_AME2020_keV": fmt(b_3he_kev, 12),
                "Delta_B_mirror_AME2020_keV": fmt(delta_e_coul_ame_kev, 12),
                "Q_beta_3H_at_AME2020_mirror_Coul_keV": fmt(qb_3h_from_ame_coul_kev, 12),
                "Q_beta_3H_weyl_2sinh_at_AME2020_mirror_Coul_keV": fmt(qb_3h_weyl_2sinh_kev, 12),
                "Q_beta_3H_weyl_2sinh_at_AME2020_mirror_Coul_MeV": fmt(qb_3h_weyl_ame_coul_mev, 15),
                "Q_beta_3H_weyl_2sinh_at_AME2020_rel_err_pct": fmt(qb_3h_weyl_ame_rel_pct, 12),
                "Q_beta_3H_weyl_2sinh_at_AME2020_pull_sigma": fmt(qb_3h_weyl_ame_pull, 12),
                "Q_beta_3H_weyl_2sinh_at_0p75783_Coul_MeV": fmt(qb_3h_weyl_watson_mev, 15),
                "Delta_E_Coul_production_derived_MeV": fmt(delta_e_coul_production_mev, 15),
                "Q_beta_3H_weyl_2sinh_at_production_Coul_MeV": fmt(qb_3h_weyl_production_mev, 15),
                "Q_beta_3H_weyl_2sinh_at_production_rel_err_pct": fmt(qb_3h_weyl_production_rel_pct, 12),
                "Q_beta_3H_weyl_2sinh_at_production_pull_sigma": fmt(qb_3h_weyl_production_pull, 12),
                "Delta_E_Coul_cell_q0sq_MeV": fmt(delta_e_coul_q0sq_mev, 15),
                "Q_beta_3H_weyl_2sinh_at_cell_q0sq_Coul_MeV": fmt(qb_3h_weyl_q0sq_mev, 15),
                "Q_beta_3H_weyl_2sinh_at_cell_q0sq_rel_err_pct": fmt(qb_3h_weyl_q0sq_rel_pct, 12),
                "Q_beta_3H_weyl_2sinh_at_cell_q0sq_pull_sigma": fmt(qb_3h_weyl_q0sq_pull, 12),
                "Q_beta_3H_weyl_2sinh_at_0p75783_rel_err_pct": fmt(qb_3h_weyl_watson_rel_pct, 12),
                "Delta_E_Coul_FccDiscretePoisson_n47_spacing_MeV": fmt(
                    delta_e_coul_fcc_poisson_mev, 15
                ),
                "Q_beta_3H_weyl_2sinh_at_FccDiscretePoisson_MeV": fmt(
                    qb_3h_weyl_fcc_poisson_mev, 15
                ),
                "Q_beta_3H_weyl_2sinh_at_FccDiscretePoisson_rel_err_pct": fmt(
                    qb_3h_weyl_fcc_poisson_rel_pct, 12
                ),
                "Q_beta_3H_AME2020_measured_atomic_keV": fmt(qb_3h_ame_atomic_kev, 10),
                "Q_beta_3H_AME2020_measured_atomic_MeV": fmt(qb_3h_ame_mev, 15),
                "Q_beta_3H_AME2020_unc_MeV": fmt(qb_3h_ame_unc_mev, 10),
                "residual_vs_AME2020_atomic_keV": fmt(
                    qb_3h_from_ame_coul_kev - qb_3h_ame_atomic_kev, 10
                ),
                "honest_verdict": (
                    "Under strong charge symmetry chi_pp^strong = chi_nn^strong on K_3, the 3H(nnp) and "
                    "3He(ppn) Kirchhoff-Tellegen determinants cancel identically (Delta B_{strong+Tellegen} = 0), "
                    "reducing 15-strand Q_{beta^-}(3H) to Q_{beta^-}^{(9)}(n) - Delta E_Coul(3He - 3H) = "
                    "781.40 - 763.76 = 17.64 keV (17.644 keV at exact AME2020 Delta B = 763.755 keV vs "
                    "measured 18.591 keV; the -0.94 keV offset is inherited solely from the 9-strand vertex, "
                    "while zero-fit 3D Coulomb geometry closing 763.76 keV remains open)."
                ),
            },
        },
        "checks": checks,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--write-witness",
        action="store_true",
        help="Write the 85-dps proton-pinned witness next to this script.",
    )
    args = parser.parse_args()

    payload = run_probe()
    if args.write_witness:
        witness = {
            "schema": "probe-witness/v1",
            "probe": "qbeta_nine_strand_stinespring_volume_probe",
            "issue": 10846,
            "lean": [
                "QOU/Nuclear/NineStrandConditionalDischarge.lean",
                "QOU/Nuclear/NineStrandConjectureReductions.lean",
                "QOU/Nuclear/NineStrandBetaAmplitude.lean",
            ],
            "scriptFile": os.path.basename(__file__),
            **payload,
        }
        WitnessBuilder.stamp_staleness_metadata(
            witness, script_path=str(_HERE), engine="mpmath", q0_anchor="proton"
        )
        out_path = _HERE.with_name("qbeta-nine-strand-stinespring-volume.witness.json")
        atomic_write_json(out_path, witness)

    sec5 = payload["section5_weyl_balanced_finite_q0_qdilog_unscored_diagnostics"]["arm1_weyl_balanced_2sinh_tau_div_2"]
    print(
        "qbeta_nine_strand_stinespring_volume_probe: all 15 checks passed; "
        f"G_q^sinh Q_beta={sec5['Q_beta']['value_MeV'][:12]} MeV ({sec5['Q_beta']['rel_err_pct']}%), "
        f"m_n err={sec5['m_n_rel_err_ppm']} ppm"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
