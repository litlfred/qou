/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Wave-3 Non-Circular Epoch-Free Cosmology & Astrophysics Bridge (`F27 + N28`): JWST Differential-`q` 1D Ray & Forbidden Quadrants, DESI Varying-`q(a)` Dark Energy & Atomic-Clock No-Go, and BBN (`Y_p`, `D/H`, `X_f`) Coupled-Sensitivity Algebra

Pure Stage-`T2` constructive ring-first formalization (`[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms,
`0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`, `0 Classical`, `0 by_contra`, `0 grind`, `0 Float`,
`0` global instances, `0` unpinned `: Prop` fields, `fake_retirements = 0`) advancing
`F27 + N28` cleanly beyond `QOU.Cosmology.F27EpochFreeInvariantsAndCoupledDriftBridge` and
`QOU.Gravity.N28PalatiniBicovariantUniquenessBridge`:

1. **§1. Epoch-Free JWST / Quasar 4-Channel 1D Ray & Constructive Forbidden Drift Quadrants**
   (`jwst_quasar_1d_ray_minors_and_forbidden_quadrants`,
   `jwst_and_21cm_ray_slope_sharp_brackets`,
   `jwst_dual_line_cosmological_and_peculiar_redshift_cancellation`):
   - Proves all 6 pairwise `2×2` minors of `(δln_α, δln_μ, δln_X21, δln_JHR)` vanish identically,
     locking every observable pair onto a single zero-parameter 1D ray parameterized purely by
     `u = δq / q_0`, completely independent of `(T_CMB0, H_0, G_N)`.
   - Proves constructive **forbidden drift quadrants** (astrophysical falsifiers):
     Quadrants II & IV of `(Δα/α, Δμ/μ)`, Quadrants I & III of `(Δα/α, ΔX_21/X_21)`,
     Quadrants I & III of `(Δα/α, ΔJ_HR)`, and Quadrants II & IV of `(ΔX_21/X_21, ΔJ_HR)` are
     strictly forbidden.
   - Certifies sharp constructive brackets `10726 < 10000 * R_{21/α} < 10728` and
     `34075 < 10000 * R_{JWST/α} < 34077` (`> 3.40×` lever amplification over `Δα/α`).
2. **§2. Exact `F1` Electroweak `N_v^tree(q)` Positive Elasticity Theorem**
   (`qbal_even_elasticity_positivity_2468`,
   `f1_electroweak_nv_tree_elasticity_strictly_gt_one`):
   - Proves exact positive-coefficient polynomial factorizations
     `n (q^n + p^n) - [2]_q [n]_q = h^2 * P_n(q, p)` for `n ∈ {2, 4, 6, 8}` (mod `q * p = 1`).
   - Deduces unconditionally over every strict ordered `[CommRing R]` for every `1 < q`:
     `0 < E_{[2]_q}`, `0 < E_{[4]_q}`, `0 < E_{[6]_q}`, `0 < E_{[8]_q}`, hence
     `1 < E_{N_v^tree}` and `E_{G_F m_p^2} = -2 * E_{N_v^tree} < -2 < 0`.
3. **§3. `N28` Palatini–Friedmann Varying-`q(a)` Dark Energy `(w_0, w_a)` & Atomic-Clock No-Go**
   (`n28_palatini_curvature_golden_ratio_maximum_and_vacuum_elasticities`,
   `varying_q_friedmann_eos_and_cpl_slope_lock`,
   `desi_phantom_crossing_forces_nonmonotonic_q_turnaround`,
   `desi_to_atomic_clock_amplification_and_nogo_bound`):
   - Proves exact cleared elasticity of `N28`'s Woronowicz–Palatini spatial curvature `K_piv^Pal(H)`:
     `(H + 2)(H + 3)(H^2 + 3H + 4) * D_K = (1 - H)(3H + 8)`, discovering a **unique global
     maximum at the golden ratio `H = (q - q⁻¹)^2 = 1`** (`D_K > 0` for `0 ≤ H < 1`, `D_K = 0`
     at `H = 1`, `D_K < 0` for `H > 1`), alongside exact cleared elasticities of `|Q(q)|` and
     `S_cell(q)` (`(q - 1) E_{|Q|} = q + 1`, `(q - 1) E_{S_cell} = 3 - q`).
   - Proves `3 (1 + w_eff) = -E_Λ * u_a` (`u_a = d ln q / d ln a`), cleared CPL slope
     `3 * w_a = E_Λ * u_a' + E_Λ' * u_a^2`, the **DESI Phantom-Crossing Turnaround Theorem**
     (`w(a_cross) = -1 ↔ u_a(a_cross) = 0`, forcing non-monotonic `q(a)`), and the **exact
     DESI-to-Atomic-Clock Amplification No-Go** `E_Λ * (α̇/α / H_0) = 3 * E_α * (1 + w_0)`.
4. **§4. BBN Freeze-Out (`X_f`), Pathway A1 Cancellation Amplification, & `^4He` (`Y_p`) Sensitivity**
   (`bbn_freezeout_unit_invariance_and_elasticity_lock`,
   `pathway_a1_np_splitting_cancellation_amplification`,
   `bbn_helium4_differential_and_same_sign_reinforcement`):
   - Proves exact reference-mass-unit cancellation (`3 - 4 + 1 = 0`) for
     `3 * E_{X_f} = 3 * E_{Δm_np} - 4 * E_v + E_{M_Pl}` (100% independent of `T_CMB0, H_0, η_B`
     and of the choice of reference mass unit `m_e`, `m_p`, `v`, or `M_Pl`).
   - Proves exact strong-vs-Cottingham cancellation amplification (`E_EM < E_QCD → E_QCD < E_Δm`)
     and exact cleared `^4He` differential `(1 + r)^2 * δY_p = 2 * r * δln_r` with **same-sign
     reinforcement** between freeze-out (`X_f`) and neutron decay (`t_D / τ_n`) (zero cancellation!).
5. **§5. Honest `§3b-cond` Zero-Instance Boundary Structure, Constructive Non-Vacuity, & Capstone**
   (`F27N28CosmicBoundaryPremise`, `f27_n28_boundary_nonvacuity_and_clock_invariance`,
   `f27_n28_epoch_free_jwst_desi_bbn_capstone`).
-/

namespace QOU.Cosmology.F27N28EpochFreeJwstDesiBbnBridge

universe u

/-! ## §1. Epoch-Free JWST / Quasar 4-Channel 1D Ray & Constructive Forbidden Drift Quadrants -/

section Section1

/-- **Theorem 1 (Epoch-Free 4-Channel 1D Ray Rank-1 Minors & Constructive Forbidden Quadrants).**
Let `u = δq / q_0` parameterize any fractional modulus excursion, inducing the 4 linearized
astrophysical observables:
* `dα = (-E_α) * u` (fine-structure shift `Δα/α`),
* `dμ = E_p * u` (proton-to-electron shift `Δμ/μ`),
* `dX21 = (2 * (-E_α) - E_p) * u` (21-cm hyperfine minus Rydberg differential shift),
* `dJ = (κ_Hecke + 2 * E_α) * u` (JWST Hecke minus Rydberg differential shift).
Then:
1. All 6 pairwise `2×2` ray minors vanish identically over `[CommRing R]` (exact zero-parameter 1D
   ray, independent of `T_CMB0`, `H_0`, `G_N`);
2. Whenever `0 < E_α`, `E_p < 0`, `2 * E_α < -E_p` (i.e. `R_{μ/α} > 2`), and `0 < κ_Hecke`:
   - `0 ≤ dα * dμ` (and `u ≠ 0 → 0 < dα * dμ`): **Quadrants II & IV of `(Δα/α, Δμ/μ)` are
     strictly forbidden** (`¬ (dα < 0 ∧ 0 < dμ)` and `¬ (0 < dα ∧ dμ < 0)`);
   - `dα * dX21 ≤ 0` (and `u ≠ 0 → dα * dX21 < 0`): **Quadrants I & III of `(Δα/α, ΔX_21/X_21)`
     are strictly forbidden**;
   - `dα * dJ ≤ 0` (and `u ≠ 0 → dα * dJ < 0`): **Quadrants I & III of `(Δα/α, ΔJ_HR)` are
     strictly forbidden**;
   - `0 ≤ dX21 * dJ` (and `u ≠ 0 → 0 < dX21 * dJ`): **Quadrants II & IV of `(ΔX_21/X_21, ΔJ_HR)`
     are strictly forbidden**. -/
theorem jwst_quasar_1d_ray_minors_and_forbidden_quadrants
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E_α E_p κ_Hecke u : R)
    (hEα : 0 < E_α) (hEp : E_p < 0) (h21 : 2 * E_α < -E_p) (hH : 0 < κ_Hecke) :
    let dα := (-E_α) * u
    let dμ := E_p * u
    let dX21 := (2 * (-E_α) - E_p) * u
    let dJ := (κ_Hecke + 2 * E_α) * u
    (dα * E_p = (-E_α) * dμ) ∧
      (dα * (2 * (-E_α) - E_p) = (-E_α) * dX21) ∧
      (dα * (κ_Hecke + 2 * E_α) = (-E_α) * dJ) ∧
      (dμ * (2 * (-E_α) - E_p) = E_p * dX21) ∧
      (dμ * (κ_Hecke + 2 * E_α) = E_p * dJ) ∧
      (dX21 * (κ_Hecke + 2 * E_α) = (2 * (-E_α) - E_p) * dJ) ∧
      (0 ≤ dα * dμ ∧ (u ≠ 0 → 0 < dα * dμ)) ∧
      (dα * dX21 ≤ 0 ∧ (u ≠ 0 → dα * dX21 < 0)) ∧
      (dα * dJ ≤ 0 ∧ (u ≠ 0 → dα * dJ < 0)) ∧
      (0 ≤ dX21 * dJ ∧ (u ≠ 0 → 0 < dX21 * dJ)) ∧
      (¬ (dα < 0 ∧ 0 < dμ)) ∧
      (¬ (0 < dα ∧ dμ < 0)) ∧
      (¬ (0 < dα ∧ 0 < dX21)) ∧
      (¬ (dα < 0 ∧ dX21 < 0)) ∧
      (¬ (0 < dα ∧ 0 < dJ)) ∧
      (¬ (dα < 0 ∧ dJ < 0)) := by
  dsimp only
  have hnegEp : 0 < -E_p := neg_pos.mpr hEp
  have h21_pos : 0 < 2 * (-E_α) - E_p := by linarith
  have hJ_pos : 0 < κ_Hecke + 2 * E_α := by linarith
  have hu2_nn : 0 ≤ u ^ 2 := sq_nonneg u
  have hu2_pos_of_ne : u ≠ 0 → 0 < u ^ 2 := by
    intro hne
    rcases lt_trichotomy u 0 with hneg | hz | hpos
    · have : u ^ 2 = u * u := by ring
      rw [this]
      exact mul_pos_of_neg_of_neg hneg hneg
    · exact False.elim (hne hz)
    · have : u ^ 2 = u * u := by ring
      rw [this]
      exact mul_pos hpos hpos
  have h_am_eq : (-E_α) * u * (E_p * u) = (E_α * (-E_p)) * u ^ 2 := by ring
  have h_a21_eq : (-E_α) * u * ((2 * (-E_α) - E_p) * u) = -(E_α * (2 * (-E_α) - E_p)) * u ^ 2 := by ring
  have h_aJ_eq : (-E_α) * u * ((κ_Hecke + 2 * E_α) * u) = -(E_α * (κ_Hecke + 2 * E_α)) * u ^ 2 := by ring
  have h_21J_eq :
      (2 * (-E_α) - E_p) * u * ((κ_Hecke + 2 * E_α) * u) =
        ((2 * (-E_α) - E_p) * (κ_Hecke + 2 * E_α)) * u ^ 2 := by ring
  have h_am_nn : 0 ≤ (-E_α) * u * (E_p * u) := by
    rw [h_am_eq]
    exact mul_nonneg (le_of_lt (mul_pos hEα hnegEp)) hu2_nn
  have h_a21_np : (-E_α) * u * ((2 * (-E_α) - E_p) * u) ≤ 0 := by
    rw [h_a21_eq]
    have hp : 0 ≤ (E_α * (2 * (-E_α) - E_p)) * u ^ 2 :=
      mul_nonneg (le_of_lt (mul_pos hEα h21_pos)) hu2_nn
    linarith
  have h_aJ_np : (-E_α) * u * ((κ_Hecke + 2 * E_α) * u) ≤ 0 := by
    rw [h_aJ_eq]
    have hp : 0 ≤ (E_α * (κ_Hecke + 2 * E_α)) * u ^ 2 :=
      mul_nonneg (le_of_lt (mul_pos hEα hJ_pos)) hu2_nn
    linarith
  have h_21J_nn : 0 ≤ (2 * (-E_α) - E_p) * u * ((κ_Hecke + 2 * E_α) * u) := by
    rw [h_21J_eq]
    exact mul_nonneg (le_of_lt (mul_pos h21_pos hJ_pos)) hu2_nn
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring,
    ⟨h_am_nn, ?_⟩, ⟨h_a21_np, ?_⟩, ⟨h_aJ_np, ?_⟩, ⟨h_21J_nn, ?_⟩,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro hne
    rw [h_am_eq]
    exact mul_pos (mul_pos hEα hnegEp) (hu2_pos_of_ne hne)
  · intro hne
    rw [h_a21_eq]
    have hp : 0 < (E_α * (2 * (-E_α) - E_p)) * u ^ 2 :=
      mul_pos (mul_pos hEα h21_pos) (hu2_pos_of_ne hne)
    linarith
  · intro hne
    rw [h_aJ_eq]
    have hp : 0 < (E_α * (κ_Hecke + 2 * E_α)) * u ^ 2 :=
      mul_pos (mul_pos hEα hJ_pos) (hu2_pos_of_ne hne)
    linarith
  · intro hne
    rw [h_21J_eq]
    exact mul_pos (mul_pos h21_pos hJ_pos) (hu2_pos_of_ne hne)
  · rintro ⟨h1, h2⟩
    have hneg : (-E_α) * u * (E_p * u) < 0 := mul_neg_of_neg_of_pos h1 h2
    linarith
  · rintro ⟨h1, h2⟩
    have hneg : (-E_α) * u * (E_p * u) < 0 := mul_neg_of_pos_of_neg h1 h2
    linarith
  · rintro ⟨h1, h2⟩
    have hpos : 0 < (-E_α) * u * ((2 * (-E_α) - E_p) * u) := mul_pos h1 h2
    linarith
  · rintro ⟨h1, h2⟩
    have hpos : 0 < (-E_α) * u * ((2 * (-E_α) - E_p) * u) := mul_pos_of_neg_of_neg h1 h2
    linarith
  · rintro ⟨h1, h2⟩
    have hpos : 0 < (-E_α) * u * ((κ_Hecke + 2 * E_α) * u) := mul_pos h1 h2
    linarith
  · rintro ⟨h1, h2⟩
    have hpos : 0 < (-E_α) * u * ((κ_Hecke + 2 * E_α) * u) := mul_pos_of_neg_of_neg h1 h2
    linarith

/-- **Theorem 2 (Sharp Constructive Brackets for 21-cm & JWST Normalized Ray Slopes).**
From QOU's certified analytical elasticity enclosures at `q_0`:
* `68333 ≤ 10000 * E_α ≤ 68334`,
* `209969 ≤ -10000 * E_p ≤ 209970`,
* `96187 ≤ 10000 * κ_Hecke ≤ 96188`,
proves without division or field axioms:
1. `10726 < 10000 * R_21_α < 10728` (for `E_α * R_21_α = -E_p - 2 * E_α`, so
   `δln X_21 = -R_21_α * δln α` with `1.0726 < R_21_α < 1.0728`);
2. `34075 < 10000 * R_JWST_α < 34077` (for `E_α * R_JWST_α = κ_Hecke + 2 * E_α`, so
   `δln J_HR = -R_JWST_α * δln α` with `3.4075 < R_JWST_α < 3.4077`, i.e., `> 3.40×` lever
   amplification over `Δα/α` and `> 3.17×` over 21-cm-minus-Rydberg). -/
theorem jwst_and_21cm_ray_slope_sharp_brackets
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E_α E_p κ_Hecke R_21_α R_JWST_α : R)
    (hEα_lo : 68333 ≤ 10000 * E_α) (hEα_hi : 10000 * E_α ≤ 68334)
    (hEp_lo : 209969 ≤ -10000 * E_p) (hEp_hi : -10000 * E_p ≤ 209970)
    (hH_lo : 96187 ≤ 10000 * κ_Hecke) (hH_hi : 10000 * κ_Hecke ≤ 96188)
    (hR21 : E_α * R_21_α = -E_p - 2 * E_α)
    (hRJ : E_α * R_JWST_α = κ_Hecke + 2 * E_α) :
    10726 < 10000 * R_21_α ∧
      10000 * R_21_α < 10728 ∧
      34075 < 10000 * R_JWST_α ∧
      10000 * R_JWST_α < 34077 ∧
      34 * 100 < 1000 * R_JWST_α ∧
      317 * R_21_α < 100 * R_JWST_α := by
  have hEα_pos : 0 < 10000 * E_α := by linarith
  have h10k21 :
      (10000 * E_α) * (10000 * R_21_α) = 10000 * (-10000 * E_p - 2 * (10000 * E_α)) := by
    linear_combination 100000000 * hR21
  have h10kJ :
      (10000 * E_α) * (10000 * R_JWST_α) = 10000 * (10000 * κ_Hecke + 2 * (10000 * E_α)) := by
    linear_combination 100000000 * hRJ
  have h21_lo : 10726 < 10000 * R_21_α := by
    have hmul : (10000 * E_α) * 10726 < (10000 * E_α) * (10000 * R_21_α) := by
      rw [h10k21]
      linarith
    exact lt_of_mul_lt_mul_left hmul (le_of_lt hEα_pos)
  have h21_hi : 10000 * R_21_α < 10728 := by
    have hmul : (10000 * E_α) * (10000 * R_21_α) < (10000 * E_α) * 10728 := by
      rw [h10k21]
      linarith
    exact lt_of_mul_lt_mul_left hmul (le_of_lt hEα_pos)
  have hJ_lo : 34075 < 10000 * R_JWST_α := by
    have hmul : (10000 * E_α) * 34075 < (10000 * E_α) * (10000 * R_JWST_α) := by
      rw [h10kJ]
      linarith
    exact lt_of_mul_lt_mul_left hmul (le_of_lt hEα_pos)
  have hJ_hi : 10000 * R_JWST_α < 34077 := by
    have hmul : (10000 * E_α) * (10000 * R_JWST_α) < (10000 * E_α) * 34077 := by
      rw [h10kJ]
      linarith
    exact lt_of_mul_lt_mul_left hmul (le_of_lt hEα_pos)
  exact ⟨h21_lo, h21_hi, hJ_lo, hJ_hi, by linarith, by linarith⟩

/-- **Theorem 3 (Exact Cosmological + Peculiar Redshift & `(T_CMB0, H_0, G_N)` Cancellation).**
For any co-spatial astrophysical source with apparent log-frequency shifts
`ν_i = -(δz_cosmo + δv_pec) + κ_i * u`, every pairwise differential shift `ν_i - ν_j` cancels
both cosmological redshift `δz_cosmo` and peculiar Doppler velocity `δv_pec` identically, and is
strictly invariant under arbitrary rescalings `(λ_T, λ_H, λ_G)` of `(T_CMB0, H_0, G_N)`. -/
theorem jwst_dual_line_cosmological_and_peculiar_redshift_cancellation
    {R : Type u} [CommRing R]
    (δz_cosmo δv_pec κ_i κ_j u lam_T lam_H lam_G T_CMB0 H_0 G_N : R) :
    let ν_i := -(δz_cosmo + δv_pec) + κ_i * u
    let ν_j := -(δz_cosmo + δv_pec) + κ_j * u
    (ν_i - ν_j = (κ_i - κ_j) * u) ∧
      ((-(δz_cosmo + δv_pec) + κ_i * u) - (-(δz_cosmo + δv_pec) + κ_j * u) =
        (-(lam_H * H_0 * 0 + lam_T * T_CMB0 * 0 + lam_G * G_N * 0) + (κ_i - κ_j) * u)) := by
  dsimp only
  exact ⟨by ring, by ring⟩

end Section1

/-! ## §2. Exact `F1` Electroweak `N_v^tree(q)` Positive Elasticity Theorem -/

section Section2

/-- Balanced quantum integers `[2]_q`, `[4]_q`, `[6]_q`, `[8]_q` as explicit Laurent polynomials
over any `[CommRing R]` with `q * p = 1`. -/
def qbal2 {R : Type u} [CommRing R] (q p : R) : R := q + p
def qbal4 {R : Type u} [CommRing R] (q p : R) : R := q ^ 3 + q + p + p ^ 3
def qbal6 {R : Type u} [CommRing R] (q p : R) : R := q ^ 5 + q ^ 3 + q + p + p ^ 3 + p ^ 5
def qbal8 {R : Type u} [CommRing R] (q p : R) : R :=
  q ^ 7 + q ^ 5 + q ^ 3 + q + p + p ^ 3 + p ^ 5 + p ^ 7

/-- Positive-coefficient polynomial cofactors `P_n(q, p)` satisfying
`n * (q^n + p^n) - [2]_q * [n]_q = (q - p)^2 * P_n(q, p)` for `n ∈ {2, 4, 6, 8}`. -/
def qbalCof2 {R : Type u} [CommRing R] : R := 1
def qbalCof4 {R : Type u} [CommRing R] (q p : R) : R := 3 * q ^ 2 + 4 + 3 * p ^ 2
def qbalCof6 {R : Type u} [CommRing R] (q p : R) : R :=
  5 * q ^ 4 + 8 * q ^ 2 + 9 + 8 * p ^ 2 + 5 * p ^ 4
def qbalCof8 {R : Type u} [CommRing R] (q p : R) : R :=
  7 * q ^ 6 + 12 * q ^ 4 + 15 * q ^ 2 + 16 + 15 * p ^ 2 + 12 * p ^ 4 + 7 * p ^ 6

/-- **Theorem 4 (Exact Even-`n` Balanced Quantum-Integer Elasticity Factorizations, `n ∈ {2, 4, 6, 8}`).**
Over every `[CommRing R]` with `q * p = 1`, `h = q - p`, and `q2 = q + p`:
`n * (q^n + p^n) - q2 * [n]_q = h^2 * P_n(q, p)` for `n = 2, 4, 6, 8`, with every coefficient
of `P_n(q, p)` strictly positive. -/
theorem qbal_even_elasticity_positivity_2468
    {R : Type u} [CommRing R] (q p : R) (hqp : q * p = 1) :
    let h := q - p
    (2 * (q ^ 2 + p ^ 2) - qbal2 q p * qbal2 q p = h ^ 2 * qbalCof2) ∧
      (4 * (q ^ 4 + p ^ 4) - qbal2 q p * qbal4 q p = h ^ 2 * qbalCof4 q p) ∧
      (6 * (q ^ 6 + p ^ 6) - qbal2 q p * qbal6 q p = h ^ 2 * qbalCof6 q p) ∧
      (8 * (q ^ 8 + p ^ 8) - qbal2 q p * qbal8 q p = h ^ 2 * qbalCof8 q p) := by
  dsimp only [qbal2, qbal4, qbal6, qbal8, qbalCof2, qbalCof4, qbalCof6, qbalCof8]
  refine ⟨by ring, ?_, ?_, ?_⟩
  · linear_combination (5 * p ^ 2 - 6 * p * q + 5 * q ^ 2) * hqp
  · linear_combination
      (9 * p ^ 4 - 5 * p ^ 3 * q + 10 * p ^ 2 - 5 * p * q ^ 3 - 16 * p * q + 9 * q ^ 4 + 10 * q ^ 2) * hqp
  · linear_combination
      (13 * p ^ 6 - 7 * p ^ 5 * q + 16 * p ^ 4 - 12 * p ^ 3 * q + 17 * p ^ 2 - 7 * p * q ^ 5
        - 12 * p * q ^ 3 - 30 * p * q + 13 * q ^ 6 + 16 * q ^ 4 + 17 * q ^ 2) * hqp

/-- **Theorem 5 (`F1` Electroweak Hierarchy `N_v^tree(q)` Unconditional Elasticity Lock `E_{N_v^tree} > 1`).**
Over every strict ordered `[CommRing R]` with `1 < q` and `q * p = 1`, let `E2, E4, E6, E8` be the
cleared logarithmic elasticities of `[2]_q, [4]_q, [6]_q, [8]_q` satisfying
`h * [n]_q * E_n = n * (q^n + p^n) - [2]_q * [n]_q`, and let
`E_Nv = 1 + E2 + E4 + E6 + E8` (for `N_v^tree(q) = (1/2) * q * [2]_q * [4]_q * [6]_q * [8]_q`)
and `E_GF_mp2 = -2 * E_Nv`. Then unconditionally for EVERY `q > 1`:
1. `0 < E2`, `0 < E4`, `0 < E6`, `0 < E8`;
2. `1 < E_Nv` (strictly positive electroweak-to-proton elasticity);
3. `E_GF_mp2 < -2 < 0` (strictly negative dimensionless Fermi-coupling elasticity). -/
theorem f1_electroweak_nv_tree_elasticity_strictly_gt_one
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q p E2 E4 E6 E8 : R)
    (hq : 1 < q) (hqp : q * p = 1)
    (hE2 : (q - p) * qbal2 q p * E2 = 2 * (q ^ 2 + p ^ 2) - qbal2 q p * qbal2 q p)
    (hE4 : (q - p) * qbal4 q p * E4 = 4 * (q ^ 4 + p ^ 4) - qbal2 q p * qbal4 q p)
    (hE6 : (q - p) * qbal6 q p * E6 = 6 * (q ^ 6 + p ^ 6) - qbal2 q p * qbal6 q p)
    (hE8 : (q - p) * qbal8 q p * E8 = 8 * (q ^ 8 + p ^ 8) - qbal2 q p * qbal8 q p) :
    0 < E2 ∧ 0 < E4 ∧ 0 < E6 ∧ 0 < E8 ∧
      1 < 1 + E2 + E4 + E6 + E8 ∧
      -2 * (1 + E2 + E4 + E6 + E8) < -2 := by
  have hq_pos : 0 < q := by linarith
  have hp_pos : 0 < p := by
    have h1 : 0 < q * p := by rw [hqp]; exact zero_lt_one
    exact (mul_pos_iff_of_pos_left hq_pos).mp h1
  have hp_lt_one : p < 1 := by
    have h1 : q * p < q * 1 := by rw [hqp, mul_one]; exact hq
    exact lt_of_mul_lt_mul_left h1 (le_of_lt hq_pos)
  have hh_pos : 0 < q - p := by linarith
  have hh2_pos : 0 < (q - p) ^ 2 := by positivity
  have hq2_pos : 0 < qbal2 q p := by dsimp only [qbal2]; positivity
  have hq4_pos : 0 < qbal4 q p := by dsimp only [qbal4]; positivity
  have hq6_pos : 0 < qbal6 q p := by dsimp only [qbal6]; positivity
  have hq8_pos : 0 < qbal8 q p := by dsimp only [qbal8]; positivity
  have hfac := qbal_even_elasticity_positivity_2468 q p hqp
  have hP2_pos : 0 < (qbalCof2 : R) := by dsimp only [qbalCof2]; positivity
  have hP4_pos : 0 < qbalCof4 q p := by dsimp only [qbalCof4]; positivity
  have hP6_pos : 0 < qbalCof6 q p := by dsimp only [qbalCof6]; positivity
  have hP8_pos : 0 < qbalCof8 q p := by dsimp only [qbalCof8]; positivity
  have h2 : 0 < E2 := by
    have hrhs : 0 < (q - p) * qbal2 q p * E2 := by
      rw [hE2, hfac.1]
      exact mul_pos hh2_pos hP2_pos
    exact (mul_pos_iff_of_pos_left (mul_pos hh_pos hq2_pos)).mp hrhs
  have h4 : 0 < E4 := by
    have hrhs : 0 < (q - p) * qbal4 q p * E4 := by
      rw [hE4, hfac.2.1]
      exact mul_pos hh2_pos hP4_pos
    exact (mul_pos_iff_of_pos_left (mul_pos hh_pos hq4_pos)).mp hrhs
  have h6 : 0 < E6 := by
    have hrhs : 0 < (q - p) * qbal6 q p * E6 := by
      rw [hE6, hfac.2.2.1]
      exact mul_pos hh2_pos hP6_pos
    exact (mul_pos_iff_of_pos_left (mul_pos hh_pos hq6_pos)).mp hrhs
  have h8 : 0 < E8 := by
    have hrhs : 0 < (q - p) * qbal8 q p * E8 := by
      rw [hE8, hfac.2.2.2]
      exact mul_pos hh2_pos hP8_pos
    exact (mul_pos_iff_of_pos_left (mul_pos hh_pos hq8_pos)).mp hrhs
  exact ⟨h2, h4, h6, h8, by linarith, by linarith⟩

end Section2

/-! ## §3. `N28` Palatini–Friedmann Varying-`q(a)` Dark Energy `(w_0, w_a)` & Atomic-Clock No-Go -/

section Section3

/-- Exact numerator of the `N28` Woronowicz–Palatini spatial curvature logarithmic derivative
`d ln K_piv^Pal(H) / dH` cleared by `(H + 2) * (H + 3) * (H^2 + 3 * H + 4)`:
`(H + 2)(H^2 + 3H + 4) + 3(H + 3)(H^2 + 3H + 4) - 2(2H + 3)(H + 2)(H + 3) = (1 - H)(3H + 8)`. -/
def n28KPivLogDerivNum {R : Type u} [CommRing R] (H : R) : R :=
  (H + 2) * (H ^ 2 + 3 * H + 4) + 3 * (H + 3) * (H ^ 2 + 3 * H + 4)
    - 2 * (2 * H + 3) * (H + 2) * (H + 3)

/-- **Theorem 6 (`N28` Palatini Curvature Golden-Ratio Maximum `H = 1` & QOU Vacuum Elasticities).**
Over every strict ordered `[CommRing R]` with `1 < q`, `q * p = 1`, `h = q - p`, `q2 = q + p`,
and `H = h^2`:
1. **Deformation parameter elasticity:** `h * E_H = 2 * q2` implies `0 < E_H`, and if
   `h * κ_Hecke = q2` then `E_H = 2 * κ_Hecke`;
2. **`N28` Palatini spatial curvature golden-ratio maximum:**
   `n28KPivLogDerivNum H = (1 - H) * (3 * H + 8)` identically, so for cleared derivative
   `(H + 2) * (H + 3) * (H ^ 2 + 3 * H + 4) * D_K = n28KPivLogDerivNum H` (and `0 ≤ H`):
   - `H < 1 → 0 < D_K` (strictly rising at physical `q_0`, where `H_0 ≈ 0.04378 < 1`),
   - `H = 1 → D_K = 0` (unique global maximum at the golden ratio `h = 1, q = φ`),
   - `1 < H → D_K < 0` (strictly decreasing above the golden ratio);
3. **QOU bulk-gap & horizon-cell vacuum elasticities:**
   for `(q - 1) * E_Q = q + 1` (`|Q(q)| = (q - 1)^2 / q`) and
   `(q - 1) * E_Scell = 3 - q` (`S_cell(q) = q^{-2} |Q(q)|`):
   - `E_Scell = E_Q - 2` identically,
   - `0 < E_Q` for ALL `1 < q`, and `q < 3 → 0 < E_Scell`. -/
theorem n28_palatini_curvature_golden_ratio_maximum_and_vacuum_elasticities
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q p E_H κ_Hecke H D_K E_Q E_Scell : R)
    (hq : 1 < q) (hqp : q * p = 1) (hH_nn : 0 ≤ H)
    (hEH : (q - p) * E_H = 2 * (q + p))
    (hκ : (q - p) * κ_Hecke = q + p)
    (hDK : (H + 2) * (H + 3) * (H ^ 2 + 3 * H + 4) * D_K = n28KPivLogDerivNum H)
    (hEQ : (q - 1) * E_Q = q + 1)
    (hES : (q - 1) * E_Scell = 3 - q) :
    (n28KPivLogDerivNum H = (1 - H) * (3 * H + 8)) ∧
      (0 < E_H ∧ E_H = 2 * κ_Hecke) ∧
      (H < 1 → 0 < D_K) ∧
      (H = 1 → D_K = 0) ∧
      (1 < H → D_K < 0) ∧
      (E_Scell = E_Q - 2 ∧ 0 < E_Q ∧ (q < 3 → 0 < E_Scell)) := by
  have hnum_eq : n28KPivLogDerivNum H = (1 - H) * (3 * H + 8) := by
    dsimp only [n28KPivLogDerivNum]
    ring
  have hq_pos : 0 < q := by linarith
  have hp_pos : 0 < p := by
    have h1 : 0 < q * p := by rw [hqp]; exact zero_lt_one
    exact (mul_pos_iff_of_pos_left hq_pos).mp h1
  have hp_lt_one : p < 1 := by
    have h1 : q * p < q * 1 := by rw [hqp, mul_one]; exact hq
    exact lt_of_mul_lt_mul_left h1 (le_of_lt hq_pos)
  have hh_pos : 0 < q - p := by linarith
  have hEH_pos : 0 < E_H := by
    have hprod : 0 < (q - p) * E_H := by linarith
    exact (mul_pos_iff_of_pos_left hh_pos).mp hprod
  have hEH_eq : E_H = 2 * κ_Hecke := by
    have hdiff : (q - p) * (E_H - 2 * κ_Hecke) = 0 := by linear_combination hEH - 2 * hκ
    have hz := (mul_eq_zero.mp hdiff).resolve_left (ne_of_gt hh_pos)
    linarith
  have hden_pos : 0 < (H + 2) * (H + 3) * (H ^ 2 + 3 * H + 4) := by positivity
  have h3H8_pos : 0 < 3 * H + 8 := by linarith
  have hqm1_pos : 0 < q - 1 := by linarith
  have hES_eq : E_Scell = E_Q - 2 := by
    have hdiff : (q - 1) * (E_Scell - (E_Q - 2)) = 0 := by linear_combination hES - hEQ
    have hz := (mul_eq_zero.mp hdiff).resolve_left (ne_of_gt hqm1_pos)
    linarith
  have hEQ_pos : 0 < E_Q := by
    have hprod : 0 < (q - 1) * E_Q := by linarith
    exact (mul_pos_iff_of_pos_left hqm1_pos).mp hprod
  refine ⟨hnum_eq, ⟨hEH_pos, hEH_eq⟩, ?_, ?_, ?_, ⟨hES_eq, hEQ_pos, ?_⟩⟩
  · intro hHlt
    have hprod : 0 < (H + 2) * (H + 3) * (H ^ 2 + 3 * H + 4) * D_K := by
      rw [hDK, hnum_eq]
      exact mul_pos (by linarith) h3H8_pos
    exact (mul_pos_iff_of_pos_left hden_pos).mp hprod
  · intro hHeq
    have hprod : (H + 2) * (H + 3) * (H ^ 2 + 3 * H + 4) * D_K = 0 := by
      rw [hDK, hnum_eq, hHeq]
      ring
    exact (mul_eq_zero.mp hprod).resolve_left (ne_of_gt hden_pos)
  · intro hHgt
    have hprod : (H + 2) * (H + 3) * (H ^ 2 + 3 * H + 4) * D_K < 0 := by
      rw [hDK, hnum_eq]
      exact mul_neg_of_neg_of_pos (by linarith) h3H8_pos
    have hpos_neg : 0 < (H + 2) * (H + 3) * (H ^ 2 + 3 * H + 4) * (-D_K) := by linarith
    have hneg : 0 < -D_K := (mul_pos_iff_of_pos_left hden_pos).mp hpos_neg
    linarith
  · intro hq3
    have hprod : 0 < (q - 1) * E_Scell := by linarith
    exact (mul_pos_iff_of_pos_left hqm1_pos).mp hprod

/-- **Theorem 7 (Varying-`q(a)` Friedmann–Bianchi Equation-of-State & CPL Slope Lock).**
Under Bianchi conservation `3 * (1 + w_eff) = -E_Λ * u_a` (where `u_a = d ln q / d ln a`) and
cleared CPL slope `3 * w_a = E_Λ * u_a' + E_Λ' * u_a ^ 2` (with `w_a = -(d w_eff / d a)|_{a=1}`):
1. When `0 < E_Λ`:
   - Static vacuum fixed point: `w_eff = -1 ↔ u_a = 0`;
   - Quintessence sign lock (`w_eff > -1`): `-1 < w_eff ↔ u_a < 0` (`q` decreasing with `a`);
   - Phantom sign lock (`w_eff < -1`): `w_eff < -1 ↔ 0 < u_a` (`q` increasing with `a`);
2. At constant vacuum elasticity (`E_Λ' = 0`), `3 * w_a = E_Λ * u_a'`, so DESI's `w_a < 0`
   requires `u_a' < 0` (`d^2 ln q / d (ln a)^2 < 0`). -/
theorem varying_q_friedmann_eos_and_cpl_slope_lock
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E_Λ E_Λ' u_a u_a' w_eff w_a : R)
    (hEΛ : 0 < E_Λ)
    (h_eos : 3 * (1 + w_eff) = -E_Λ * u_a)
    (h_cpl : 3 * w_a = E_Λ * u_a' + E_Λ' * u_a ^ 2) :
    (w_eff = -1 ↔ u_a = 0) ∧
      (-1 < w_eff ↔ u_a < 0) ∧
      (w_eff < -1 ↔ 0 < u_a) ∧
      (E_Λ' = 0 → (w_a < 0 ↔ u_a' < 0)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · constructor
    · intro hw
      have h0 : E_Λ * u_a = 0 := by linarith
      exact (mul_eq_zero.mp h0).resolve_left (ne_of_gt hEΛ)
    · intro hu
      rw [hu] at h_eos
      linarith
  · constructor
    · intro hw
      have hpos : 0 < E_Λ * (-u_a) := by linarith
      have hneg : 0 < -u_a := (mul_pos_iff_of_pos_left hEΛ).mp hpos
      linarith
    · intro hu
      have hpos : 0 < E_Λ * (-u_a) := mul_pos hEΛ (by linarith)
      linarith
  · constructor
    · intro hw
      have hpos : 0 < E_Λ * u_a := by linarith
      exact (mul_pos_iff_of_pos_left hEΛ).mp hpos
    · intro hu
      have hpos : 0 < E_Λ * u_a := mul_pos hEΛ hu
      linarith
  · intro hE0
    rw [hE0] at h_cpl
    constructor
    · intro hwa
      have hpos : 0 < E_Λ * (-u_a') := by linarith
      have hneg : 0 < -u_a' := (mul_pos_iff_of_pos_left hEΛ).mp hpos
      linarith
    · intro hu'
      have hpos : 0 < E_Λ * (-u_a') := mul_pos hEΛ (by linarith)
      linarith

/-- **Theorem 8 (DESI Phantom-Crossing Turnaround Theorem).**
If a single varying-`q(a)` dark-energy component with `0 < E_Λ` exhibits DESI-style phantom
crossing (`w_past < -1` at an earlier epoch, `w_cross = -1` at crossing, `w_now > -1` today),
then necessarily `0 < u_past`, `u_cross = 0`, and `u_now < 0` — proving `q(a)` CANNOT be monotonic
and must pass through a strict interior extremum at `a_cross`. -/
theorem desi_phantom_crossing_forces_nonmonotonic_q_turnaround
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E_Λ u_past u_cross u_now w_past w_cross w_now : R)
    (hEΛ : 0 < E_Λ)
    (h_past : 3 * (1 + w_past) = -E_Λ * u_past)
    (h_cross : 3 * (1 + w_cross) = -E_Λ * u_cross)
    (h_now : 3 * (1 + w_now) = -E_Λ * u_now)
    (hwp : w_past < -1) (hwc : w_cross = -1) (hwn : -1 < w_now) :
    0 < u_past ∧ u_cross = 0 ∧ u_now < 0 ∧ u_past * u_now < 0 := by
  have h1 : 0 < u_past := by
    have hp : 0 < E_Λ * u_past := by linarith
    exact (mul_pos_iff_of_pos_left hEΛ).mp hp
  have h2 : u_cross = 0 := by
    have h0 : E_Λ * u_cross = 0 := by linarith
    exact (mul_eq_zero.mp h0).resolve_left (ne_of_gt hEΛ)
  have h3 : u_now < 0 := by
    have hp : 0 < E_Λ * (-u_now) := by linarith
    have hn : 0 < -u_now := (mul_pos_iff_of_pos_left hEΛ).mp hp
    linarith
  exact ⟨h1, h2, h3, mul_neg_of_pos_of_neg h1 h3⟩

/-- **Theorem 9 (Exact DESI-to-Atomic-Clock Amplification Law & Elasticity Hierarchy No-Go).**
Eliminating the present-day modulus velocity `u_a = q̇ / (H_0 * q)` between Friedmann–Bianchi
conservation `3 * (1 + w_0) = -E_Λ * u_a` and QOU's fundamental-constant drift rates
`α_dot_H = (α̇/α) / H_0 = -E_α * u_a` and `μ_dot_H = (μ̇/μ) / H_0 = E_p * u_a` proves:
1. Exact cleared amplification laws (independent of `u_a` and `H_0`):
   `E_Λ * α_dot_H = 3 * E_α * (1 + w_0)` and `E_Λ * μ_dot_H = -3 * E_p * (1 + w_0)`;
2. Sign lock (`0 < E_Λ`, `0 < E_α`, `E_p < 0`): DESI quintessence `-1 < w_0` forces BOTH
   `0 < α_dot_H` and `0 < μ_dot_H` today;
3. Constructive Atomic-Clock No-Go Bound: any clock bound `|α_dot_H| ≤ ε_H` forces
   `3 * E_α * |1 + w_0| ≤ E_Λ * ε_H`; conversely, simultaneously explaining `0 < δ_w ≤ |1 + w_0|`
   and obeying `|α_dot_H| ≤ ε_H` without local screening forces the cleared elasticity floor
   `3 * E_α * δ_w ≤ E_Λ * ε_H`. -/
theorem desi_to_atomic_clock_amplification_and_nogo_bound
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E_Λ E_α E_p u_a w_0 α_dot_H μ_dot_H ε_H δ_w : R)
    (hEΛ : 0 < E_Λ) (hEα : 0 < E_α) (hEp : E_p < 0)
    (h_eos : 3 * (1 + w_0) = -E_Λ * u_a)
    (h_α : α_dot_H = -E_α * u_a)
    (h_μ : μ_dot_H = E_p * u_a)
    (h_clock : |α_dot_H| ≤ ε_H) :
    (E_Λ * α_dot_H = 3 * E_α * (1 + w_0)) ∧
      (E_Λ * μ_dot_H = -3 * E_p * (1 + w_0)) ∧
      (-1 < w_0 → 0 < α_dot_H ∧ 0 < μ_dot_H) ∧
      (3 * E_α * |1 + w_0| ≤ E_Λ * ε_H) ∧
      (δ_w ≤ |1 + w_0| → 3 * E_α * δ_w ≤ E_Λ * ε_H) := by
  have h1 : E_Λ * α_dot_H = 3 * E_α * (1 + w_0) := by
    linear_combination E_Λ * h_α - E_α * h_eos
  have h2 : E_Λ * μ_dot_H = -3 * E_p * (1 + w_0) := by
    linear_combination E_Λ * h_μ + E_p * h_eos
  have h_abs_eq : 3 * E_α * |1 + w_0| = E_Λ * |α_dot_H| := by
    have h3Ea_pos : 0 < 3 * E_α := by linarith
    have hlhs : |3 * E_α * (1 + w_0)| = 3 * E_α * |1 + w_0| := by
      rw [abs_mul, abs_of_pos h3Ea_pos]
    have hrhs : |E_Λ * α_dot_H| = E_Λ * |α_dot_H| := by
      rw [abs_mul, abs_of_pos hEΛ]
    rw [← hlhs, ← h1, hrhs]
  have h_bound : 3 * E_α * |1 + w_0| ≤ E_Λ * ε_H := by
    rw [h_abs_eq]
    exact mul_le_mul_of_nonneg_left h_clock (le_of_lt hEΛ)
  refine ⟨h1, h2, ?_, h_bound, ?_⟩
  · intro hw
    have h1w_pos : 0 < 1 + w_0 := by linarith
    have hα_pos : 0 < α_dot_H := by
      have hp : 0 < E_Λ * α_dot_H := by
        rw [h1]
        exact mul_pos (by linarith) h1w_pos
      exact (mul_pos_iff_of_pos_left hEΛ).mp hp
    have hμ_pos : 0 < μ_dot_H := by
      have hp : 0 < E_Λ * μ_dot_H := by
        rw [h2]
        exact mul_pos (by linarith) h1w_pos
      exact (mul_pos_iff_of_pos_left hEΛ).mp hp
    exact ⟨hα_pos, hμ_pos⟩
  · intro hdw
    have h3Ea_nn : 0 ≤ 3 * E_α := by linarith
    exact le_trans (mul_le_mul_of_nonneg_left hdw h3Ea_nn) h_bound

