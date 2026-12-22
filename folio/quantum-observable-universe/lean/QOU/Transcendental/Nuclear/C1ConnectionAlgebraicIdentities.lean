/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import QOU.Nuclear.C1DeterminantRelation
import QOU.Nuclear.C1RamifiedLeadingBlocks
import QOU.Transcendental.MathlibExt.QGevreyOrder
import QOU.Transcendental.MathlibExt.QGevreyOrder.CauchyMulOrderNoCancellationInsufficient
import QOU.Core.C1ConnectionAlgebraicIdentities

set_option autoImplicit false

/-!
# C1 connection identities: the real place, and bound-form q-Gevrey order

The algebraic part of this module (Casoratian propagation, `p`-ellipticity, rebasing, the
reflection law, the canonical parameter, torus degree under dilation) lives in
`QOU.Core.C1ConnectionAlgebraicIdentities`, over a commutative ring, in the same namespace
`QOU.QBeta.C1ConnectionAlgebra` with the same declaration names (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e; milestone `qou-tnz0`).

This file keeps what names the real or complex place:

1. `norm_chi_real`: over `ℂ` with complex conjugation, a connection matrix at a real point has
   `‖χ‖ = 1` (the reflection law of Core, read through the norm);
2. `norm_connDivisorAlpha_eq_q_three_quarters`: the divisor modulus `‖t₂ / T_θ‖ = q^{3/4}`
   (a real power);
3. `c1_third_singular_site_torusDeg_neg_one`: the third singular site `x = q⁻²` of
   `QOU.QBeta.detA` (a field-valued determinant) has torus degree `-1`;
4. §6, RSZ §1.3.2 bound-form q-Gevrey order `IsQGevreyOrderLE` and the lacunary `L_k` order,
   stated with real powers and logarithms.

Archimedean step: T2 isQGevreyOrderLE_of_order_add_eps

-- Ref: [ramis-sauloy-zhang2013] Astérisque 355 §1.3.2, §2.2, §3.3, §5.5 (Ramis–Sauloy–Zhang)
-- Ref: [leitner2026] computations/qbeta/c3_w2_c1_invariant_structure.py
-- Ref: [leitner2026] computations/qbeta/c3_w2_c1_theta_canonical.py

Archimedean step: T3 `isQGevreyOrderLE_of_order_add_eps`. The remaining 2 statement(s) of this file are one per module in the `C1ConnectionAlgebraicIdentities/` chain; import `QOU.Transcendental.Nuclear.C1ConnectionAlgebraicIdentities.LacunarySlopeKCoeffOrderLESharp` for all of them.

-/

namespace QOU.QBeta.C1ConnectionAlgebra

open scoped BigOperators Polynomial
open Polynomial Filter Topology

/-! ## §3. Real-axis unit modulus -/

section ReflectionAndUnitModulus

/-- **Automatic Unit Modulus on `ℝ` (`|χ(x)| = 1`, `c3_w2_c1_invariant_structure.py` §2):**
For `K = ℂ` with `σ = starRingEnd ℂ`, any connection matrix `P` at a real point (`P = J * P̄`)
with nonzero entries has `‖connChi P‖ = 1` identically. -/
theorem norm_chi_real {P : Matrix (Fin 2) (Fin 2) ℂ}
    (hP : P = swapMat2 ℂ * mapMat (starRingEnd ℂ) P)
    (h00 : P 0 0 ≠ 0) (h01 : P 0 1 ≠ 0) (h10 : P 1 0 ≠ 0) (h11 : P 1 1 ≠ 0) :
    ‖connChi P‖ = 1 := by
  have hprod := (chi_reflection_law (starRingEnd ℂ) hP h00.isUnit h01.isUnit h10.isUnit h11.isUnit).2
  have hn := congrArg Norm.norm hprod
  rw [norm_mul, Complex.norm_conj, norm_one] at hn
  have hnn : 0 ≤ ‖connChi P‖ := norm_nonneg _
  nlinarith


end ReflectionAndUnitModulus

/-! ## §4. Divisor modulus `|α| = q^{3/4}` -/

section CanonicalParameterAndDivisorModulus

