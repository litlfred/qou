import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.NormParLt

/-!
# Invariant functions are polynomials in `j`: `par_surj`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `par_surj`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology ModularForm ModularGroup CongruenceSubgroup Polynomial
open scoped Real MatrixGroups Manifold

namespace MathlibExt.SingularModuli

noncomputable section

variable {f g : ℂ → ℂ}

theorem par_surj {n : ℕ} (hn : 0 < n) {z : ℂ} (hz : z ≠ 0) (hz1 : ‖z‖ < 1) :
    ∃ τ : ℂ, 0 < τ.im ∧ par n τ = z := by
  have hn' : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
  refine ⟨n * Complex.log z / (π * I), ?_, ?_⟩
  · have : (n * Complex.log z / (π * I) : ℂ) = ((n / π : ℝ) : ℂ) * (-I * Complex.log z) := by
      push_cast; field_simp; rw [I_sq]; ring
    rw [this, im_ofReal_mul]
    refine mul_pos (by positivity) ?_
    have := Real.log_neg (norm_pos_iff.2 hz) hz1
    simpa [Complex.log_re] using this
  · rw [par, show (π * I * (n * Complex.log z / (π * I)) / n : ℂ) = Complex.log z by
      field_simp, Complex.exp_log hz]

end

end MathlibExt.SingularModuli
