import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.AbsSphDegLe
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.NormSqLeOfSquare
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.SqrtQMulSelf
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.SqrtQRe

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: `sphDeg_half`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

Archimedean step: T2 `sphDeg_half`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A map into the half sphere around `1` has degree zero. -/
lemma sphDeg_half {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) (h : ∀ x, 0 ≤ (f x).re) : sphDeg f = 0 := by
  obtain ⟨c, c0, hc⟩ : ∃ c : ℝ, 0 < c ∧ 2 * c ^ 2 = 1 := ⟨√(1 / 2), by positivity, by rw [Real.sq_sqrt (by norm_num)]; norm_num⟩
  have c1 : c < 1 := by nlinarith
  have key : ∀ (n : ℕ) (f : E3 → ℍ[ℝ]) (B : ℝ), ContDiff ℝ 1 f → IsPer f → (∀ x, ‖f x‖ = 1) → (∀ x, 0 ≤ (f x).re) → (∀ i x, ‖pDer f i x‖ ≤ B) →
      |sphDeg f| ≤ (2 * π ^ 2)⁻¹ * B ^ 3 * c ^ n := by
    intro n
    induction n with
    | zero => intro f B _ _ h1 _ hB; simpa using abs_sphDeg_le h1 hB
    | succ n ih =>
      intro f B hf p h1 h hB
      have g1 : ∀ x, ‖sqrtQ (f x)‖ = 1 := fun x => norm_nrmQ (one_add_ne (h x))
      have hg : ContDiff ℝ 1 fun x => sqrtQ (f x) := contDiff_iff_contDiffAt.2 fun x =>
        ((contDiffAt_nrmQ (one_add_ne (h x))).of_le (by norm_num)).comp x (contDiffAt_const.add hf.contDiffAt)
      have pg : IsPer fun x => sqrtQ (f x) := fun x i => by simp only [p x i]
      have e : (fun x => sqrtQ (f x) * sqrtQ (f x)) = f := funext fun x => sqrtQ_mul_self (h1 x) (h x)
      have d := sphDeg_mul hg hg pg pg g1 g1
      rw [e] at d
      have hB' : ∀ i x, ‖pDer (fun x => sqrtQ (f x)) i x‖ ≤ c * B := fun i x => by
        have dg := hg.differentiable le_rfl x
        have e2 := pDer_mul dg dg i
        rw [e] at e2
        have im := isIm_logL hg g1 i x
        simp only [IsIm, logL, Quaternion.re_mul, Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star] at im
        have k := norm_sq_le_of_square (b := pDer (fun x => sqrtQ (f x)) i x) (g1 x) (sqrtQ_re (h1 x) (h x)).2 (by linarith)
        rw [← e2] at k
        have B0 := (norm_nonneg _).trans (hB i x)
        refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
        have := pow_le_pow_left₀ (norm_nonneg _) (hB i x) 2
        nlinarith
      have := ih _ (c * B) hg pg g1 (fun x => (sqrtQ_re (h1 x) (h x)).1) hB'
      rw [d, ← two_mul, abs_mul, abs_two]
      calc _ ≤ 2 * ((2 * π ^ 2)⁻¹ * (c * B) ^ 3 * c ^ n) := by linarith
        _ = (2 * c ^ 2) * ((2 * π ^ 2)⁻¹ * B ^ 3 * c ^ (n + 1)) := by ring
        _ = _ := by rw [hc, one_mul]
  obtain ⟨B, -, hB⟩ := IsPer.bounded (f := fderiv ℝ f) (fun y j => by
    rw [← fderiv_comp_add_right (𝕜 := ℝ) (f := f), funext fun y => p y j]) (hf.continuous_fderiv le_rfl)
  have t : Tendsto (fun n : ℕ => (2 * π ^ 2)⁻¹ * B ^ 3 * c ^ n) atTop (𝓝 0) := by
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one c0.le c1).const_mul ((2 * π ^ 2)⁻¹ * B ^ 3)
    rwa [mul_zero] at this
  exact abs_eq_zero.1 (le_antisymm (ge_of_tendsto' t fun n => key n f B hf p h1 h fun i x => (norm_pDer_le f i x).trans (hB x)) (abs_nonneg _))

end QOU.TripleLinking
