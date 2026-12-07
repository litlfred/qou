import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic
import Mathlib.Tactic.Ring

/-!
# Strand removal that keeps the Temperley–Lieb algebra forces the quantum trace (n = 1)

Setting (named choice N13, attack route).  Write `q = s²` and let `ξ` be the singlet of
`V ⊗ V`, `V = ℂ²`, as the matrix `Xi = !![0, s⁻¹; -s, 0]`, so the Temperley–Lieb generator is
`e = |ξ⟩⟨ξ|` with `e² = (q + q⁻¹) e`.  A strand-removal expectation of the form `id ⊗ ψ`,
`ψ(y) = Tr(A y)` (it is `End(V)`-bimodular, hence of this form), sends `e` to the matrix
`Xi * B * XiT ∈ End(V)` with `B = Aᵀ`, `XiT = Xiᵀ`.  Requiring the image of `TL₂` to lie in `TL₁ = ℂ` means this matrix is
scalar.

* `strandRemoval_scalar_iff` : it is scalar exactly when `A` is diagonal with `b₂₂ = q² b₁₁`,
  i.e. `A ∝ K⁻¹`, the pivotal (quantum-trace) functional.
* `classical_trace_scalar_iff` : the classical trace `A = 1` qualifies exactly when `s⁴ = 1`,
  i.e. `q² = 1`.

This is an algebraic identity over a commutative ring `R` with `s` a unit; `s⁻¹` is
`Ring.inverse s`, so no field and no fraction is used.  It is a derivation of the quantum trace *from*
bimodularity (locality of the removed strand) and from closure of the braid algebra under strand
removal; it is not a derivation of those two hypotheses.
-/

namespace QOU.MassTheory.StrandRemoval

variable {F : Type*} [CommRing F]

/-- The singlet `ξ` of `V ⊗ V` as a `2 × 2` matrix, with `q = s²`. -/
noncomputable def Xi (s : F) : Matrix (Fin 2) (Fin 2) F := !![0, Ring.inverse s; -s, 0]

/-- Its transpose, written out. -/
noncomputable def XiT (s : F) : Matrix (Fin 2) (Fin 2) F := !![0, -s; Ring.inverse s, 0]

/-- Image of `e = |ξ⟩⟨ξ|` under `id ⊗ ψ`, `ψ(y) = Tr(A y)`, where `B = Aᵀ`. -/
noncomputable def removalOfE (s : F) (B : Matrix (Fin 2) (Fin 2) F) : Matrix (Fin 2) (Fin 2) F :=
  Xi s * B * XiT s

theorem removalOfE_entries (s b11 b12 b21 b22 : F) :
    removalOfE s !![b11, b12; b21, b22] =
      !![Ring.inverse s ^ 2 * b22, -(Ring.inverse s * s) * b21;
        -(Ring.inverse s * s) * b12, s ^ 2 * b11] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [removalOfE, Xi, XiT, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem strandRemoval_scalar_iff (s : F) (hs : IsUnit s) (b11 b12 b21 b22 : F) :
    (∃ c : F, removalOfE s !![b11, b12; b21, b22] = c • (1 : Matrix (Fin 2) (Fin 2) F)) ↔
      b12 = 0 ∧ b21 = 0 ∧ b22 = s ^ 4 * b11 := by
  have hu : Ring.inverse s * s = 1 := Ring.inverse_mul_cancel s hs
  rw [removalOfE_entries]
  constructor
  · rintro ⟨c, h⟩
    have h00 := congrFun (congrFun h 0) 0
    have h01 := congrFun (congrFun h 0) 1
    have h10 := congrFun (congrFun h 1) 0
    have h11 := congrFun (congrFun h 1) 1
    simp [hu] at h00 h01 h10 h11
    refine ⟨h10, h01, ?_⟩
    have h : Ring.inverse s ^ 2 * b22 = s ^ 2 * b11 := h00.trans h11.symm
    have h2 : b22 = s ^ 2 * (s ^ 2 * b11) := by
      calc b22 = s ^ 2 * (Ring.inverse s ^ 2 * b22) := by grind
        _ = _ := by rw [h]
    rw [h2]; ring
  · rintro ⟨h12, h21, h22⟩
    refine ⟨s ^ 2 * b11, ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [hu, h12, h21, h22]
    grind

/-- The classical trace is an admissible removal exactly when `q² = s⁴ = 1`. -/
theorem classical_trace_scalar_iff (s : F) (hs : IsUnit s) :
    (∃ c : F, removalOfE s !![1, 0; 0, 1] = c • (1 : Matrix (Fin 2) (Fin 2) F)) ↔
      s ^ 4 = 1 := by
  rw [strandRemoval_scalar_iff s hs]
  constructor
  · rintro ⟨-, -, h⟩; simpa using h.symm
  · intro h; exact ⟨rfl, rfl, by simpa using h.symm⟩

end QOU.MassTheory.StrandRemoval