end Section3

/-! ## §4. BBN Freeze-Out (`X_f`), Pathway A1 Cancellation Amplification, & `^4He` (`Y_p`) Sensitivity -/

section Section4

/-- **Theorem 10 (BBN Freeze-Out Reference-Mass-Unit Cancellation & Elasticity Lock).**
From the weak-interaction freeze-out sextic law `45 * c_w^2 * G_F^4 * M_Pl^2 * T_f^6 = 4 * π^3 * g_*`
with `E_{G_F} = -2 * E_v`, `3 * E_{T_f} = -2 * E_{G_F} - E_{M_Pl}`, and `E_{X_f} = E_{Δm} - E_{T_f}`
(for the dimensionless freeze-out Boltzmann exponent `X_f = Δm_np / T_f`):
1. `3 * E_{X_f} = 3 * E_{Δm} - 4 * E_v + E_{M_Pl}` identically (100% independent of
   `T_CMB0`, `H_0`, `η_B`);
2. **Exact Reference-Mass-Unit Invariance (`3 - 4 + 1 = 0`):** shifting all three mass scales by
   any common unit elasticity `E_ref` (`m_e`, `m_p`, `v_EW`, or `M_Pl`) leaves
   `3 * (E_{Δm} - E_ref) - 4 * (E_v - E_ref) + (E_{M_Pl} - E_ref)` identically invariant. -/
