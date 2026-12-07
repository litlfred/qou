import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Positivity

/-!
# Block step of `prop:markov-gram-star-positive` (partial backing)

Steps 3–4 of the narrative proof, in block form: on a direct sum of full matrix algebras over
an ordered commutative ring, with the star acting as the transpose, a trace
`tr(a) = Σ_λ y_λ tr(A_λ)` gives `tr(a a*) = Σ_λ y_λ Σ_{r,s} (A_λ)_{rs}²`; it is `≥ 0` when
every `y_λ ≥ 0`, and it vanishes exactly when every block with `y_λ > 0` vanishes.

NOT proved here: that `H_3(q)` at real `q > 0` is isomorphic to `M_1 ⊕ M_2 ⊕ M_1` with the
Hecke star going to the transpose (Hoefsmit orthogonal model), nor the values of the three
weights at `z = q³/(q²+1)`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/markov-gram-star-positive.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.MarkovGramStarPositive

open Matrix Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {ι : Type*} [Fintype ι] {d : ι → Type*} [∀ i, Fintype (d i)]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- `tr(A Aᵀ) = Σ_{r,s} A_{rs}²`. -/
theorem trace_mul_transpose_eq {n : Type*} [Fintype n] (A : Matrix n n R) :
    (A * Aᵀ).trace = ∑ r, ∑ s, A r s ^ 2 := by
  simp [Matrix.trace, Matrix.mul_apply, sq]

/-- The weighted star form `Σ_λ y_λ tr(A_λ A_λᵀ)`. -/
def starForm (y : ι → R) (A : ∀ i, Matrix (d i) (d i) R) : R :=
  ∑ i, y i * (A i * (A i)ᵀ).trace

/-- **Block step.** If every `y_λ ≥ 0` then the star form is `≥ 0`, and it vanishes iff every
block with `y_λ > 0` is zero. -/
theorem starForm_nonneg_and_kernel (y : ι → R) (hy : ∀ i, 0 ≤ y i)
    (A : ∀ i, Matrix (d i) (d i) R) :
    0 ≤ starForm y A ∧ (starForm y A = 0 ↔ ∀ i, 0 < y i → A i = 0) := by
  have hterm : ∀ i, 0 ≤ y i * (A i * (A i)ᵀ).trace := fun i => by
    rw [trace_mul_transpose_eq]
    exact mul_nonneg (hy i) (Finset.sum_nonneg fun r _ => Finset.sum_nonneg fun s _ => sq_nonneg _)
  refine ⟨Finset.sum_nonneg fun i _ => hterm i, ?_⟩
  unfold starForm
  rw [Finset.sum_eq_zero_iff_of_nonneg fun i _ => hterm i]
  constructor
  · intro h i hi
    have h0 := h i (Finset.mem_univ i)
    rw [trace_mul_transpose_eq] at h0
    have hs : ∑ r, ∑ s, A i r s ^ 2 = 0 :=
      (mul_eq_zero.mp h0).resolve_left (ne_of_gt hi)
    ext r s
    have hr := (Finset.sum_eq_zero_iff_of_nonneg (fun r _ =>
      Finset.sum_nonneg fun s _ => sq_nonneg (A i r s))).mp hs r (Finset.mem_univ r)
    have hrs := (Finset.sum_eq_zero_iff_of_nonneg (fun s _ => sq_nonneg (A i r s))).mp hr s
      (Finset.mem_univ s)
    simpa using pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hrs
  · intro h i _
    rcases (hy i).lt_or_eq with hi | hi
    · rw [h i hi]; simp
    · rw [← hi, zero_mul]

end QOU.MassTheory.Backing.MarkovGramStarPositive
