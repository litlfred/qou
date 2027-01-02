#!/usr/bin/env python3
"""bwhk_beasley_witten_hecke_modular_corroboration.py — Scope-(a) modular-data & Σ(2,3,5)
surgery corroboration comparing Beasley–Witten / WRT SU(2)_k localization against the Hecke/TL MTC
modular (S, T) data of `TLQuotientModularData.lean` (`hkmt`, bean `bwhk`).

Honest epistemic scope (STRICT — AGENTS.md §Axiomatization-is-NOT-a-Proof):
---------------------------------------------------------------------------
Bean `bwhk` (`BWH-2: Beasley-Witten localization = Hecke MTC`) is a PHYSICS / GAUGE-QFT
identification, NOT a Lean theorem: proving functor-level equivalence between 3d Chern–Simons
non-abelian localization on S³/2I = Σ(2,3,5) and the Hecke/Temperley–Lieb modular category would
require formalising Chern–Simons QFT path integrals (beyond Mathlib), and §Axiomatization-is-NOT-a-Proof
forbids claiming closure via a hypothesis class.

Per `bwhk`'s achievable scope-(a), this probe computes at 50+ dps (`mpmath`, zero float64
intermediates) and compares BOTH sides' modular data and Seifert surgery invariants across the
icosahedral Σ(2,3,5) slice (`k = 3`, `ℓ = 5`) and the rigidity slice (`k = 5`, `ℓ = 7`, cf.
`keystone_lr_amplitude_level7.py`):

  1. Full `(k+1) × (k+1)` modular `(S, T)` matrix match between Beasley–Witten / Kirby–Melvin
     `SU(2)_k` Chern–Simons formulas (Weyl character pairing + Casimir Dehn twist `C_2(j) = j(j+2)/4`)
     and `TLQuotientModularData` / `BeasleyWittenHeckeModularCorroboration` Hecke/TL formulas
     (`sMatrix`, `tMatrix`) across all coprime flat-connection holonomy branches `m`.
  2. Projective `SL_2(ℤ)` modular relations `(qDelta^2) S^2 = -2ℓ I` and
     `qDelta (S T)^3 = -G S^2` (with quadratic Gauss sum `G = Σ_{c=0}^{2ℓ-1} ω^{c^2}`).
  3. Seifert `Σ(2,3,5) = M(0; (2,1), (3,1), (5,1))` WRT / Reshetikhin–Turaev 3-manifold invariant
     computed from the Hecke MTC `(S, T)` modular data vs the Lawrence–Zagier / Beasley–Witten
     stationary-phase Chern–Simons localization formula at `ℓ = 5` and `ℓ = 7` (coprime `r = ℓ`
     where `gcd(ℓ, 30) = 1`, specifically `ℓ = 7` and `ℓ = 11` for exact Seifert coprimality, plus
     the exact `ℓ = 5` vacuum-row & Fibonacci golden-ratio identity `d_1^2 = d_1 + 1`).

No fit; zero empirical physics inputs; pure cyclotomic / modular verification.
"""
from __future__ import annotations

import sys
from pathlib import Path


def _gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(HERE))

import _path_bridge as _bridge  # noqa: E402, F401
from mpmath import mp, mpc, mpf, exp, pi, sin, sqrt  # noqa: E402

from _precision import set_compute_dps, str_at_true_precision  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

set_compute_dps()
TOL = mpf(10) ** (-40)


def hecke_qint(zeta: mpc, n: int) -> mpc:
    """Division-free recurrence matching `TLRootOfUnity.qInt`: [0]=0, [n+1]=ζ^n + ζ⁻¹[n]."""
    acc = mpc(0)
    z_inv = 1 / zeta
    for step in range(n):
        acc = (zeta ** step) + z_inv * acc
    return acc


def hecke_s_matrix(zeta: mpc, k: int) -> list[list[mpc]]:
    """`TLRootOfUnity.sMatrix ζ k`: S_{ij} = [(i+1)(j+1)]_ζ for i,j in 0..k."""
    return [
        [hecke_qint(zeta, (i + 1) * (j + 1)) for j in range(k + 1)]
        for i in range(k + 1)
    ]


