import QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

/-!
# Signed permutations and the twelve nearest neighbours of the FCC lattice

For each of the twelve nearest neighbours `e` a signed permutation of the coordinates carries
`(1, 1, 0)` to `e` and permutes the twelve. Bean qou-pddf.
-/

set_option autoImplicit false

namespace QOU.Nuclear.FccOctahedralMoves

open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice

/-- A signed permutation of the coordinates that carries `(1, 1, 0)` to `e`. -/
def fccMove (e : Fin 3 → ℤ) : (Fin 3 → ℤ) →+ (Fin 3 → ℤ) where
  toFun v :=
    if e 2 = 0 then ![v 0 * e 0, v 1 * e 1, v 2]
    else if e 1 = 0 then ![v 0 * e 0, v 2, v 1 * e 2]
    else ![v 2, v 0 * e 1, v 1 * e 2]
  map_zero' := by split_ifs <;> ext i <;> fin_cases i <;> simp
  map_add' u v := by split_ifs <;> ext i <;> fin_cases i <;> simp [add_mul]

/-- The move carries `(1, 1, 0)` to `e` and permutes the neighbours. -/
theorem fccMove_spec : ∀ e ∈ fccNearestNeighbors, fccMove e ![1, 1, 0] = e ∧
    ∀ e' ∈ fccNearestNeighbors, fccMove e e' ∈ fccNearestNeighbors := by
  decide

/-- A neighbour has two nonzero coordinates. -/
theorem fcc_coord : ∀ e ∈ fccNearestNeighbors, (e 2 = 0 → e 0 ≠ 0 ∧ e 1 ≠ 0) ∧
    (e 2 ≠ 0 → e 1 = 0 → e 0 ≠ 0) := by
  decide

/-- The move is injective. -/
theorem fccMove_injective {e : Fin 3 → ℤ} (he : e ∈ fccNearestNeighbors) :
    Function.Injective (fccMove e) := by
  obtain ⟨h1, h2⟩ := fcc_coord e he
  refine (injective_iff_map_eq_zero _).2 fun v hv => ?_
  have h i := congrFun hv i
  simp only [fccMove, AddMonoidHom.coe_mk, ZeroHom.coe_mk] at h
  split_ifs at h with h3 h4 <;> have a := h 0 <;> have b := h 1 <;> have c := h 2 <;>
    clear h hv <;> ext i <;> fin_cases i <;> simp_all

/-- Three of the neighbours, which are linearly independent. -/
def fccFrame : Fin 3 → Fin 3 → ℤ := ![![1, 1, 0], ![1, 0, 1], ![0, 1, 1]]

theorem fccFrame_mem : ∀ i, fccFrame i ∈ fccNearestNeighbors := by decide

theorem fccFrame_linearIndependent : LinearIndependent ℤ fccFrame :=
  Fintype.linearIndependent_iff.2 fun g hg => by
    have h i := congrFun hg i
    have a := h 0
    have b := h 1
    have c := h 2
    simp [Fin.sum_univ_three, fccFrame] at a b c
    intro i
    fin_cases i <;> simp <;> omega

/-- The set of neighbours is symmetric. -/
theorem fcc_neg : ∀ e ∈ fccNearestNeighbors, -e ∈ fccNearestNeighbors := by decide

end QOU.Nuclear.FccOctahedralMoves