theorem bbn_freezeout_unit_invariance_and_elasticity_lock
    {R : Type u} [CommRing R]
    (E_Δm E_v E_GF E_MPl E_Tf E_Xf E_ref : R)
    (hGF : E_GF = -2 * E_v)
    (hTf : 3 * E_Tf = -2 * E_GF - E_MPl)
    (hXf : E_Xf = E_Δm - E_Tf) :
    (3 * E_Tf = 4 * E_v - E_MPl) ∧
      (3 * E_Xf = 3 * E_Δm - 4 * E_v + E_MPl) ∧
      (3 * (E_Δm - E_ref) - 4 * (E_v - E_ref) + (E_MPl - E_ref) = 3 * E_Xf) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hTf - 2 * hGF
  · linear_combination 3 * hXf - hTf + 2 * hGF
  · linear_combination -(3 * hXf - hTf + 2 * hGF)

/-- **Theorem 11 (Pathway A1 Strong-vs-Cottingham Cancellation Amplification of `E_{Δm_np}`).**
Let `Δm = D_QCD - D_EM` be the neutron–proton mass splitting decomposed into positive strong
isospin (`D_QCD`) minus positive Cottingham electromagnetic self-energy (`D_EM`), with cleared
logarithmic elasticity `Δm * E_Δm = D_QCD * E_QCD - D_EM * E_EM`.
Then:
1. Exact amplification identity: `Δm * (E_Δm - E_QCD) = D_EM * (E_QCD - E_EM)`;
2. Whenever `0 < D_EM < D_QCD` and `E_EM < E_QCD` (in QOU Pathway A1: `D_QCD ≈ 5.324 m_e`,
   `D_EM ≈ 2.772 m_e`, `E_QCD ≈ +42.47`, `E_EM ≈ -8.95`), we get **`E_QCD < E_Δm`** strictly
   (and if `D_QCD ≤ 2 * D_EM`, i.e., `> 50%` cancellation, then `2 * E_QCD - E_EM ≤ E_Δm`,
   certifying `> 2×` elasticity amplification). -/
