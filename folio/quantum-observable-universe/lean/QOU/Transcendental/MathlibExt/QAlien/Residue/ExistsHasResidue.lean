import Mathlib.Analysis.Complex.CauchyIntegral
import QOU.Transcendental.MathlibExt.QAlien.MeroTools
import Mathlib.Analysis.Calculus.FDeriv.Analytic


/-!
# Residues of meromorphic functions: `exists_hasResidue`

A step of `Residue`.

Archimedean step: T1 exists_hasResidue
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology Metric Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F]

/-- `R` is the residue of `f` at `c`: the integral of `f` over every small circle around `c`,
divided by `2πi`, is `R`. -/
def HasResidue (f : ℂ → E) (c : ℂ) (R : E) : Prop :=
  ∀ᶠ r in 𝓝[>] (0 : ℝ), ((2 * Real.pi * Complex.I : ℂ)⁻¹ • ∮ z in C(c, r), f z) = R

/-- A meromorphic function has a residue. -/
theorem exists_hasResidue [CompleteSpace E] {f : ℂ → E} {c : ℂ} (hf : MeromorphicAt f c) :
    ∃ R, HasResidue f c R := by
  obtain ⟨ε, hε, h⟩ := Metric.eventually_nhds_iff_ball.1
    (eventually_nhdsWithin_iff.1 hf.eventually_analyticAt)
  have key : ∀ r s : ℝ, 0 < r → r ≤ s → s < ε → (∮ z in C(c, s), f z) = ∮ z in C(c, r), f z := by
    intro r s hr hrs hs
    have hne : ∀ {z : ℂ}, z ∉ ball c r → z ≠ c := fun hz h => hz (h ▸ mem_ball_self hr)
    refine Complex.circleIntegral_eq_of_differentiable_on_annulus_off_countable hr hrs
      countable_empty (fun z hz => ?_) fun z hz => ?_
    · exact (h z (mem_ball.2 ((mem_closedBall.1 hz.1).trans_lt hs))
        (hne hz.2)).continuousAt.continuousWithinAt
    · exact (h z (mem_ball.2 ((mem_ball.1 hz.1.1).trans hs))
        (hne fun h => hz.1.2 (ball_subset_closedBall h))).differentiableAt
  refine ⟨(2 * Real.pi * Complex.I : ℂ)⁻¹ • ∮ z in C(c, ε / 2), f z, ?_⟩
  filter_upwards [Ioc_mem_nhdsGT (half_pos hε)] with r hr
  rw [key r (ε / 2) hr.1 hr.2 (half_lt_self hε)]

end MathlibExt.QAlien
