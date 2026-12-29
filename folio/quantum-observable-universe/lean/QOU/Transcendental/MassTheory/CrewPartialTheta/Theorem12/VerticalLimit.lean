import QOU.Transcendental.MassTheory.CrewPartialTheta.Theorem12.IntegrableTheta

/-!
# Resurgence of partial theta series: Theorem 1.2: `vertical_limit`

A step of `Theorem12`.

Archimedean step: T2 vertical_limit
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

/-- A vertical limit of the source's series gives one of `Σ n f(n) q^{n²}`. -/
theorem vertical_limit {g : ℤ → ℂ} (a : ℕ) {b : ℕ} (hb : 0 < b) (α : ℚ) {L : ℂ}
    (hL : Tendsto (fun t : ℝ => pts 1 a b g (α + I * t)) (𝓝[>] 0) (𝓝 L)) :
    ∃ L', Tendsto (fun t : ℝ => partialTheta g ((α / b : ℚ) + I * t)) (𝓝[>] 0) (𝓝 L') := by
  have hbr : (0 : ℝ) < b := by exact_mod_cast hb
  have hbc : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have h1 : Tendsto (fun t : ℝ => (b : ℝ) * t) (𝓝[>] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, eventually_nhdsWithin_of_forall fun t ht =>
      mul_pos hbr ht⟩
    have : Continuous fun t : ℝ => (b : ℝ) * t := by fun_prop
    simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
  have h2 : Tendsto (fun t : ℝ => exp (2 * π * I * a * (α / b + I * t))) (𝓝[>] 0)
      (𝓝 (exp (2 * π * I * a * (α / b + I * (0 : ℝ))))) := by
    have : Continuous fun t : ℝ => exp (2 * π * I * a * (α / b + I * t)) := by fun_prop
    exact (this.tendsto 0).mono_left nhdsWithin_le_nhds
  refine ⟨_, (h2.mul (hL.comp h1)).congr fun t => ?_⟩
  have e : ((α : ℂ) + I * ((b : ℝ) * t : ℝ)) / b = α / b + I * t := by push_cast; field_simp
  rw [Function.comp, pts, e, partialTheta, ← mul_assoc, ← exp_add,
    show (2 * π * I * a * (α / b + I * t) + -(2 * π * I * a * (α + I * ((b : ℝ) * t : ℝ)) / b) : ℂ)
      = 0 by push_cast; field_simp; ring, exp_zero, one_mul, Nat.cast_one,
    show (-(1 / 2) : ℝ) = -1 / 2 by ring]
  push_cast; rfl

end QOU.MassTheory.CrewPartialTheta