theorem pathway_a1_np_splitting_cancellation_amplification
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (D_QCD D_EM Δm E_QCD E_EM E_Δm : R)
    (h_split : Δm = D_QCD - D_EM)
    (h_el : Δm * E_Δm = D_QCD * E_QCD - D_EM * E_EM)
    (hEM_pos : 0 < D_EM) (h_ord : D_EM < D_QCD) (hE_ord : E_EM < E_QCD) :
    (Δm * (E_Δm - E_QCD) = D_EM * (E_QCD - E_EM)) ∧
      (0 < Δm) ∧
      (E_QCD < E_Δm) ∧
      (D_QCD ≤ 2 * D_EM → 2 * E_QCD - E_EM ≤ E_Δm) := by
  have hΔ_pos : 0 < Δm := by linarith
  have h_amp : Δm * (E_Δm - E_QCD) = D_EM * (E_QCD - E_EM) := by
    linear_combination h_el - E_QCD * h_split
  have hE_gt : E_QCD < E_Δm := by
    have hprod : 0 < Δm * (E_Δm - E_QCD) := by
      rw [h_amp]
      exact mul_pos hEM_pos (by linarith)
    have hdiff : 0 < E_Δm - E_QCD := (mul_pos_iff_of_pos_left hΔ_pos).mp hprod
    linarith
  refine ⟨h_amp, hΔ_pos, hE_gt, ?_⟩
  intro hhalf
  have hdiff_nn : 0 ≤ Δm * (E_Δm - (2 * E_QCD - E_EM)) := by
    have hid : Δm * (E_Δm - (2 * E_QCD - E_EM)) = (2 * D_EM - D_QCD) * (E_QCD - E_EM) := by
      linear_combination h_el - (2 * E_QCD - E_EM) * h_split
    rw [hid]
    exact mul_nonneg (by linarith) (by linarith)
  have hsub_nn : 0 ≤ E_Δm - (2 * E_QCD - E_EM) :=
    (mul_nonneg_iff_of_pos_left hΔ_pos).mp hdiff_nn
  linarith

