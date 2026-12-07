import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.RingTheory.Algebraic.Basic
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# The eigenphase `α = (z − 1)h/2`: what the clasp identity says, and why no algebraic matrix has it

Bean `qou-pdix` (the Q_β ladder eigenphase); owner's plan of 2026-11-29, rank 2. Pure algebra
and number theory; no physical reading.

* `clasp_trace` and `clasp_half_defect`: from `σ² = hσ + 1`, `τ 1 = 1` and `τ σ = z`,
  `τ(σ²) = 1 + hz`, so `(τ(σ²) − (1 + h))/2 = (z − 1)h/2`, and
  `τ(σ² − σ + σ⁻¹) = 1 + (z − 1)h` with `σ⁻¹ = σ − h`. These are rewritings of `α`; they do not
  produce the matrix `M` with `tr M = 2 cos α`, `det M = 1` that the bean asks for.
* `no_rational_matrix_with_eigenphase`: assume the Hermite–Lindemann theorem in the special case
  `e^{i x}` (`x ∈ ℚ`, `x ≠ 0`) is transcendental (Lindemann 1882; cited, passed as the hypothesis
  `hHL`, since Mathlib does not yet have it). Then no rational matrix has trace `2 cos x`, so none
  has spectrum `{e^{±ix}}` (the determinant is not even needed).

Reading (not formalised beyond the statement): at a rational `q > 1`, `z_D = q³/(q² + 1)` and
`h = q − q⁻¹` are rational, so `α(q)` is rational, and any matrix with entries in `ℚ(q)`
(every braid word, every element of `H_n(q)`, every conditional-expectation map built from the
Markov trace) evaluates to a rational matrix. So no such matrix has spectrum `{e^{±iα(q)}}` at any
rational `q` with `α(q) ≠ 0`, and in particular not on an interval of `q`. This extends the
bean's route-3 exclusion (braid words in the seminormal representation) to every operator with
entries in `ℚ(q)`. It leaves open a normalisation outside `ℚ(q)`, which the bean already names.
-/

namespace QOU.QBeta.EigenphaseNoGo

section Clasp

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `τ(σ²) = 1 + h z`. -/
theorem clasp_trace (τ : A →ₗ[R] R) (σ : A) (h z : R)
    (hq : σ * σ = h • σ + 1) (h1 : τ 1 = 1) (hs : τ σ = z) :
    τ (σ * σ) = 1 + h * z := by
  rw [hq, map_add, map_smul, hs, h1, smul_eq_mul, add_comm]

/-- `τ(σ²) − (1 + h) = (z − 1) h`: twice the eigenphase is the clasp's Markov defect from `z = 1`. -/
theorem clasp_half_defect (τ : A →ₗ[R] R) (σ : A) (h z : R)
    (hq : σ * σ = h • σ + 1) (h1 : τ 1 = 1) (hs : τ σ = z) :
    τ (σ * σ) - (1 + h) = (z - 1) * h := by
  rw [clasp_trace τ σ h z hq h1 hs]; ring

/-- `τ(σ² − σ + σ⁻¹) = 1 + (z − 1)h`, with `σ⁻¹ = σ − h`. -/
theorem clasp_combination (τ : A →ₗ[R] R) (σ : A) (h z : R)
    (hq : σ * σ = h • σ + 1) (h1 : τ 1 = 1) (hs : τ σ = z) :
    τ (σ * σ - σ + (σ - h • 1)) = 1 + (z - 1) * h := by
  rw [map_add, map_sub, map_sub, map_smul, clasp_trace τ σ h z hq h1 hs, hs, h1, smul_eq_mul]
  ring

end Clasp

open Complex Polynomial

/-- The Hermite–Lindemann theorem in the case needed: `e^{i x}` is transcendental for rational
`x ≠ 0`. Cited (Lindemann 1882), not proved here. -/
def HermiteLindemannRat : Prop :=
  ∀ x : ℚ, x ≠ 0 → Transcendental ℚ (Complex.exp ((x : ℂ) * I))

/-- `w = e^{ix}` is a root of `w² − (2 cos x) w + 1`. -/
theorem exp_root (x : ℝ) :
    Complex.exp ((x : ℂ) * I) ^ 2 - (2 * Real.cos x : ℂ) * Complex.exp ((x : ℂ) * I) + 1 = 0 := by
  push_cast
  rw [Complex.cos]
  have he : Complex.exp ((x : ℂ) * I) * Complex.exp (-(x : ℂ) * I) = 1 := by
    rw [← Complex.exp_add]; simp
  linear_combination (-1 : ℂ) * he

/-- **No rational `2 × 2` matrix has trace `2 cos x` for rational `x ≠ 0`**,
given Hermite–Lindemann. -/
theorem no_rational_matrix_with_eigenphase (hHL : HermiteLindemannRat)
    (M : Matrix (Fin 2) (Fin 2) ℚ) (x : ℚ) (hx : x ≠ 0)
    (htr : (M.trace : ℝ) = 2 * Real.cos x) : False := by
  apply hHL x hx
  refine ⟨X ^ 2 - C M.trace * X + 1, ?_, ?_⟩
  · intro h0
    have := congrArg (fun p => p.coeff 2) h0
    simp [coeff_one] at this
  · have hroot := exp_root (x : ℝ)
    have hc : ((M.trace : ℚ) : ℂ) = (2 * Real.cos x : ℂ) := by
      have := congrArg (fun r : ℝ => (r : ℂ)) htr
      push_cast at this ⊢
      exact this
    simp only [map_add, map_sub, map_mul, map_pow, aeval_X, aeval_C, map_one,
      eq_ratCast]
    push_cast at hroot
    rw [hc]
    push_cast
    exact hroot

end QOU.QBeta.EigenphaseNoGo