/-- **Exact Complex Divisor Modulus `‖t₂ / T_θ‖ = q ^ (3 / 4 : ℝ)` (`qou-wgnx` 16th–17th entries):**
At `1 < q` (`q < 5`), where the `0`-side exponent `t₂ : ℂ` satisfies `‖t₂‖² = q - 1`
(`C1ZeroSide.norm_sq_eq_q_sub_one`) and `T_θ > 0` satisfies `q^{3/2} T_θ² = q - 1`, the connection
divisor parameter `α = t₂ / T_θ` has exact modulus `q^{3/4}`. -/
theorem norm_connDivisorAlpha_eq_q_three_quarters {q T_theta : ℝ} {t₂ : ℂ}
    (hq : 1 < q) (hT_pos : 0 < T_theta)
    (ht₂ : ‖t₂‖ ^ 2 = q - 1)
    (hT_eq : q ^ ((3 : ℝ) / 2) * T_theta ^ 2 = q - 1) :
    ‖t₂ / (T_theta : ℂ)‖ = q ^ ((3 : ℝ) / 4) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq1 : q - 1 ≠ 0 := ne_of_gt (sub_pos.mpr hq)
  have hT2 : T_theta ^ 2 ≠ 0 := pow_ne_zero 2 (ne_of_gt hT_pos)
  have hnorm_div : ‖t₂ / (T_theta : ℂ)‖ = ‖t₂‖ / T_theta := by
    rw [norm_div, Complex.norm_real, Real.norm_of_nonneg hT_pos.le]
  have hsq_lhs : (‖t₂‖ / T_theta) ^ 2 = q ^ ((3 : ℝ) / 2) := by
    rw [div_pow, ht₂, ← hT_eq, mul_div_cancel_right₀ _ hT2]
  have hsq_rhs : (q ^ ((3 : ℝ) / 4)) ^ 2 = q ^ ((3 : ℝ) / 2) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hq0.le]
    norm_num
  have hlhs_nn : 0 ≤ ‖t₂‖ / T_theta := div_nonneg (norm_nonneg _) hT_pos.le
  have hrhs_nn : 0 ≤ q ^ ((3 : ℝ) / 4) := Real.rpow_nonneg hq0.le _
  rw [hnorm_div]
  nlinarith [sq_nonneg (‖t₂‖ / T_theta - q ^ ((3 : ℝ) / 4)), hsq_lhs, hsq_rhs]

end CanonicalParameterAndDivisorModulus

/-! ## §5. Third singular site `x = q⁻²` -/

section ThirdSingularSite

/-- **Third singular site `x = q⁻²` has non-removable torus degree `-1` (`qou-qbe9x`):**
1. Evaluating `c1DetANumPoly q / c1DetADenPoly q` at `x` equals `QOU.QBeta.detA q x`;
2. `c1DetADenPoly q` vanishes at `x` iff `x = q⁻²` (representing the identity orbit `[1]` on `E_q`);
3. `torusDeg (c1DetANumPoly q) - torusDeg (c1DetADenPoly q) = -1 ≠ 0`, so no rational gauge
   coboundary `g(q X) / g(X)` (which has torus degree `0` by `torusDeg_comp_scale_eq`) can cancel
   the singularity out of `Kˣ`. -/
theorem c1_third_singular_site_torusDeg_neg_one {K : Type*} [Field K] {q : K}
    (hq : q ≠ 0) (hq1 : q - 1 ≠ 0) :
    c1DetANumPoly q ≠ 0 ∧
    c1DetADenPoly q ≠ 0 ∧
    (∀ x : K, (c1DetANumPoly q).eval x / (c1DetADenPoly q).eval x = QOU.QBeta.detA q x) ∧
    (∀ x : K, (c1DetADenPoly q).eval x = 0 ↔ x = (q ^ 2)⁻¹) ∧
    torusDeg (c1DetANumPoly q) - torusDeg (c1DetADenPoly q) = -1 := by
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
  refine ⟨?_, ?_, fun x => ?_, fun x => ?_, ?_⟩
  · unfold c1DetANumPoly
    exact C_ne_zero.mpr (neg_ne_zero.mpr hq1)
  · intro h0
    have hev := congr_arg (eval 0) h0
    simp [c1DetADenPoly] at hev
  · simp [c1DetANumPoly, c1DetADenPoly, QOU.QBeta.detA]
  · simp only [c1DetADenPoly, eval_sub, eval_mul, eval_C, eval_X, eval_one]
    constructor
    · intro hx
      have hmul : q ^ 2 * x = 1 := sub_eq_zero.mp hx
      exact eq_inv_of_mul_eq_one_right hmul
    · rintro rfl
      rw [mul_inv_cancel₀ hq2, sub_self]
  · have hn_deg : (c1DetANumPoly q).natDegree = 0 := natDegree_C _
    have hn_ntd : (c1DetANumPoly q).natTrailingDegree = 0 := by
      refine natTrailingDegree_eq_zero_of_constantCoeff_ne_zero ?_
      simpa [c1DetANumPoly, sub_eq_zero] using (sub_ne_zero.mp hq1).symm
    have hd_deg : (c1DetADenPoly q).natDegree = 1 := by
      unfold c1DetADenPoly
      compute_degree!
    have hd_ntd : (c1DetADenPoly q).natTrailingDegree = 0 := by
      refine natTrailingDegree_eq_zero_of_constantCoeff_ne_zero ?_
      simp [c1DetADenPoly]
    unfold torusDeg
    rw [hn_deg, hn_ntd, hd_deg, hd_ntd]
    norm_num

end ThirdSingularSite

/-! ## §6. RSZ §1.3.2 Bound-Form `IsQGevreyOrderLE` & Full Lacunary `L_k` Order (`qou-slvl` item 1) -/

section BoundFormQGevrey

open QGevreyOrder