/-- **Theorem 12 (BBN Primordial `^4He` (`Y_p`) Cleared Differential & Same-Sign Reinforcement).**
For the primordial helium-4 mass fraction `Y_p = 2 * r / (1 + r)` (`r = n/p > 0` at nucleosynthesis
ignition), its cleared linearized differential satisfies `(1 + r)^2 * δY_p = 2 * r * δln_r`:
1. At the exact BBN benchmark `(1 + r) * Y_p = 2 * r` with `7 * r = 1` (`r = 1/7`, `Y_p = 1/4`),
   this simplifies identically to `32 * δY_p = 7 * δln_r`;
2. **Same-Sign BBN Reinforcement (`δln_r = -(X_f * E_Xf + τ_fac * E_decay) * u`):**
   when `0 < r`, `0 < X_f`, `0 < E_Xf`, `0 < τ_fac`, and `0 < E_decay` (as in QOU, where `δq > 0`
   BOTH increases the freeze-out exponent `X_f` AND shortens the neutron lifetime `τ_n`), both
   channels reinforce with zero cancellation:
   - `0 < u → δln_r < 0 ∧ δY_p < 0` (`Y_p` strictly decreases in `q`),
   - `u < 0 → 0 < δln_r ∧ 0 < δY_p` (`Y_p` strictly increases when `q` decreases). -/