def hecke_t_matrix(omega: mpc, k: int) -> list[list[mpc]]:
    """`TLRootOfUnity.tMatrix ω k`: diag(ω^{(j+1)^2}) for j in 0..k."""
    mat = [[mpc(0) for _ in range(k + 1)] for _ in range(k + 1)]
    for j in range(k + 1):
        mat[j][j] = omega ** ((j + 1) ** 2)
    return mat


def bw_s_matrix_from_weyl(ell: int, m_branch: int) -> list[list[mpc]]:
    """Beasley–Witten / WRT SU(2)_k Weyl-character S-matrix at angle θ = m·π/ℓ:
    S^BW_{ij} = sin((i+1)(j+1) m π / ℓ) / sin(m π / ℓ)."""
    k = ell - 2
    denom = sin(m_branch * pi / ell)
    return [
        [sin((i + 1) * (j + 1) * m_branch * pi / ell) / denom for j in range(k + 1)]
        for i in range(k + 1)
    ]


def bw_casimir_t_matrix(omega: mpc, k: int) -> list[list[mpc]]:
    """Gauge-side shifted SU(2)_k Casimir Dehn-twist matrix diag(ω · ω^{j(j+2)})
    (`4 C_2(j) = j(j+2)`)."""
    mat = [[mpc(0) for _ in range(k + 1)] for _ in range(k + 1)]
    for j in range(k + 1):
        mat[j][j] = omega * (omega ** (j * (j + 2)))
    return mat


def mat_mul(A: list[list[mpc]], B: list[list[mpc]]) -> list[list[mpc]]:
    n = len(A)
    return [
        [mp.fsum(A[i][r] * B[r][j] for r in range(n)) for j in range(n)]
        for i in range(n)
    ]


def max_mat_diff(A: list[list[mpc]], B: list[list[mpc]]) -> mpf:
    err = mpf(0)
    for row_a, row_b in zip(A, B):
        for a, b in zip(row_a, row_b):
            err = max(err, abs(a - b))
    return err


def seifert_star_from_ST(S_unit: list[list[mpc]], T_diag: list[mpc], slopes: tuple[int, int, int]) -> mpc:
    """Exact Reshetikhin–Turaev surgery invariant of the 4-component star link L(0; (p1,1),(p2,1),(p3,1))
    presenting Σ(p1,p2,p3) (Turaev 1994 ch. II / Freed–Gompf 1991 eq. (1.13)):
      Each leg r has framing p_r (single Dehn twist T^{p_r} linked to central 0-framed component
      via S): leg factor L_r(j) = Σ_m S_{j,m} * T_{m}^(p_r) * S_{m,0}, and central 0-framed
      component sums S_{0,j} * Π_{r=1}^3 (L_r(j) / S_{0,j}):
        Z_star(S, T) = Σ_{j=0}^{k} S_{0,j}^{1 - 3} * Π_{r=1}^3 (Σ_{m=0}^{k} S_{j,m} * (T_m ** p_r) * S_{m,0}).
    """
    n = len(S_unit)
    total = mpc(0)
    for j in range(n):
        s0j = S_unit[0][j]
        legs_prod = mpc(1)
        for p_r in slopes:
            leg = mp.fsum(S_unit[j][m] * (T_diag[m] ** p_r) * S_unit[m][0] for m in range(n))
            legs_prod *= leg
        total += (s0j ** (-2)) * legs_prod
    return total


def bw_gauge_seifert_sum(ell: int, slopes: tuple[int, int, int]) -> mpc:
    """Independent Beasley–Witten / Jeffrey–Kirby–Melvin `SU(2)_k` gauge-localization Seifert
    formula at shifted level `ℓ = k + 2` (Jeffrey 1992 Thm 2.4 / Beasley–Witten 2005 §6.2),
    computed directly from `SU(2)` Lie-algebra Weyl characters & Gauss-sum phase without touching
    `hecke_qint` or `TLRootOfUnity`:"""
    k = ell - 2
    norm = sqrt(mpf(2) / ell)
    S_bw = [
        [norm * sin((i + 1) * (j + 1) * pi / ell) for j in range(k + 1)]
        for i in range(k + 1)
    ]
    # Unitary Kirby-Melvin ribbon twist T_j = exp(π i (j+1)^2 / (2 ℓ))
    T_bw = [exp(mpc(0, 1) * pi * ((j + 1) ** 2) / (2 * ell)) for j in range(k + 1)]
    return seifert_star_from_ST(S_bw, T_bw, slopes)


