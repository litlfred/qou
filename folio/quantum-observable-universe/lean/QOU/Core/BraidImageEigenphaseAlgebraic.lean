/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Tactic

set_option autoImplicit false

/-!
# The two slices of a coefficient family

Algebraic half of `QOU.Transcendental.Nuclear.BraidImageEigenphaseAlgebraic` (per-theorem
transcendental strangler). For a family `p : ℕ → R[X]` and a degree bound `d`, over any
commutative ring: `sliceX p d c` freezes `Y` at `c`, `sliceY p d x` freezes `X` at `x`, and both
evaluate to `∑_{j ≤ d} p_j(x)·cʲ`. The exclusion argument (every non-positive real is attained)
is in the transcendental half.
-/

noncomputable section

namespace QOU.QBeta.BraidImageEigenphase

open Polynomial

variable {R : Type*} [CommRing R]

/-- `R_c(X) = ∑_{j ≤ d} p_j(X) · c^j`, the relation with `Y` frozen at `c`. -/
def sliceX (p : ℕ → R[X]) (d : ℕ) (c : R) : R[X] :=
  ∑ j ∈ Finset.range (d + 1), p j * C (c ^ j)

theorem sliceX_eval (p : ℕ → R[X]) (d : ℕ) (c s : R) :
    (sliceX p d c).eval s = ∑ j ∈ Finset.range (d + 1), (p j).eval s * c ^ j := by
  simp [sliceX, Polynomial.eval_finset_sum]

/-- `S_x(Y) = ∑_{j ≤ d} p_j(x) · Y^j`, the relation with `X` frozen at `x`. -/
def sliceY (p : ℕ → R[X]) (d : ℕ) (x : R) : R[X] :=
  ∑ j ∈ Finset.range (d + 1), monomial j ((p j).eval x)

theorem sliceY_eval (p : ℕ → R[X]) (d : ℕ) (x c : R) :
    (sliceY p d x).eval c = ∑ j ∈ Finset.range (d + 1), (p j).eval x * c ^ j := by
  simp [sliceY, Polynomial.eval_finset_sum, Polynomial.eval_monomial]

theorem sliceY_coeff (p : ℕ → R[X]) (d : ℕ) (x : R) {j : ℕ} (hj : j ≤ d) :
    (sliceY p d x).coeff j = (p j).eval x := by
  classical
  simp only [sliceY, Polynomial.finset_sum_coeff, Polynomial.coeff_monomial]
  rw [Finset.sum_ite_eq' (Finset.range (d + 1)) j fun i => (p i).eval x]
  simp [Finset.mem_range, Nat.lt_succ_of_le hj]

end QOU.QBeta.BraidImageEigenphase

end
