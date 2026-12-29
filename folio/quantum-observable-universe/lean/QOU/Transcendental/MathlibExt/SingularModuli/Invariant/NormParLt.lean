import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.NormPar

/-!
# Invariant functions are polynomials in `j`: `norm_par_lt`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `norm_par_lt`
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

theorem norm_par_lt {n : ℕ} (hn : 0 < n) {τ : ℂ} (h : 0 < τ.im) : ‖par n τ‖ < 1 := by
  rw [norm_par, Real.exp_lt_one_iff, neg_lt_zero]
  positivity

end

end MathlibExt.SingularModuli
