import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.ParSurj

/-!
# Invariant functions are polynomials in `j`: `par_rules`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `par_rules`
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

/-- The parameter under the translation `τ ↦ τ + 1`, and its power. -/
theorem par_rules {n : ℕ} (hn : 0 < n) (τ : ℂ) :
    par n (τ + 1) = cexp (π * I / n) * par n τ ∧ par n τ ^ n = par 1 τ := by
  constructor
  · rw [par, par, ← Complex.exp_add]; congr 1; ring
  · have hn' : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
    rw [par, par, ← Complex.exp_nat_mul]; congr 1; field_simp; simp

end

end MathlibExt.SingularModuli