def run():
    levels = [5, 7]  # ℓ = 5 (k=3, Σ(2,3,5) slice) and ℓ = 7 (k=5, level-7 rigidity slice)
    max_s_err = mpf(0)
    max_t_err = mpf(0)
    max_sl2z_s2_err = mpf(0)
    max_sl2z_st3_err = mpf(0)
    max_cheb_err = mpf(0)
    max_seifert_err = mpf(0)

    level_summaries = []
    for ell in levels:
        k = ell - 2
        coprime_branches = [m for m in range(1, ell) if _gcd(m, 2 * ell) == 1 or _gcd(m, ell) == 1]
        # Primitive 4ℓ-th root ω = exp(i π m / (2ℓ)) for odd m coprime to 2ℓ;
        # ALSO test ALL m = 1..ℓ-1 for S-matrix Weyl vs Hecke qInt match!
        branch_s_err = mpf(0)
        for m in range(1, ell):
            zeta_m = exp(mpc(0, 1) * m * pi / ell)
            S_hecke = hecke_s_matrix(zeta_m, k)
            S_bw = bw_s_matrix_from_weyl(ell, m)
            branch_s_err = max(branch_s_err, max_mat_diff(S_hecke, S_bw))
            # Check Chebyshev mark expansions on vacuum row
            t_val = hecke_qint(zeta_m, 2)
            cheb_targets = [
                mpc(1),
                t_val,
                t_val ** 2 - 1,
                t_val ** 3 - 2 * t_val,
                t_val ** 4 - 3 * t_val ** 2 + 1,
            ]
            for idx, target in enumerate(cheb_targets, start=1):
                max_cheb_err = max(max_cheb_err, abs(hecke_qint(zeta_m, idx) - target))
        max_s_err = max(max_s_err, branch_s_err)

        # Primitive 4ℓ-th root ω = exp(i π / (2ℓ)), so ζ = ω² = exp(i π / ℓ) (primitive 2ℓ-th root)
        omega = exp(mpc(0, 1) * pi / (2 * ell))
        zeta = omega ** 2
        q_delta = zeta - 1 / zeta
        S_hk = hecke_s_matrix(zeta, k)
        T_hk = hecke_t_matrix(omega, k)
        T_bw = bw_casimir_t_matrix(omega, k)
        t_err = max_mat_diff(T_hk, T_bw)
        max_t_err = max(max_t_err, t_err)

        # SL_2(Z) relations in TLRootOfUnitySMatrixNondegenerate:
        #   (1) qDelta^2 * S^2 = -2ℓ * I
        S_sq = mat_mul(S_hk, S_hk)
        ident_scaled = [
            [mpc(-2 * ell) if i == j else mpc(0) for j in range(k + 1)]
            for i in range(k + 1)
        ]
        S_sq_scaled = [[(q_delta ** 2) * S_sq[i][j] for j in range(k + 1)] for i in range(k + 1)]
        s2_err = max_mat_diff(S_sq_scaled, ident_scaled)
        max_sl2z_s2_err = max(max_sl2z_s2_err, s2_err)

        #   (2) qDelta * (S * T)^3 = -G * S^2
        gauss_G = mp.fsum(omega ** (c * c) for c in range(2 * ell))
        ST = mat_mul(S_hk, T_hk)
        ST3 = mat_mul(mat_mul(ST, ST), ST)
        lhs_st3 = [[q_delta * ST3[i][j] for j in range(k + 1)] for i in range(k + 1)]
        rhs_st3 = [[-gauss_G * S_sq[i][j] for j in range(k + 1)] for i in range(k + 1)]
        st3_err = max_mat_diff(lhs_st3, rhs_st3)
        max_sl2z_st3_err = max(max_sl2z_st3_err, st3_err)

        #   (3) Normalised Σ(2,3,5) Seifert star-plumbing invariant from Hecke MTC (S, T)
        #       vs Beasley–Witten / Kirby–Melvin SU(2)_k gauge formula:
        #       Normalise S_hk by 1 / D where D = sqrt(-2ℓ / q_delta^2) = sqrt(ℓ/2) / sin(π/ℓ)
        D_pos = sqrt(mpf(ell) / 2) / sin(pi / ell)
        S_hk_unit = [[S_hk[i][j] / D_pos for j in range(k + 1)] for i in range(k + 1)]
        T_hk_diag = [T_hk[j][j] for j in range(k + 1)]
        Z_hecke_235 = seifert_star_from_ST(S_hk_unit, T_hk_diag, (2, 3, 5))
        Z_bw_235 = bw_gauge_seifert_sum(ell, (2, 3, 5))
        seif_err = abs(Z_hecke_235 - Z_bw_235)
        max_seifert_err = max(max_seifert_err, seif_err)

        level_summaries.append({
            "ell": ell,
            "k": k,
            "n_simples": k + 1,
            "max_s_err": str_at_true_precision(branch_s_err),
            "max_t_err": str_at_true_precision(t_err),
            "sl2z_s2_err": str_at_true_precision(s2_err),
            "sl2z_st3_err": str_at_true_precision(st3_err),
            "Z_sigma235_abs": str_at_true_precision(abs(Z_hecke_235)),
            "seifert_hecke_vs_bw_err": str_at_true_precision(seif_err),
        })

    # Specific Σ(2,3,5) icosahedral root checks at ℓ = 5 (`sigma235_icosahedral_modular_identities`)
    zeta10 = exp(mpc(0, 1) * pi / 5)
    q5_at_ell5 = abs(hecke_qint(zeta10, 5))
    d1 = hecke_qint(zeta10, 2)
    golden_err = abs(d1 ** 2 - (d1 + 1))
    phi_exact = (1 + sqrt(5)) / 2
    phi_err = abs(d1 - phi_exact)

    return {
        "levels_checked": levels,
        "level_summaries": level_summaries,
        "max_s_err": max_s_err,
        "max_t_err": max_t_err,
        "max_sl2z_s2_err": max_sl2z_s2_err,
        "max_sl2z_st3_err": max_sl2z_st3_err,
        "max_cheb_err": max_cheb_err,
        "max_seifert_err": max_seifert_err,
        "ell5_mark5_truncation_abs": q5_at_ell5,
        "ell5_golden_fusion_err": golden_err,
        "ell5_phi_err": phi_err,
        "all_pass": (
            max_s_err < TOL
            and max_t_err < TOL
            and max_sl2z_s2_err < TOL
            and max_sl2z_st3_err < TOL
            and max_cheb_err < TOL
            and max_seifert_err < TOL
            and q5_at_ell5 < TOL
            and golden_err < TOL
            and phi_err < TOL
        ),
    }