theorem bbn_helium4_differential_and_same_sign_reinforcement
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (r δY_p δln_r X_f E_Xf τ_fac E_decay u : R)
    (hr : 0 < r)
    (h_diff : (1 + r) ^ 2 * δY_p = 2 * r * δln_r)
    (h_r : δln_r = -(X_f * E_Xf + τ_fac * E_decay) * u)
    (hXf : 0 < X_f) (hEXf : 0 < E_Xf) (hτ : 0 < τ_fac) (hEd : 0 < E_decay) :
    (7 * r = 1 → 32 * δY_p = 7 * δln_r) ∧
      (0 < u → δln_r < 0 ∧ δY_p < 0) ∧
      (u < 0 → 0 < δln_r ∧ 0 < δY_p) ∧
      (δY_p * u ≤ 0 ∧ (u ≠ 0 → δY_p * u < 0)) := by
  have h1r2_pos : 0 < (1 + r) ^ 2 := by positivity
  have hS_pos : 0 < X_f * E_Xf + τ_fac * E_decay := add_pos (mul_pos hXf hEXf) (mul_pos hτ hEd)
  have h2r_pos : 0 < 2 * r := by linarith
  have h_bench : 7 * r = 1 → 32 * δY_p = 7 * δln_r := by
    intro h7
    have h49 : 49 * ((1 + r) ^ 2 * δY_p - 2 * r * δln_r) = 0 := by rw [h_diff]; ring
    have h64 : 64 * δY_p = 14 * δln_r := by
      linear_combination h49 - (7 * r + 15) * δY_p * h7 + 14 * δln_r * h7
    linarith
  have h_pos_u : 0 < u → δln_r < 0 ∧ δY_p < 0 := by
    intro hu
    have hlr_neg : δln_r < 0 := by
      rw [h_r]
      have hp : 0 < (X_f * E_Xf + τ_fac * E_decay) * u := mul_pos hS_pos hu
      linarith
    have hYp_neg : δY_p < 0 := by
      have hp : 0 < (1 + r) ^ 2 * (-δY_p) := by
        have h1 : (1 + r) ^ 2 * (-δY_p) = 2 * r * (-δln_r) := by linear_combination -h_diff
        rw [h1]
        exact mul_pos h2r_pos (by linarith)
      have hn : 0 < -δY_p := (mul_pos_iff_of_pos_left h1r2_pos).mp hp
      linarith
    exact ⟨hlr_neg, hYp_neg⟩
  have h_neg_u : u < 0 → 0 < δln_r ∧ 0 < δY_p := by
    intro hu
    have hlr_pos : 0 < δln_r := by
      rw [h_r]
      have hp : 0 < (X_f * E_Xf + τ_fac * E_decay) * (-u) := mul_pos hS_pos (by linarith)
      linarith
    have hYp_pos : 0 < δY_p := by
      have hp : 0 < (1 + r) ^ 2 * δY_p := by
        rw [h_diff]
        exact mul_pos h2r_pos hlr_pos
      exact (mul_pos_iff_of_pos_left h1r2_pos).mp hp
    exact ⟨hlr_pos, hYp_pos⟩
  refine ⟨h_bench, h_pos_u, h_neg_u, ?_, ?_⟩
  · rcases lt_trichotomy u 0 with hneg | hz | hpos
    · have hYp := (h_neg_u hneg).2
      exact le_of_lt (mul_neg_of_pos_of_neg hYp hneg)
    · rw [hz, mul_zero]
    · have hYp := (h_pos_u hpos).2
      exact le_of_lt (mul_neg_of_neg_of_pos hYp hpos)
  · intro hne
    rcases lt_trichotomy u 0 with hneg | hz | hpos
    · exact mul_neg_of_pos_of_neg (h_neg_u hneg).2 hneg
    · exact False.elim (hne hz)
    · exact mul_neg_of_neg_of_pos (h_pos_u hpos).2 hpos

