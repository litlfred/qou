import Mathlib.LinearAlgebra.Matrix.PosDef

/-!
# The PawLei inner product is positive definite

Content block `prop:pawlowski-leitner-inner-product`. After the fibre functor,
an intertwiner `φ : V_j → V_{1/2}^{⊗n}` is a matrix with `m = 2j + 1` columns,
and `⟨φ, ψ⟩ = tr(φ† ψ)`. Over any commutative star-ordered ring without zero
divisors (ring-first; `ℂ` is one), this form is conjugate-symmetric and
positive definite on all matrices, hence on the intertwiners. For isometric
inclusions with orthogonal images (`T_λ† T_μ = δ_{λμ} · id`), the Gram matrix
is `δ_{λμ} (2j + 1)`.
-/

set_option linter.unusedSectionVars false

namespace QOU.PawLeiInnerProduct

open Matrix

variable {R : Type*} [CommRing R] [PartialOrder R] [StarRing R] [StarOrderedRing R]
  [NoZeroDivisors R] {N m : Type*} [Fintype N] [Fintype m]

/-- The PawLei pairing `⟨φ, ψ⟩ = tr(φ† ψ)`. -/
def pl (φ ψ : Matrix N m R) : R := (φᴴ * ψ).trace

/-- Conjugate symmetry. -/
theorem pl_conj (φ ψ : Matrix N m R) : star (pl φ ψ) = pl ψ φ := by
  rw [pl, pl, ← trace_conjTranspose, conjTranspose_mul, conjTranspose_conjTranspose]

/-- Positive semi-definiteness. -/
theorem pl_nonneg (φ : Matrix N m R) : 0 ≤ pl φ φ := by
  rw [pl, trace]
  refine Finset.sum_nonneg fun i _ => ?_
  rw [diag_apply, mul_apply]
  exact Finset.sum_nonneg fun k _ => by
    rw [conjTranspose_apply]; exact star_mul_self_nonneg _

/-- Definiteness. -/
theorem pl_eq_zero_iff (φ : Matrix N m R) : pl φ φ = 0 ↔ φ = 0 :=
  trace_conjTranspose_mul_self_eq_zero_iff

/-- Gelfand–Tsetlin orthogonality: isometries with orthogonal images have
Gram matrix `δ · (2j + 1)`. -/
theorem pl_gt [DecidableEq m] {ι : Type*} [DecidableEq ι] (T : ι → Matrix N m R)
    (hT : ∀ a b, (T a)ᴴ * T b = if a = b then 1 else 0) (a b : ι) :
    pl (T a) (T b) = if a = b then (Fintype.card m : R) else 0 := by
  rw [pl, hT]; split_ifs <;> simp

/-- **PawLei inner product.** Conjugate-symmetric, positive definite, and
`δ (2j + 1)` on a Gelfand–Tsetlin family. -/
theorem pawLei_pos_def [DecidableEq m] {ι : Type*} [DecidableEq ι] (T : ι → Matrix N m R)
    (hT : ∀ a b, (T a)ᴴ * T b = if a = b then 1 else 0) :
    (∀ φ ψ : Matrix N m R, star (pl φ ψ) = pl ψ φ) ∧
      (∀ φ : Matrix N m R, 0 ≤ pl φ φ ∧ (pl φ φ = 0 ↔ φ = 0)) ∧
      (∀ a b, pl (T a) (T b) = if a = b then (Fintype.card m : R) else 0) :=
  ⟨pl_conj, fun φ => ⟨pl_nonneg φ, pl_eq_zero_iff φ⟩, pl_gt T hT⟩

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/pawlowski-leitner-inner-product.ts
end QOU.PawLeiInnerProduct
