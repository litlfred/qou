import QOU.MassTheory.ColourCubicRootMotion
import Mathlib.Analysis.Calculus.ImplicitContDiff
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The square-root solution of the colour cubic at a branch point is continuous

At a double root `x₀` of `P(·, z₀)` there is a function `y`, continuous on a disc around `0`, with
`y(0) ≠ 0` and `P(x₀ + w y(w), z₀ + w²) = 0`. It is the implicit function of the polynomial `blowUp`
at its simple root. So the two roots of `P(·, z)` near `x₀` are `x₀ ± √(z - z₀) · y(± √(z - z₀))`.

Archimedean step: T1 exists_local_root
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Filter Topology

theorem exists_local_root {x₀ z₀ : ℂ} (h₀ : P x₀ z₀ = 0) (h₁ : PX x₀ z₀ = 0) :
    ∃ (y : ℂ → ℂ) (R : ℝ), 0 < R ∧ y 0 ≠ 0 ∧ ContinuousOn y (Metric.ball 0 R) ∧
      ∀ w ∈ Metric.ball (0 : ℂ) R, P (x₀ + w * y w) (z₀ + w ^ 2) = 0 := by
  have ha : 3 * x₀ + z₀ + 1 ≠ 0 := fun h =>
    (morse_branch_point x₀ z₀ h₀ h₁).1 (by unfold PXX; linear_combination 2 * h)
  obtain ⟨y₀, hy⟩ := IsAlgClosed.exists_pow_nat_eq (-(Pz x₀ z₀) / (3 * x₀ + z₀ + 1)) two_pos
  obtain ⟨hy₀, hF, hd⟩ := blowUp_root (y := y₀) h₀ h₁ (by rw [hy]; field_simp)
  let f : ℂ × ℂ → ℂ := fun p => blowUp x₀ z₀ p.1 p.2
  have hf : ContDiff ℂ 1 f := by unfold f blowUp; fun_prop
  have cdf : ContDiffAt ℂ 1 f (0, y₀) := hf.contDiffAt
  have hder : HasDerivAt (fun y => f (0, y)) (2 * (3 * x₀ + z₀ + 1) * y₀) y₀ := by
    have e : (fun y => f (0, y)) = fun y => (3 * x₀ + z₀ + 1) * y ^ 2 + Pz x₀ z₀ := by
      funext y; simp only [f, blowUp]; ring
    rw [e]
    have := ((hasDerivAt_pow 2 y₀).const_mul (3 * x₀ + z₀ + 1)).add_const (Pz x₀ z₀)
    convert this using 1
    push_cast; ring
  have hinv : (fderiv ℂ f (0, y₀) ∘L .inr ℂ ℂ ℂ).IsInvertible := by
    have hc : HasFDerivAt (fun y => f (0, y)) (fderiv ℂ f (0, y₀) ∘L .inr ℂ ℂ ℂ) y₀ :=
      (cdf.differentiableAt (by norm_num)).hasFDerivAt.comp y₀ (hasFDerivAt_prodMk_right (0 : ℂ) y₀)
    rw [hc.unique hder.hasFDerivAt]
    refine ⟨ContinuousLinearEquiv.unitsEquivAut ℂ (Units.mk0 _ hd), ?_⟩
    ext; simp
  set y := cdf.implicitFunction one_ne_zero hinv
  have h1 : ∀ᶠ w in 𝓝 (0 : ℂ), f (w, y w) = f (0, y₀) :=
    cdf.eventually_apply_implicitFunction one_ne_zero hinv
  have h2 : ∀ᶠ w in 𝓝 (0 : ℂ), ContinuousAt y w :=
    ((cdf.contDiffAt_implicitFunction one_ne_zero hinv).eventually (by simp)).mono
      fun _ h => h.continuousAt
  obtain ⟨R, hR, hb⟩ := Metric.eventually_nhds_iff_ball.mp (h1.and h2)
  refine ⟨y, R, hR, ?_, fun w hw => (hb w hw).2.continuousWithinAt, fun w hw => ?_⟩
  · rw [show y 0 = y₀ from cdf.implicitFunction_apply_self one_ne_zero hinv]; exact hy₀
  · rw [P_blowUp h₀ h₁]
    have := (hb w hw).1
    rw [show f (0, y₀) = 0 from hF] at this
    rw [show blowUp x₀ z₀ w (y w) = 0 from this, mul_zero]

end QOU.Mass.RootHalfTurn
