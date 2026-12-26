import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# Backing for `prop:sl2-prolongation-recurrence`

Hypothesis (P): the prolonged periods are `a n = φ(Bⁿ v₀)` for a `2 × 2`
operator `B` on the `W`-isotypic Hodge plane `R²`, a fixed `v₀` and a linear
period functional `φ`. The Gauss–Manin monodromy preserves the restricted
cup-product form, a non-degenerate alternating form `Ω = !![0, w; -w, 0]`
(`w` a unit), i.e. `Bᵀ Ω B = Ω`. Then

* `det B = 1` (since `Bᵀ Ω B = det B • Ω` for a `2 × 2` alternating `Ω`);
* Cayley–Hamilton reads `B² = τ • B − 1`, `τ = tr B`, so the kernel is
  `x² − τ x + 1`;
* `a (n + 2) = τ · a (n + 1) − a n` for every `n`.

That the cup-product form is preserved and non-degenerate on the plane is the
geometric input; here it is the hypothesis `hpres`/`hw`. Base ring: any
commutative ring.

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/sl2-prolongation-recurrence.md
-/

namespace QOU.MassTheory.Backing.Sl2ProlongationRecurrence

open Matrix

variable {R : Type*} [CommRing R]

/-- For a `2 × 2` matrix and the standard alternating form with entry `w`,
`Bᵀ Ω B = det B • Ω`. -/
theorem transpose_mul_alt_mul (B : Matrix (Fin 2) (Fin 2) R) (w : R) :
    Bᵀ * !![0, w; -w, 0] * B = B.det • !![0, w; -w, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.det_fin_two] <;> ring

/-- Cayley–Hamilton for `2 × 2` matrices. -/
theorem cayley_hamilton_two (B : Matrix (Fin 2) (Fin 2) R) :
    B ^ 2 = B.trace • B - B.det • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sq, Matrix.mul_apply, Fin.sum_univ_two, Matrix.det_fin_two,
      Matrix.trace_fin_two] <;> ring

/-- **`prop:sl2-prolongation-recurrence`.** If `B` preserves a non-degenerate
alternating form on the rank-2 plane, then `det B = 1`, `B² = τ B − 1` with
`τ = tr B`, and the periods `a n = φ(Bⁿ v₀)` satisfy
`a (n+2) = τ a (n+1) − a n` for all `n`. -/
theorem sl2_prolongation_recurrence (B : Matrix (Fin 2) (Fin 2) R) (w : R)
    (hw : IsUnit w) (hpres : Bᵀ * !![0, w; -w, 0] * B = !![0, w; -w, 0])
    (φ : (Fin 2 → R) →ₗ[R] R) (v₀ : Fin 2 → R) :
    B.det = 1 ∧ B ^ 2 = B.trace • B - 1 ∧
      ∀ n : ℕ, φ ((B ^ (n + 2)).mulVec v₀)
        = B.trace * φ ((B ^ (n + 1)).mulVec v₀) - φ ((B ^ n).mulVec v₀) := by
  have hdet : B.det = 1 := by
    have h := congrArg (fun M : Matrix (Fin 2) (Fin 2) R => M 0 1)
      ((transpose_mul_alt_mul B w).symm.trans hpres)
    simp only [Matrix.smul_apply, smul_eq_mul] at h
    simp at h
    have h' : B.det * w = 1 * w := by rw [one_mul]; exact h
    exact hw.mul_right_cancel h'
  have hCH : B ^ 2 = B.trace • B - 1 := by
    rw [cayley_hamilton_two, hdet, one_smul]
  refine ⟨hdet, hCH, fun n => ?_⟩
  have hpow : B ^ (n + 2) = B.trace • B ^ (n + 1) - B ^ n := by
    rw [pow_add, hCH, mul_sub, mul_one, mul_smul_comm, ← pow_succ]
  rw [hpow, Matrix.sub_mulVec, Matrix.smul_mulVec, map_sub, map_smul, smul_eq_mul]

end QOU.MassTheory.Backing.Sl2ProlongationRecurrence
