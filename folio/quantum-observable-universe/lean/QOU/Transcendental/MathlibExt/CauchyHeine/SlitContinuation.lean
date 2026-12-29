import QOU.Transcendental.MathlibExt.CauchyHeine.LaplaceSlit

/-!
# Slit continuations exist

One step of the chain in `SeveralSaddles.lean`. The statement of `laplace_slit` in the form in which it is used for a
family of functions: the rays `iℝ₊` and `−iℝ₊` are treated together, with a sign `σ`.

Archimedean step: T3 exists_isSlitContinuation
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- `Φ` continues the Laplace integral of `F` over `−ℝ₊` to the slit plane, and it gives the Laplace integrals over
`iℝ₊` and `−iℝ₊` up to entire functions. -/
def IsSlitContinuation (r : ℝ) (F Φ : ℂ → ℂ) : Prop :=
  DifferentiableOn ℂ Φ slitPlane ∧
    (∀ δ : ℂ, 0 < δ.re → ∫ t in Ioc 0 r, F (-(t : ℂ)) * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) = Φ δ) ∧
    ∃ k : ℤˣ → ℂ → ℂ, (∀ σ, Differentiable ℂ (k σ)) ∧ ∀ (σ : ℤˣ) (ζ : ℂ), ζ.im < 0 →
      ∫ t in Ioc 0 r, F (t * (((σ : ℤ) : ℂ) * I)) * (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        -(((σ : ℤ) : ℂ) * I) * Φ (((σ : ℤ) : ℂ) * ζ) + k σ (((σ : ℤ) : ℂ) * ζ)

/-- **Every function that is holomorphic on the left half disc, with at most a power growth at `0`, has a slit
continuation.** -/
theorem exists_isSlitContinuation {r C : ℝ} {K : ℕ} {F : ℂ → ℂ} (hr : 0 < r)
    (dF : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ F τ)
    (hC : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → ‖τ ^ K * F τ‖ ≤ C) : ∃ Φ : ℂ → ℂ, IsSlitContinuation r F Φ := by
  obtain ⟨Φ, k, l, dΦ, dk, dl, e0, e1, e2⟩ := laplace_slit hr dF hC
  refine ⟨Φ, dΦ, e0, fun σ => if σ = 1 then k else l, fun σ => by simp only; split_ifs <;> assumption, fun σ ζ hζ => ?_⟩
  rcases Int.units_eq_one_or σ with rfl | rfl
  · simpa using e1 ζ hζ
  · have h := e2 (-ζ) (by rw [neg_im]; linarith)
    have n : (-1 : ℤˣ) ≠ 1 := by decide
    rw [neg_mul_neg] at h
    simp only [Units.val_neg, Units.val_one, Int.cast_neg, Int.cast_one, neg_one_mul, neg_neg, if_neg n]
    exact h

end Complex.CauchyHeine
