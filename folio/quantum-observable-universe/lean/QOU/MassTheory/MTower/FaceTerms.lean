import QOU.MassTheory.MTower.LogDetSubmodular
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# F15e: faces, not edges — 2-cell terms on the nucleon simplex (algebraic core)

Algebraic & integral Hodge core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/FaceTerms.lean`
(bean `qou-mx0b`, front F15e):
* `sub_edges_faces_gen`: edge + face submodularity for any monotone log-homomorphism `L`.
* `ratio_K3_faces`, `ratio_K4_faces`, `needs_face_ratio`: ordered-field ratio bounds.
* `tetra_two_cycle`, `tetra_face_dependent`: closed `H₂` cycle of the tetrahedron over `ℤ⁶`.
* `B1K3`, `B2K3`, `hodge_K3`, `B1K4`, `B2K4`, `hodge_K4`: exact `ℤ` Hodge 1-Laplacian identities.

The `Real.log` specialisations (`sub_edges_faces`, `hodge_faces_caps`) live in
`QOU/Transcendental/MassTheory/MTower/FaceTermsReal.lean`, leaving `FaceWeightQ6j.lean`
100% untainted. No `sorry`, no axiom.
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.MTower.FaceTerms

open Matrix QOU.MassTheory.MTower.LogDetSubmodular

variable {n : Type*} [Fintype n] [DecidableEq n] {E : Type*} [DecidableEq E]

/-- **F1 (`DGen L`).** Edges and faces as disjoint groups of PSD rank-one terms. -/
theorem sub_edges_faces_gen {L : ℝ → ℝ}
    (hL_mul : ∀ a b, 0 < a → 0 < b → L (a * b) = L a + L b)
    (hL_mono : ∀ a b, 0 < a → a ≤ b → L a ≤ L b)
    {ιe ιf : Type*} [DecidableEq ιe] [DecidableEq ιf] {X : Matrix n n ℝ}
    (hX : X.PosDef) (g : E → n → ℝ) (Ge : ιe → Finset E) (Gf : ιf → Finset E)
    (edges : Finset ιe) (faces : Finset ιf)
    (hdisj : ∀ p ∈ edges.disjSum faces, ∀ p' ∈ edges.disjSum faces, p ≠ p' →
      Disjoint (Sum.elim Ge Gf p) (Sum.elim Ge Gf p')) :
    DGen L X g ((edges.disjSum faces).biUnion (Sum.elim Ge Gf)) - DGen L X g ∅ ≤
      ∑ p ∈ edges, (DGen L X g (Ge p) - DGen L X g ∅) +
        ∑ f ∈ faces, (DGen L X g (Gf f) - DGen L X g ∅) := by
  have h := sub_pairwise_gen hL_mul hL_mono hX g (Sum.elim Ge Gf) (edges.disjSum faces) hdisj
  rwa [Finset.sum_disjSum] at h

/-- **F1, `K₃`.** `B(3)/B(2) ≤ 3 + b_f/b_e`. -/
theorem ratio_K3_faces {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (B3 be bf : K) (hbe : 0 < be) (h : B3 ≤ 3 * be + bf) :
    B3 * Ring.inverse be ≤ 3 + bf * Ring.inverse be := by
  by_cases hu : IsUnit be
  swap
  · rw [Ring.inverse_non_unit _ hu]; norm_num
  have e := Ring.mul_inverse_cancel _ hu
  refine le_of_mul_le_mul_right ?_ hbe
  have h1 : (3 + bf * Ring.inverse be) * be = 3 * be + bf := by linear_combination bf * e
  have h2 : B3 * Ring.inverse be * be = B3 := by linear_combination B3 * e
  rw [h1, h2]; exact h

/-- **F1, `K₄`.** `B(4)/B(2) ≤ 6 + 4 b_f/b_e`. -/
theorem ratio_K4_faces {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (B4 be bf : K) (hbe : 0 < be) (h : B4 ≤ 6 * be + 4 * bf) :
    B4 * Ring.inverse be ≤ 6 + 4 * (bf * Ring.inverse be) := by
  by_cases hu : IsUnit be
  swap
  · rw [Ring.inverse_non_unit _ hu]; norm_num
  have e := Ring.mul_inverse_cancel _ hu
  refine le_of_mul_le_mul_right ?_ hbe
  have h1 : (6 + 4 * (bf * Ring.inverse be)) * be = 6 * be + 4 * bf := by
    linear_combination 4 * bf * e
  have h2 : B4 * Ring.inverse be * be = B4 := by linear_combination B4 * e
  rw [h1, h2]; exact h

/-- **F3.** What a target ratio forces on the face/edge gain ratio. -/
theorem needs_face_ratio {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (B3 B4 be bf r3 r4 : K) (hbe : 0 < be) (h3 : B3 ≤ 3 * be + bf)
    (h4 : B4 ≤ 6 * be + 4 * bf) (hr3 : r3 ≤ B3 * Ring.inverse be)
    (hr4 : r4 ≤ B4 * Ring.inverse be) :
    r3 - 3 ≤ bf * Ring.inverse be ∧ r4 - 6 ≤ 4 * (bf * Ring.inverse be) := by
  have a := ratio_K3_faces B3 be bf hbe h3
  have b := ratio_K4_faces B4 be bf hbe h4
  constructor <;> linarith

/-! ### F2 — the closed 2-cycle of the tetrahedron -/

def bd012 : Fin 6 → ℤ := ![1, -1, 0, 1, 0, 0]
def bd013 : Fin 6 → ℤ := ![1, 0, -1, 0, 1, 0]
def bd023 : Fin 6 → ℤ := ![0, 1, -1, 0, 0, 1]
def bd123 : Fin 6 → ℤ := ![0, 0, 0, 1, -1, 1]

/-- **F2.** `∂∂[0,1,2,3] = ∂f₁₂₃ − ∂f₀₂₃ + ∂f₀₁₃ − ∂f₀₁₂ = 0`. -/
theorem tetra_two_cycle : bd123 - bd023 + bd013 - bd012 = 0 := by
  funext i; fin_cases i <;> rfl

/-- Hence `∂f₁₂₃` lies in the span of the other three: the four face terms span ≤ 3 directions. -/
theorem tetra_face_dependent : bd123 = bd023 - bd013 + bd012 := by
  funext i; fin_cases i <;> rfl

/-! ### Unit-weight Hodge 1-Laplacian on the nucleon simplex (`ℤ`) -/

/-- `K₃`: vertices × edges `01, 02, 12`. -/
def B1K3 : Matrix (Fin 3) (Fin 3) ℤ := !![-1, -1, 0; 1, 0, -1; 0, 1, 1]
/-- `K₃`: edges × the face `[0,1,2]` (`∂ = [1,2] − [0,2] + [0,1]`). -/
def B2K3 : Matrix (Fin 3) (Fin 1) ℤ := !![1; -1; 1]

theorem hodge_K3 : B1K3ᵀ * B1K3 + B2K3 * B2K3ᵀ = 3 • (1 : Matrix (Fin 3) (Fin 3) ℤ) := by
  decide

/-- `K₄`: vertices × edges `01, 02, 03, 12, 13, 23`. -/
def B1K4 : Matrix (Fin 4) (Fin 6) ℤ :=
  !![-1, -1, -1, 0, 0, 0; 1, 0, 0, -1, -1, 0; 0, 1, 0, 1, 0, -1; 0, 0, 1, 0, 1, 1]
/-- `K₄`: edges × faces `012, 013, 023, 123` (columns are `bd012 … bd123`). -/
def B2K4 : Matrix (Fin 6) (Fin 4) ℤ :=
  !![1, 1, 0, 0; -1, 0, 1, 0; 0, -1, -1, 0; 1, 0, 0, 1; 0, 1, 0, -1; 0, 0, 1, 1]

theorem hodge_K4 : B1K4ᵀ * B1K4 + B2K4 * B2K4ᵀ = 4 • (1 : Matrix (Fin 6) (Fin 6) ℤ) := by
  decide

end QOU.MassTheory.MTower.FaceTerms