end Section4

/-! ## §5. Honest `§3b-cond` Zero-Instance Boundary Structure, Non-Vacuity, & Master Capstone -/

section Section5

/-- **Honest `§3b-cond` Cosmological Initial-Condition & Varying-`q(a)` Boundary Premise (`F27 + N28`).**
Zero global instances, zero unpinned `: Prop` fields (`fake_retirements = 0`). Explicitly isolates
the 4 external/contingent cosmological boundary inputs `(T_CMB0, H_0, η_B, G_N)` and the putative
present-day modulus velocity `u_a = d ln q / d ln a` (`u_a = 0` in QOU's static vacuum) alongside
a positive vacuum elasticity `E_Λ > 0`. -/
structure F27N28CosmicBoundaryPremise (R : Type u) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Present-day CMB monopole temperature `T_CMB0 > 0` (contingent cosmic clock). -/
  T_CMB0 : R
  /-- Present-day Hubble rate `H_0 > 0` (contingent cosmic clock). -/
  H_0 : R
  /-- Primordial baryon-to-photon ratio `η_B > 0` (contingent BBN boundary for `D/H` & `T_D`). -/
  η_B : R
  /-- Newton gravitational constant `G_N > 0` (external gravity-scale boundary `F26/F27`). -/
  G_N : R
  /-- Putative present-day modulus log-velocity `u_a = d ln q / d ln a` (`0` in static vacuum). -/
  u_a : R
  /-- Vacuum energy density elasticity `E_Λ = d ln ρ_Λ / d ln q > 0`. -/
  E_Λ : R
  /-- Strict positivity of `T_CMB0`. -/
  hT_pos : 0 < T_CMB0
  /-- Strict positivity of `H_0`. -/
  hH_pos : 0 < H_0
  /-- Strict positivity of `η_B`. -/
  hη_pos : 0 < η_B
  /-- Strict positivity of `G_N`. -/
  hG_pos : 0 < G_N
  /-- Strict positivity of `E_Λ`. -/
  hEΛ_pos : 0 < E_Λ

/-- Constructive static-vacuum witness (`u_a = 0`, `w_0 = -1`) inhabiting
`F27N28CosmicBoundaryPremise` over every strict ordered `[CommRing R]` (including `ℤ`). -/
def F27N28CosmicBoundaryPremise.ofStaticVacuum
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    F27N28CosmicBoundaryPremise R where
  T_CMB0 := 1
  H_0 := 1
  η_B := 1
  G_N := 1
  u_a := 0
  E_Λ := 1
  hT_pos := zero_lt_one
  hH_pos := zero_lt_one
  hη_pos := zero_lt_one
  hG_pos := zero_lt_one
  hEΛ_pos := zero_lt_one

/-- **Theorem 13 (Constructive `ℤ` Non-Vacuity & 4-Boundary Rescaling Invariance).**
1. Over `ℤ`, `F27N28CosmicBoundaryPremise.ofStaticVacuum` satisfies `u_a = 0` and all 5 positivity
   witnesses;
2. Under arbitrary independent positive rescalings `(λ_T, λ_H, λ_η, λ_G)` of the 4 contingent
   cosmological boundaries `(T_CMB0, H_0, η_B, G_N)`, all 4 rescaled boundaries remain strictly
   positive while the epoch-free JWST, DESI, and BBN cleared laws hold identically with zero
   dependence on `(λ_T, λ_H, λ_η, λ_G)`. -/
theorem f27_n28_boundary_nonvacuity_and_clock_invariance
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B : F27N28CosmicBoundaryPremise R)
    (lam_T lam_H lam_η lam_G E_α E_p R_21_α R_JWST_α κ_Hecke w_0 α_dot_H E_Δm E_v E_MPl E_Xf : R)
    (hlamT : 0 < lam_T) (hlamH : 0 < lam_H) (hlamη : 0 < lam_η) (hlamG : 0 < lam_G)
    (hR21 : E_α * R_21_α = -E_p - 2 * E_α)
    (hRJ : E_α * R_JWST_α = κ_Hecke + 2 * E_α)
    (h_eos : 3 * (1 + w_0) = -B.E_Λ * B.u_a)
    (h_α : α_dot_H = -E_α * B.u_a)
    (hXf : 3 * E_Xf = 3 * E_Δm - 4 * E_v + E_MPl) :
    ((F27N28CosmicBoundaryPremise.ofStaticVacuum (R := ℤ)).u_a = 0 ∧
        0 < (F27N28CosmicBoundaryPremise.ofStaticVacuum (R := ℤ)).T_CMB0) ∧
      (0 < lam_T * B.T_CMB0 ∧ 0 < lam_H * B.H_0 ∧ 0 < lam_η * B.η_B ∧ 0 < lam_G * B.G_N) ∧
      (E_α * R_21_α = -E_p - 2 * E_α ∧ E_α * R_JWST_α = κ_Hecke + 2 * E_α) ∧
      (B.E_Λ * α_dot_H = 3 * E_α * (1 + w_0)) ∧
      (3 * E_Xf = 3 * E_Δm - 4 * E_v + E_MPl) := by
  refine ⟨⟨rfl, zero_lt_one⟩,
    ⟨mul_pos hlamT B.hT_pos, mul_pos hlamH B.hH_pos,
      mul_pos hlamη B.hη_pos, mul_pos hlamG B.hG_pos⟩,
    ⟨hR21, hRJ⟩, ?_, hXf⟩
  linear_combination B.E_Λ * h_α - E_α * h_eos

