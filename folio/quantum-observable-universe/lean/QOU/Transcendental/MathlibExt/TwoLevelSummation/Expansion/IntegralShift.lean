import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation

/-!
# The first transform and the expansion of the sum: `integral_shift`

A step of `Expansion`.

Archimedean step: T2 integral_shift
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- The term `n` of the `q`-Borel transform of the square, `p = e^ℓ`: `p^(-2n²) ξ^(2n) g(p^(-2n)
ξ)`. -/
noncomputable def borelTerm (ℓ u : ℂ) (n : ℕ) : ℂ :=
  (Complex.exp ℓ ^ (2 * n ^ 2))⁻¹ * (Complex.exp u ^ (2 * n) * cay (u - (2 * n : ℕ) * ℓ))

/-- A function on the path may be moved by a multiple of `ℓ`. -/
theorem integral_shift {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (k : ℂ → E) (n : ℕ) :
    ∫ s, k (L.ω s - n * L.ℓ) ∂μ = ∫ s, k (L.ω s) ∂μ ∧
      (Integrable (fun s => k (L.ω s)) μ → Integrable (fun s => k (L.ω s - n * L.ℓ)) μ) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have e : ∀ s, L.ω (L.τ s) - (n + 1 : ℕ) * L.ℓ = L.ω s - n * L.ℓ := fun s => by
      rw [L.ω_τ]; push_cast; ring
    constructor
    · rw [← ih.1, ← L.τ_mp.integral_comp' (g := fun s => k (L.ω s - (n + 1 : ℕ) * L.ℓ))]
      refine integral_congr_ae (.of_forall fun s => ?_)
      simp only [e]
    · intro hk
      refine (L.τ_mp.integrable_comp_emb L.τ.measurableEmbedding).1
          ((ih.2 hk).congr (.of_forall fun s => ?_))
      simp only [Function.comp, e]

end MathlibExt.TwoLevel.LaplaceKernel