/-- **RSZ Astérisque 355 §1.3.2 big-O bound-form q-Gevrey order (`qou-slvl` item 1):**
`a ∈ ℂ[[z]]_{q; s}` iff `∃ C > 0, ∃ A > 0, ∀ n, ‖a n‖ ≤ C * A^n * q^(s * n² / 2)`.
Unlike the limit form `IsQGevreyOrder`, this handles lacunary sequences (whose vanishing terms have
`log ‖0‖ = 0`) without restricting to a nonzero subsequence. -/
def IsQGevreyOrderLE {K : Type*} [NormedField K] (q s : ℝ) (a : ℕ → K) : Prop :=
  ∃ C > (0 : ℝ), ∃ A > (0 : ℝ), ∀ n : ℕ, ‖a n‖ ≤ C * A ^ n * q ^ (s * (n : ℝ) ^ 2 / 2)

/-- **`IsQGevreyOrder q s a` implies `IsQGevreyOrderLE q (s + ε) a` for every `ε > 0`:**
From `order_eventually_le`, `2 log_q ‖a n‖ / n² ≤ s + ε` holds for all `n ≥ N`, and the finitely
many terms `n < N` are absorbed into `C` with `A = 1`. -/
theorem isQGevreyOrderLE_of_order_add_eps {K : Type*} [NormedField K] {q s : ℝ} {a : ℕ → K}
    (hq : 1 < q) (ha : IsQGevreyOrder q s a) {ε : ℝ} (hε : 0 < ε) :
    IsQGevreyOrderLE q (s + ε) a := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hlogq : 0 < Real.log q := Real.log_pos hq
  have hev := order_eventually_le ha hε
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  set C : ℝ := 1 + ∑ j ∈ Finset.range (max N 1),
      ‖a j‖ / q ^ ((s + ε) * (j : ℝ) ^ 2 / 2) with hCdef
  have hC1 : 1 ≤ C := by
    have hsum_nn : 0 ≤ ∑ j ∈ Finset.range (max N 1),
        ‖a j‖ / q ^ ((s + ε) * (j : ℝ) ^ 2 / 2) :=
      Finset.sum_nonneg fun j _ => div_nonneg (norm_nonneg _) (Real.rpow_pos_of_pos hq0 _).le
    linarith
  have hC_pos : 0 < C := lt_of_lt_of_le zero_lt_one hC1
  refine ⟨C, hC_pos, 1, one_pos, fun n => ?_⟩
  rw [one_pow, mul_one]
  set Qn : ℝ := q ^ ((s + ε) * (n : ℝ) ^ 2 / 2) with hQndef
  have hQn_pos : 0 < Qn := Real.rpow_pos_of_pos hq0 _
  by_cases hn_lt : n < max N 1
  · have hterm_le : ‖a n‖ / Qn ≤ C := by
      have hsingle : ‖a n‖ / q ^ ((s + ε) * (n : ℝ) ^ 2 / 2) ≤ ∑ j ∈ Finset.range (max N 1),
          ‖a j‖ / q ^ ((s + ε) * (j : ℝ) ^ 2 / 2) :=
        Finset.single_le_sum
          (f := fun j => ‖a j‖ / q ^ ((s + ε) * (j : ℝ) ^ 2 / 2))
          (fun j _ => div_nonneg (norm_nonneg _) (Real.rpow_pos_of_pos hq0 _).le)
          (Finset.mem_range.mpr hn_lt)
      rw [hQndef, hCdef]
      linarith
    exact (div_le_iff₀ hQn_pos).mp hterm_le
  · push_neg at hn_lt
    have hnN : N ≤ n := le_trans (le_max_left N 1) hn_lt
    have hn1 : 1 ≤ n := le_trans (le_max_right N 1) hn_lt
    clear_value C
    clear hCdef
    by_cases ha0 : a n = 0
    · rw [ha0, norm_zero]
      exact mul_nonneg hC_pos.le hQn_pos.le
    · have han_pos : 0 < ‖a n‖ := norm_pos_iff.mpr ha0
      have hn2_pos : (0 : ℝ) < (n : ℝ) ^ 2 := by
        have : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn1
        positivity
      have hbd := hN n hnN
      have hbd' : 2 * (Real.log ‖a n‖ / Real.log q) / (n : ℝ) ^ 2 ≤ s + ε := hbd
      have hlog_le : Real.log ‖a n‖ ≤ ((s + ε) * (n : ℝ) ^ 2 / 2) * Real.log q := by
        rw [div_le_iff₀ hn2_pos] at hbd'
        have h2 : (2 * Real.log ‖a n‖) / Real.log q ≤ (s + ε) * (n : ℝ) ^ 2 := by
          rwa [← mul_div_assoc] at hbd'
        rw [div_le_iff₀ hlogq] at h2
        linarith
      have hexp_le : ‖a n‖ ≤ Qn := by
        rw [← Real.exp_log han_pos, hQndef, Real.rpow_def_of_pos hq0, mul_comm (Real.log q)]
        exact Real.exp_le_exp.mpr hlog_le
      clear_value Qn
      clear hQndef
      calc
        ‖a n‖ ≤ Qn := hexp_le
        _ = 1 * Qn := (one_mul Qn).symm
        _ ≤ C * Qn := mul_le_mul_of_nonneg_right hC1 hQn_pos.le


end BoundFormQGevrey
end QOU.QBeta.C1ConnectionAlgebra