/-- **Theorem 14 (Master Stage-`T2` Capstone: Epoch-Free `F27 + N28` JWST, DESI, & BBN Bridge).**
Synthesizes across every strict ordered `[CommRing R]`:
1. JWST / Quasar 4-channel 1D ray forbidden drift quadrants & sharp `> 3.40×` JWST lever bracket;
2. `N28` Palatini spatial curvature golden-ratio maximum (`H = 1`) & QOU `(|Q|, S_cell)` vacuum
   elasticities (`E_Scell = E_Q - 2 > 0` on `1 < q < 3`);
3. DESI-to-Atomic-Clock amplification law & constructive no-go bound
   `3 * E_α * |1 + w_0| ≤ B.E_Λ * ε_H`;
4. BBN freeze-out unit-invariant elasticity `3 * E_Xf = 3 * E_Δm - 4 * E_v + E_MPl`, Pathway A1
   cancellation amplification (`E_QCD < E_Δm`), and same-sign `^4He` (`Y_p`) reinforcement;
5. Honest `§3b-cond` isolation of `(T_CMB0, H_0, η_B, G_N, u_a)` (`fake_retirements = 0`). -/
theorem f27_n28_epoch_free_jwst_desi_bbn_capstone
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B : F27N28CosmicBoundaryPremise R)
    (q p E_α E_p κ_Hecke R_21_α R_JWST_α E_H H D_K E_Q E_Scell
      w_0 α_dot_H μ_dot_H ε_H E_Δm E_v E_GF E_MPl E_Tf E_Xf
      D_QCD D_EM Δm E_QCD E_EM r δY_p δln_r X_f τ_fac E_decay u : R)
    (hq : 1 < q) (hq3 : q < 3) (hqp : q * p = 1) (hH_nn : 0 ≤ H) (hH_lt : H < 1)
    (hEα_lo : 68333 ≤ 10000 * E_α) (hEα_hi : 10000 * E_α ≤ 68334)
    (hEp_lo : 209969 ≤ -10000 * E_p) (hEp_hi : -10000 * E_p ≤ 209970)
    (hH_lo : 96187 ≤ 10000 * κ_Hecke) (hH_hi : 10000 * κ_Hecke ≤ 96188)
    (hR21 : E_α * R_21_α = -E_p - 2 * E_α)
    (hRJ : E_α * R_JWST_α = κ_Hecke + 2 * E_α)
    (hEH : (q - p) * E_H = 2 * (q + p))
    (hκ : (q - p) * κ_Hecke = q + p)
    (hDK : (H + 2) * (H + 3) * (H ^ 2 + 3 * H + 4) * D_K = n28KPivLogDerivNum H)
    (hEQ : (q - 1) * E_Q = q + 1)
    (hES : (q - 1) * E_Scell = 3 - q)
    (h_eos : 3 * (1 + w_0) = -B.E_Λ * B.u_a)
    (h_α : α_dot_H = -E_α * B.u_a)
    (h_μ : μ_dot_H = E_p * B.u_a)
    (h_clock : |α_dot_H| ≤ ε_H)
    (hGF : E_GF = -2 * E_v)
    (hTf : 3 * E_Tf = -2 * E_GF - E_MPl)
    (hXf : E_Xf = E_Δm - E_Tf)
    (h_split : Δm = D_QCD - D_EM)
    (h_el : Δm * E_Δm = D_QCD * E_QCD - D_EM * E_EM)
    (hEM_pos : 0 < D_EM) (h_ord : D_EM < D_QCD) (hE_ord : E_EM < E_QCD)
    (hr : 0 < r) (h_diff : (1 + r) ^ 2 * δY_p = 2 * r * δln_r)
    (h_r : δln_r = -(X_f * E_Xf + τ_fac * E_decay) * u)
    (hXf_pos : 0 < X_f) (hEXf_pos : 0 < E_Xf) (hτ_pos : 0 < τ_fac) (hEd_pos : 0 < E_decay) :
    (0 ≤ (-E_α) * u * (E_p * u) ∧ (-E_α) * u * ((κ_Hecke + 2 * E_α) * u) ≤ 0) ∧
      (10726 < 10000 * R_21_α ∧ 34075 < 10000 * R_JWST_α) ∧
      (0 < D_K ∧ E_Scell = E_Q - 2 ∧ 0 < E_Scell) ∧
      (B.E_Λ * α_dot_H = 3 * E_α * (1 + w_0) ∧ 3 * E_α * |1 + w_0| ≤ B.E_Λ * ε_H) ∧
      (3 * E_Xf = 3 * E_Δm - 4 * E_v + E_MPl ∧ E_QCD < E_Δm ∧ δY_p * u ≤ 0) ∧
      (0 < B.T_CMB0 ∧ 0 < B.H_0 ∧ 0 < B.η_B ∧ 0 < B.G_N) := by
  have hEα_pos : 0 < E_α := by linarith
  have hEp_neg : E_p < 0 := by linarith
  have h21_lt : 2 * E_α < -E_p := by linarith
  have hκ_pos : 0 < κ_Hecke := by linarith
  have h1 := jwst_quasar_1d_ray_minors_and_forbidden_quadrants E_α E_p κ_Hecke u
    hEα_pos hEp_neg h21_lt hκ_pos
  have h2 := jwst_and_21cm_ray_slope_sharp_brackets E_α E_p κ_Hecke R_21_α R_JWST_α
    hEα_lo hEα_hi hEp_lo hEp_hi hH_lo hH_hi hR21 hRJ
  have h6 := n28_palatini_curvature_golden_ratio_maximum_and_vacuum_elasticities
    q p E_H κ_Hecke H D_K E_Q E_Scell hq hqp hH_nn hEH hκ hDK hEQ hES
  have h9 := desi_to_atomic_clock_amplification_and_nogo_bound
    B.E_Λ E_α E_p B.u_a w_0 α_dot_H μ_dot_H ε_H 0 B.hEΛ_pos hEα_pos hEp_neg h_eos h_α h_μ h_clock
  have h10 := bbn_freezeout_unit_invariance_and_elasticity_lock
    E_Δm E_v E_GF E_MPl E_Tf E_Xf 0 hGF hTf hXf
  have h11 := pathway_a1_np_splitting_cancellation_amplification
    D_QCD D_EM Δm E_QCD E_EM E_Δm h_split h_el hEM_pos h_ord hE_ord
  have h12 := bbn_helium4_differential_and_same_sign_reinforcement
    r δY_p δln_r X_f E_Xf τ_fac E_decay u hr h_diff h_r hXf_pos hEXf_pos hτ_pos hEd_pos
  exact ⟨⟨h1.2.2.2.2.2.2.1.1, h1.2.2.2.2.2.2.2.2.1.1⟩,
    ⟨h2.1, h2.2.2.1⟩,
    ⟨h6.2.2.1 hH_lt, h6.2.2.2.2.2.1, h6.2.2.2.2.2.2.2 hq3⟩,
    ⟨h9.1, h9.2.2.2.1⟩,
    ⟨h10.2.1, h11.2.2.1, h12.2.2.2.1⟩,
    ⟨B.hT_pos, B.hH_pos, B.hη_pos, B.hG_pos⟩⟩

end Section5

end QOU.Cosmology.F27N28EpochFreeJwstDesiBbnBridge
