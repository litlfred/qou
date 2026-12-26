import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Tactic.Ring

/-!
# `x_i − x_j` is not a zero divisor

In a polynomial ring over any commutative ring `K`, in any set of variables, the difference of two
variables is a regular element: the substitution `x_i ↦ x_i + x_j` is invertible and carries it to
the variable `x_i`.
-/

set_option autoImplicit false

namespace MathlibExt.MvPolynomialSubRegular

variable {K : Type*} [CommRing K]

/-- A difference of two variables is a regular element. -/
theorem isRegular_X_sub_X {σ : Type*} [DecidableEq σ] {i j : σ} (h : i ≠ j) :
    IsRegular ((MvPolynomial.X i : MvPolynomial σ K) - MvPolynomial.X j) := by
  let e : K → MvPolynomial σ K →ₐ[K] MvPolynomial σ K := fun c =>
    MvPolynomial.aeval (Function.update MvPolynomial.X i
      (MvPolynomial.X i + MvPolynomial.C c * MvPolynomial.X j))
  have hj : ∀ c, e c (MvPolynomial.X j) = MvPolynomial.X j := fun c => by
    simp [e, Function.update_of_ne h.symm]
  have hi : ∀ c, e c (MvPolynomial.X i) = MvPolynomial.X i + MvPolynomial.C c * MvPolynomial.X j :=
    fun c => by simp [e]
  have hinv : ∀ p, e (-1) (e 1 p) = p := by
    intro p
    have : (e (-1)).comp (e 1) = AlgHom.id K _ := by
      refine MvPolynomial.algHom_ext fun k => ?_
      rcases eq_or_ne k i with rfl | hk
      · simp [hi, hj]
      · simp [e, Function.update_of_ne hk]
    exact congrArg (fun φ => φ p) this
  have hl : IsLeftRegular ((MvPolynomial.X i : MvPolynomial σ K) - MvPolynomial.X j) := by
    intro a b hab
    have h1 := congrArg (e 1) hab
    simp only [map_mul, map_sub, hi, hj, map_one, one_mul, add_sub_cancel_right] at h1
    rw [← hinv a, ← hinv b, MvPolynomial.isRegular_X.left h1]
  exact ⟨hl, hl.right_of_commute (Commute.all _)⟩

end MathlibExt.MvPolynomialSubRegular