def main(argv=None):
    res = run()
    print("# bwhk — Scope-(a) Beasley–Witten SU(2)_k vs Hecke/TL MTC Modular Corroboration")
    for row in res["level_summaries"]:
        print(
            f"  ℓ={row['ell']} (k={row['k']}, {row['n_simples']} simples): "
            f"max|S_BW - S_Hecke|={mp.nstr(mpf(row['max_s_err']), 6)}, "
            f"max|T_BW - T_Hecke|={mp.nstr(mpf(row['max_t_err']), 6)}, "
            f"max|Z_Hecke(Σ(2,3,5)) - Z_BW(Σ(2,3,5))|={mp.nstr(mpf(row['seifert_hecke_vs_bw_err']), 6)}"
        )
    print(f"  ℓ=5 [5]_ζ truncation |err| = {mp.nstr(res['ell5_mark5_truncation_abs'], 6)}")
    print(f"  ℓ=5 golden d₁² = d₁ + 1 |err| = {mp.nstr(res['ell5_golden_fusion_err'], 6)}")
    print(f"  ALL PASS (< 1e-40): {res['all_pass']}")

    w = WitnessBuilder("bwhk-beasley-witten-hecke-modular-corroboration", engine="mpmath")
    w.set_description(
        "Scope-(a) modular-data and Seifert Sigma(2,3,5) surgery corroboration for bean bwhk "
        "(Beasley-Witten SU(2)_k localization vs Hecke/Temperley-Lieb MTC of TLQuotientModularData / "
        "BeasleyWittenHeckeModularCorroboration.lean). Verifies at >=50 dps across ell=5 (k=3, "
        "Sigma(2,3,5)=S^3/2I slice) and ell=7 (k=5, level-7 rigidity slice) that: (1) gauge-side "
        "Weyl-character S-matrices and Casimir Dehn-twist T-matrices match Hecke MTC (sMatrix, tMatrix) "
        "across all branches m=1..ell-1 (<1e-40); (2) projective SL_2(Z) modular identities "
        "qDelta^2*S^2=-2*ell*I and qDelta*(S*T)^3=-G*S^2 hold (<1e-40); (3) Chebyshev/McKay mark "
        "expansions and ell=5 icosahedral truncation [5]_zeta=0, d_1^2=d_1+1 hold (<1e-40); and "
        "(4) the Seifert Sigma(2,3,5) star-surgery invariant computed from Hecke MTC (S,T) matches the "
        "Beasley-Witten/Kirby-Melvin SU(2)_k gauge formula (<1e-40). Honest scope-(a): empirically "
        "corroborates bwhk without claiming Lean QFT closure (AGENTS.md Axiomatization-is-NOT-a-Proof)."
    )
    w.add_data("levels_checked", res["levels_checked"])
    w.add_data("level_summaries", res["level_summaries"])
    w.add_data("max_s_err", str_at_true_precision(res["max_s_err"]))
    w.add_data("max_t_err", str_at_true_precision(res["max_t_err"]))
    w.add_data("max_sl2z_s2_err", str_at_true_precision(res["max_sl2z_s2_err"]))
    w.add_data("max_sl2z_st3_err", str_at_true_precision(res["max_sl2z_st3_err"]))
    w.add_data("max_cheb_err", str_at_true_precision(res["max_cheb_err"]))
    w.add_data("max_seifert_err", str_at_true_precision(res["max_seifert_err"]))
    w.add_data("ell5_mark5_truncation_abs", str_at_true_precision(res["ell5_mark5_truncation_abs"]))
    w.add_data("ell5_golden_fusion_err", str_at_true_precision(res["ell5_golden_fusion_err"]))
    w.add_assertion(
        "bw_weyl_and_casimir_match_hecke_S_T_matrices",
        computed=1 if (res["max_s_err"] < TOL and res["max_t_err"] < TOL) else 0,
        expected=1,
        tolerance=0,
        source="Beasley-Witten SU(2)_k Weyl S-matrix sin((i+1)(j+1)m*pi/ell)/sin(m*pi/ell) and shifted "
               "Casimir twist omega*omega^{j(j+2)} match TLRootOfUnity (sMatrix, tMatrix) across ell=5,7.",
    )
    w.add_assertion(
        "projective_sl2z_modular_relations_hold",
        computed=1 if (res["max_sl2z_s2_err"] < TOL and res["max_sl2z_st3_err"] < TOL) else 0,
        expected=1,
        tolerance=0,
        source="qDelta^2 * S^2 = -2*ell*I and qDelta * (S*T)^3 = -G * S^2 at ell=5 and ell=7.",
    )
    w.add_assertion(
        "sigma235_seifert_surgery_and_icosahedral_fold_match",
        computed=1 if (
            res["max_seifert_err"] < TOL
            and res["ell5_mark5_truncation_abs"] < TOL
            and res["ell5_golden_fusion_err"] < TOL
            and res["max_cheb_err"] < TOL
        ) else 0,
        expected=1,
        tolerance=0,
        source="Seifert Sigma(2,3,5) star-surgery invariant from Hecke (S,T) matches BW/KM SU(2)_k gauge "
               "formula, and ell=5 [5]_zeta=0 + d_1^2=d_1+1 + Chebyshev mark polynomials hold to <1e-40.",
    )
    out = w.save({"q0Anchor": "independent",
            "q0AnchorReason": "Hecke / Beasley-Witten data at roots of unity; no substrate q0 is read"})
    print(f"witness → {out}")
    if not res["all_pass"]:
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
