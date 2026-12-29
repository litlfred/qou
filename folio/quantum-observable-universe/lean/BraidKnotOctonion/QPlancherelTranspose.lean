import BraidKnotOctonion.QPlancherelSymmetry

/-!
# Sums over conjugate diagrams

Over a commutative ring in which `q` and the q-integers of `q` are units, a sum weighted by
`M_{n,q}` is the sum weighted by `M_{n,q⁻¹}` over the conjugate diagrams
(`sum_qPlancherel_transpose`). This is `M_{n,q⁻¹}(λ') = M_{n,q}(λ)`
(`QOU.QPlancherelSymmetry.qPlancherel_inv_transpose`), summed.

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
§1.2.
-/

set_option autoImplicit false

open Finset QOU.Mathlib QOU.SchurWeyl

namespace QOU.QPlancherelProcess

theorem card_transpose (μ : YoungDiagram) : μ.transpose.cells.card = μ.cells.card := by
  refine card_nbij' Prod.swap Prod.swap ?_ ?_ (fun _ _ => rfl) (fun _ _ => rfl)
  all_goals
    intro c hc
    simpa [YoungDiagram.mem_cells, YoungDiagram.mem_transpose] using hc

/-- Conjugation of diagrams with `n` boxes. -/
def levelTranspose (n : ℕ) : Level n ≃ Level n where
  toFun μ := ⟨μ.1.transpose, by rw [card_transpose, μ.2]⟩
  invFun μ := ⟨μ.1.transpose, by rw [card_transpose, μ.2]⟩
  left_inv μ := Subtype.ext μ.1.transpose_transpose
  right_inv μ := Subtype.ext μ.1.transpose_transpose

/-- A sum weighted by `M_{n,q}` is the sum weighted by `M_{n,q⁻¹}` over the conjugate diagrams. -/
theorem sum_qPlancherel_transpose {R : Type*} [CommRing R] (q : Rˣ)
    (hq : ∀ k, 0 < k → IsUnit (qnum (q : R) k)) {M : Type*} [AddCommMonoid M] {n : ℕ}
    (F : R → YoungDiagram → M) :
    ∑ μ : Level n, F (qPlancherel (q : R) μ.1) μ.1.transpose =
      ∑ μ : Level n, F (qPlancherel ((q⁻¹ : Rˣ) : R) μ.1) μ.1 := by
  rw [← (levelTranspose n).sum_comp fun μ : Level n =>
    F (qPlancherel ((q⁻¹ : Rˣ) : R) μ.1) μ.1]
  refine sum_congr rfl fun μ _ => ?_
  rw [← QPlancherelSymmetry.qPlancherel_inv_transpose q hq]
  rfl

end QOU.QPlancherelProcess
