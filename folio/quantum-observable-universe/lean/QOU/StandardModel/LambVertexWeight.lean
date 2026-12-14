/-
  The chiral photon vertex is invisible to a cyclic trace on the electron word.

  For any cyclic function `tr : A → R` on a ring `A` (a trace; no linearity is used) and any `σ₀ : A`,
  `σ₁ : Aˣ` satisfying the braid relation `σ₀σ₁σ₀ = σ₁σ₀σ₁`,
    `tr (σ₀σ₁σ₀ · σ₀σ₁⁻¹) = tr (σ₀σ₁σ₀)`.
  So the vertex weight `κ = tr(e·V) / tr(e)` of the electron `e = σ₀σ₁σ₀` and the
  photon vertex `V = σ₀σ₁⁻¹` is `1` at every `q`, for every Markov trace: the
  dipole vertex of the Lamb-shift loop carries no `q`-correction. Neither the Hecke
  relation nor any trace normalisation nor linearity of the trace is used.

  Probe: computations/probes/lamb_pa_norm/ (exact in Q(q), convention D: κ = 1).
-/
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Units.Basic

namespace QOU.StandardModel.LambVertexWeight

variable {R A : Type*} [Ring A]

/-- Braid relation moved through `σ₁`: `σ₁⁻¹ σ₀ σ₁ σ₀ = σ₀ σ₁`. -/
theorem inv_conj_braid (σ₀ : A) (σ₁ : Aˣ)
    (hbr : σ₀ * σ₁ * σ₀ = (σ₁ : A) * σ₀ * σ₁) :
    ((σ₁⁻¹ : Aˣ) : A) * σ₀ * σ₁ * σ₀ = σ₀ * σ₁ := by
  have h : ((σ₁⁻¹ : Aˣ) : A) * (σ₀ * σ₁ * σ₀) = ((σ₁⁻¹ : Aˣ) : A) * ((σ₁ : A) * σ₀ * σ₁) := by
    rw [hbr]
  simpa [mul_assoc, Units.inv_mul_cancel_left] using h

/-- **The chiral vertex is trace-invisible on the electron word.** -/
theorem trace_electron_vertex (tr : A → R) (htr : ∀ a b : A, tr (a * b) = tr (b * a))
    (σ₀ : A) (σ₁ : Aˣ) (hbr : σ₀ * σ₁ * σ₀ = (σ₁ : A) * σ₀ * σ₁) :
    tr (σ₀ * σ₁ * σ₀ * (σ₀ * ((σ₁⁻¹ : Aˣ) : A))) = tr (σ₀ * σ₁ * σ₀) := by
  have hc := htr (σ₀ * σ₁ * σ₀ * σ₀) ((σ₁⁻¹ : Aˣ) : A)
  have e1 : σ₀ * σ₁ * σ₀ * (σ₀ * ((σ₁⁻¹ : Aˣ) : A))
      = σ₀ * σ₁ * σ₀ * σ₀ * ((σ₁⁻¹ : Aˣ) : A) := by simp only [mul_assoc]
  have e2 : ((σ₁⁻¹ : Aˣ) : A) * (σ₀ * σ₁ * σ₀ * σ₀)
      = (((σ₁⁻¹ : Aˣ) : A) * σ₀ * σ₁ * σ₀) * σ₀ := by simp only [mul_assoc]
  rw [e1, hc, e2, inv_conj_braid σ₀ σ₁ hbr]

end QOU.StandardModel.LambVertexWeight
