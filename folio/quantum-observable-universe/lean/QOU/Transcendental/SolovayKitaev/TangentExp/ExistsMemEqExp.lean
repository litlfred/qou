import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.SolovayKitaev.TangentLimit
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.ExpLog.Basic
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Unitary
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Instances
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Analysis.CStarAlgebra.Spectrum
import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Analysis.InnerProductSpace.Trace
import Mathlib.LinearAlgebra.Eigenspace.Minpoly

/-!
# exists mem eq exp

**A closed subgroup contains the exponentials of its tangent directions.**

One step of `TangentExp.lean`.

Archimedean step: T3 `exists_mem_eq_exp`
-/

namespace QOU.InformationTheory

open Filter Topology

/-- **A closed subgroup contains the exponentials of its tangent directions.** -/
theorem exists_mem_eq_exp {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡] {K : Subgroup (unitary 𝓡)}
    (hK : IsClosed (K : Set (unitary 𝓡))) {X : 𝓡} (hX : X ∈ tangentSpace K) :
    ∃ g ∈ K, (g : 𝓡) = NormedSpace.exp X := by
  letI : NormedAlgebra ℚ 𝓡 := NormedAlgebra.restrictScalars ℚ ℂ 𝓡
  have hsk := star_eq_neg_of_mem_tangentSpace hX
  have hu : ∀ t : ℝ, NormedSpace.exp (t • X) ∈ unitary 𝓡 := fun t =>
    NormedSpace.exp_mem_unitary_of_mem_skewAdjoint (skewAdjoint.mem_iff.2 (by
      rw [star_smul, star_trivial t, hsk, smul_neg]))
  obtain ⟨c, hc, H⟩ := hX
  choose g hg hgt using fun j : ℕ => H (1 / ((j : ℝ) + 1))
  -- the exponential is linear to first order
  have hexp : Tendsto (fun j : ℕ => ((j : ℝ) + 1) *
      ‖(g j : 𝓡) - NormedSpace.exp ((1 / ((j : ℝ) + 1)) • X)‖) atTop (𝓝 0) := by
    have h1 := (hasFDerivAt_exp_zero (𝕂 := ℂ) (𝔸 := 𝓡)).isLittleO
    have h2 : Tendsto (fun j : ℕ => (1 / ((j : ℝ) + 1)) • X) atTop (𝓝 0) := by
      simpa using (tendsto_one_div_add_atTop_nhds_zero_nat : Tendsto (fun j : ℕ => 1 / ((j : ℝ) + 1)) _ _).smul_const X
    have h3 := h1.comp_tendsto h2
    have h4 : Tendsto (fun j : ℕ => ((j : ℝ) + 1) *
        ‖NormedSpace.exp ((1 / ((j : ℝ) + 1)) • X) - 1 - (1 / ((j : ℝ) + 1)) • X‖) atTop (𝓝 0) := by
      rw [Metric.tendsto_atTop]
      intro ε hε
      have h5 := h3.def (show 0 < ε / (‖X‖ + 1) by positivity)
      obtain ⟨N, hN⟩ := eventually_atTop.1 h5
      refine ⟨N, fun j hj => ?_⟩
      have hj0 : (0 : ℝ) < (j : ℝ) + 1 := by positivity
      have h6 := hN j hj
      simp only [Function.comp_apply, sub_zero, NormedSpace.exp_zero,
        ContinuousLinearMap.one_apply] at h6
      rw [Real.dist_0_eq_abs, abs_of_nonneg (by positivity)]
      calc _ ≤ ((j : ℝ) + 1) * (ε / (‖X‖ + 1) * ‖(1 / ((j : ℝ) + 1)) • X‖) := by gcongr
        _ = ε * (‖X‖ / (‖X‖ + 1)) := by
          rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity)]; field_simp
        _ < ε * 1 := by
          gcongr; rw [div_lt_one (by positivity)]; linarith
        _ = ε := mul_one _
    have h7 : Tendsto (fun j : ℕ => c * (1 / ((j : ℝ) + 1))) atTop (𝓝 0) := by
      simpa using (tendsto_one_div_add_atTop_nhds_zero_nat : Tendsto (fun j : ℕ => 1 / ((j : ℝ) + 1)) _ _).const_mul c
    have h8 := h7.add h4
    rw [add_zero] at h8
    refine squeeze_zero (fun j => by positivity) (fun j => ?_) h8
    have hj0 : (0 : ℝ) < (j : ℝ) + 1 := by positivity
    have e : (g j : 𝓡) - NormedSpace.exp ((1 / ((j : ℝ) + 1)) • X) =
        ((g j : 𝓡) - 1 - (1 / ((j : ℝ) + 1)) • X) -
          (NormedSpace.exp ((1 / ((j : ℝ) + 1)) • X) - 1 - (1 / ((j : ℝ) + 1)) • X) := by abel
    rw [e]
    calc _ ≤ ((j : ℝ) + 1) * (c * (1 / ((j : ℝ) + 1)) ^ 2 +
          ‖NormedSpace.exp ((1 / ((j : ℝ) + 1)) • X) - 1 - (1 / ((j : ℝ) + 1)) • X‖) := by
          gcongr; exact (norm_sub_le _ _).trans (add_le_add (hgt j) le_rfl)
      _ = _ := by rw [mul_add]; congr 1; field_simp
  -- powers of unitaries
  have hpow : ∀ (a b : unitary 𝓡) (k : ℕ), ‖(a : 𝓡) ^ k - (b : 𝓡) ^ k‖ ≤ k * ‖(a : 𝓡) - b‖ := by
    intro a b k
    induction k with
    | zero => simp
    | succ k ih =>
      have e : (a : 𝓡) ^ (k + 1) - (b : 𝓡) ^ (k + 1) =
          (a : 𝓡) ^ k * ((a : 𝓡) - b) + ((a : 𝓡) ^ k - (b : 𝓡) ^ k) * b := by
        rw [pow_succ, pow_succ]; noncomm_ring
      have h1 : ‖(a : 𝓡) ^ k‖ = 1 := by have := CStarRing.norm_coe_unitary (a ^ k); simpa using this
      rw [e]
      calc _ ≤ 1 * ‖(a : 𝓡) - b‖ + k * ‖(a : 𝓡) - b‖ * 1 := by
            refine (norm_add_le _ _).trans (add_le_add ((norm_mul_le _ _).trans_eq (by rw [h1]))
              ((norm_mul_le _ _).trans ?_))
            rw [CStarRing.norm_coe_unitary]; gcongr
        _ = _ := by push_cast; ring
  have hlim : Tendsto (fun j : ℕ => ((g j ^ (j + 1) : unitary 𝓡) : 𝓡)) atTop
      (𝓝 (NormedSpace.exp X)) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun _ => norm_nonneg _) (fun j => ?_) hexp
    have hj0 : ((j : ℝ) + 1) ≠ 0 := by positivity
    have e : NormedSpace.exp X = NormedSpace.exp ((1 / ((j : ℝ) + 1)) • X) ^ (j + 1) := by
      rw [← NormedSpace.exp_nsmul, ← Nat.cast_smul_eq_nsmul ℝ, smul_smul]
      push_cast
      rw [mul_one_div_cancel hj0, one_smul]
    rw [e]
    have := hpow (g j) ⟨_, hu (1 / ((j : ℝ) + 1))⟩ (j + 1)
    push_cast at this ⊢
    exact this
  refine ⟨⟨NormedSpace.exp X, by simpa using hu 1⟩, ?_, rfl⟩
  exact hK.mem_of_tendsto (tendsto_subtype_rng.2 hlim)
    (Eventually.of_forall fun j => K.pow_mem (hg j) _)

end QOU.InformationTheory
