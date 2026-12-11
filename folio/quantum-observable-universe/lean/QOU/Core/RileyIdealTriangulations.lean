import QOU.Core.IdealGluingCombinatorics
import QOU.Core.RileyParabolicRepresentation

/-!
# QOU.Core.RileyIdealTriangulations — the ideal triangulations of `4₁` and `5₂` in Riley's coordinates

Ring-first data for the ideal triangulations of the figure-eight knot `4₁`
and the two-bridge knot `5₂`, written in Riley's parabolic coordinates
(`X = [[1,1],[0,1]]`, `Y = [[1,0],[-u,1]]`).

* `4₁`: two regular ideal tetrahedra over `ℤ[ω]`, `ω² + ω + 1 = 0`
  (Thurston, *Geometry and Topology of 3-Manifolds*, ch. 4; Riley 1975).
* `5₂`: three ideal tetrahedra over `ℤ[u]`, `u³ − u² + 2u − 1 = 0`, all of
  shape `1 − u` (the SnapPy census manifold `m015` is used only as the source
  of the combinatorial gluing; every fact is proved here).

For each knot the file gives the gluing (`Gluing`), the face pairings as
explicit words in `X^{±1}`, `Y^{±1}`, and proves, over any commutative ring
satisfying the defining relation:

* each pairing sends the three vertices of its face to the matched vertices
  of the partner face (`figFace`, `ftFace`) — as Möbius maps, via the
  projective identities `M · [v;1] = λ · [v';1]`;
* every edge cycle closes with its stated minimal period (decided
  combinatorics; the holonomy and angle sums are proved in the
  transcendental file);
* a cusp potential `ψ` with `c² ψ(target) = ψ(source)` (`figCusp`, `ftCusp`),
  the algebraic form of cusp completeness used by the polyhedron theorem.

No archimedean statement is made here; positivity of shapes and angle sums
live in `QOU.Transcendental.MassTheory.KnotComplementPoincare`.
-/

namespace QOU.Core.RileyIdealTriangulations

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unusedVariables false

open Matrix QOU.Core.IdealGluingCombinatorics QOU.Core.RileyParabolicRepresentation

/-! ## The figure-eight knot `4₁`

Ideal triangulation of the figure-eight complement in `ℤ[ω]`. -/
/-- The face pairing of the 4_1 triangulation (generated from the census triangulation; checked below). -/
def figGluing : Gluing 2 where
  partner := ![![(1, 2), (1, 0), (1, 3), (1, 1)], ![(0, 1), (0, 3), (0, 0), (0, 2)]]
  perm := ![![![2, 3, 1, 0], ![1, 0, 2, 3], ![1, 2, 3, 0], ![0, 3, 2, 1]], ![![1, 0, 2, 3], ![0, 3, 2, 1], ![3, 2, 0, 1], ![3, 0, 1, 2]]]

theorem figGluing_wellFormed : figGluing.WellFormed := by decide

/-- One flag from each edge cycle. -/
def figReps : Fin 4 → Flag 2 := ![(0, 0, 1), (0, 0, 2), (0, 0, 3), (0, 1, 3)]
/-- The length of each edge cycle. -/
def figPeriod : Fin 4 → ℕ := ![6, 6, 6, 6]
theorem figGluing_cover : ∀ φ : Flag 2, φ.2.1 ≠ φ.2.2 →
    ∃ r : Fin 4, ∃ m : Fin 6, figGluing.next^[m] (figReps r) = φ := by decide
theorem figGluing_period : ∀ r : Fin 4, figGluing.next^[figPeriod r] (figReps r) = figReps r := by
  decide
theorem figGluing_minimal : ∀ r : Fin 4, ∀ m : Fin 6, 0 < (m : ℕ) → (m : ℕ) < figPeriod r →
    figGluing.next^[m] (figReps r) ≠ figReps r := by decide
theorem figGluing_keys_0 : (List.range 6).map (fun m => edgeKey (figGluing.next^[m] (figReps 0)))
    = [(0, 0), (1, 0), (0, 2), (1, 1), (0, 2), (1, 0)] := by decide
theorem figGluing_exits_0 : (List.range 6).map (fun m => exitFace (figGluing.next^[m] (figReps 0)))
    = [(0, 0), (1, 3), (0, 1), (1, 2), (0, 3), (1, 0)] := by decide
theorem figGluing_keys_1 : (List.range 6).map (fun m => edgeKey (figGluing.next^[m] (figReps 1)))
    = [(0, 1), (1, 2), (0, 0), (1, 2), (0, 1), (1, 1)] := by decide
theorem figGluing_exits_1 : (List.range 6).map (fun m => exitFace (figGluing.next^[m] (figReps 1)))
    = [(0, 0), (1, 1), (0, 2), (1, 0), (0, 3), (1, 3)] := by decide
theorem figGluing_keys_2 : (List.range 6).map (fun m => edgeKey (figGluing.next^[m] (figReps 2)))
    = [(0, 2), (1, 1), (0, 2), (1, 0), (0, 0), (1, 0)] := by decide
theorem figGluing_exits_2 : (List.range 6).map (fun m => exitFace (figGluing.next^[m] (figReps 2)))
    = [(0, 0), (1, 0), (0, 2), (1, 2), (0, 1), (1, 1)] := by decide
theorem figGluing_keys_3 : (List.range 6).map (fun m => edgeKey (figGluing.next^[m] (figReps 3)))
    = [(0, 1), (1, 2), (0, 0), (1, 2), (0, 1), (1, 1)] := by decide
theorem figGluing_exits_3 : (List.range 6).map (fun m => exitFace (figGluing.next^[m] (figReps 3)))
    = [(0, 1), (1, 3), (0, 3), (1, 2), (0, 2), (1, 1)] := by decide

section Ring
variable {R : Type*} [CommRing R]
/-- The ideal vertices, as column vectors `(z, 1)` / `(1, 0)` over `R`. -/
def figV (ω : R) : Fin 2 → Fin 4 → Fin 2 → R := ![![ptInf, pt (1), pt (0), pt (-ω)], ![ptInf, pt (ω), pt (-1), pt (0)]]
/-- The face-pairing matrices: words in Riley's `X`, `Y`. -/
def figPair (ω : R) : Fin 2 → Fin 4 → Matrix (Fin 2) (Fin 2) R := ![![((rileyY ω) * (rileyXinv)), ((rileyXinv) * (rileyY ω)), ((rileyXinv) * (rileyY ω) * (rileyXinv)), ((rileyXinv))], ![((rileyYinv ω) * (rileyX)), ((rileyX)), ((rileyX) * (rileyYinv ω)), ((rileyX) * (rileyYinv ω) * (rileyX))]]
/-- The scalar by which a pairing carries one vertex vector to the other (`0` on the opposite vertex). -/
def figScal (ω : R) : Fin 2 → Fin 4 → Fin 4 → R := ![![![(0), (1), (ω + 1), (-ω - 1)], ![(-ω), (0), (1), (-ω)], ![(-ω), (1), (0), (-ω - 1)], ![(1), (1), (1), (0)]], ![![(0), (ω + 1), (1), (ω + 1)], ![(1), (0), (1), (1)], ![(ω), (-ω), (0), (1)], ![(ω), (ω + 1), (1), (0)]]]
/-- The cusp potential: `scal² · ψ(target) = ψ(source)` on every crossing. -/
def figPsi (ω : R) : Fin 2 → Fin 4 → R := ![![(ω^4), (1), (1), (ω^2)], ![(ω^4), (ω^2), (1), (1)]]

theorem figFace_0_0_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 0 *ᵥ figV ω 0 1 = figScal ω 0 0 1 • figV ω 1 3 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_0_0_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 0 *ᵥ figV ω 0 2 = figScal ω 0 0 2 • figV ω 1 1 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-1) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_0_0_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 0 *ᵥ figV ω 0 3 = figScal ω 0 0 3 • figV ω 1 0 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
theorem figFace_0_1_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 1 *ᵥ figV ω 0 0 = figScal ω 0 1 0 • figV ω 1 1 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_0_1_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 1 *ᵥ figV ω 0 2 = figScal ω 0 1 2 • figV ω 1 2 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_0_1_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 1 *ᵥ figV ω 0 3 = figScal ω 0 1 3 • figV ω 1 3 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-1) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
theorem figFace_0_2_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 2 *ᵥ figV ω 0 0 = figScal ω 0 2 0 • figV ω 1 1 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_0_2_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 2 *ᵥ figV ω 0 1 = figScal ω 0 2 1 • figV ω 1 2 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_0_2_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 2 *ᵥ figV ω 0 3 = figScal ω 0 2 3 • figV ω 1 0 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-1) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
theorem figFace_0_3_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 3 *ᵥ figV ω 0 0 = figScal ω 0 3 0 • figV ω 1 0 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_0_3_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 3 *ᵥ figV ω 0 1 = figScal ω 0 3 1 • figV ω 1 3 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_0_3_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 0 3 *ᵥ figV ω 0 2 = figScal ω 0 3 2 • figV ω 1 2 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_1_0_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 0 *ᵥ figV ω 1 1 = figScal ω 1 0 1 • figV ω 0 0 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
theorem figFace_1_0_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 0 *ᵥ figV ω 1 2 = figScal ω 1 0 2 • figV ω 0 2 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_1_0_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 0 *ᵥ figV ω 1 3 = figScal ω 1 0 3 • figV ω 0 3 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_1_1_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 1 *ᵥ figV ω 1 0 = figScal ω 1 1 0 • figV ω 0 0 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_1_1_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 1 *ᵥ figV ω 1 2 = figScal ω 1 1 2 • figV ω 0 2 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_1_1_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 1 *ᵥ figV ω 1 3 = figScal ω 1 1 3 • figV ω 0 1 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_1_2_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 2 *ᵥ figV ω 1 0 = figScal ω 1 2 0 • figV ω 0 3 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_1_2_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 2 *ᵥ figV ω 1 1 = figScal ω 1 2 1 • figV ω 0 2 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
theorem figFace_1_2_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 2 *ᵥ figV ω 1 3 = figScal ω 1 2 3 • figV ω 0 1 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_1_3_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 3 *ᵥ figV ω 1 0 = figScal ω 1 3 0 • figV ω 0 3 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
theorem figFace_1_3_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 3 *ᵥ figV ω 1 1 = figScal ω 1 3 1 • figV ω 0 0 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hω
theorem figFace_1_3_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figPair ω 1 3 *ᵥ figV ω 1 2 = figScal ω 1 3 2 • figV ω 0 1 := by
  ext e; fin_cases e
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω
  · simp [figPair, figV, figScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hω

/-- **Face pairings on vertices**: each pairing carries the vertices of its face to the
vertices of the partner face (projectively, with scalar `figScal`). -/
theorem figFace {ω : R} (hω : ω ^ 2 + ω + 1 = 0) (i : Fin 2) (k m : Fin 4) (hm : m ≠ k) :
    figPair ω i k *ᵥ figV ω i m =
      figScal ω i k m • figV ω (figGluing.partner i k).1 (figGluing.perm i k m) := by
  fin_cases i <;> fin_cases k <;> fin_cases m <;> first | exact absurd rfl hm | skip
  · exact figFace_0_0_1 hω
  · exact figFace_0_0_2 hω
  · exact figFace_0_0_3 hω
  · exact figFace_0_1_0 hω
  · exact figFace_0_1_2 hω
  · exact figFace_0_1_3 hω
  · exact figFace_0_2_0 hω
  · exact figFace_0_2_1 hω
  · exact figFace_0_2_3 hω
  · exact figFace_0_3_0 hω
  · exact figFace_0_3_1 hω
  · exact figFace_0_3_2 hω
  · exact figFace_1_0_1 hω
  · exact figFace_1_0_2 hω
  · exact figFace_1_0_3 hω
  · exact figFace_1_1_0 hω
  · exact figFace_1_1_2 hω
  · exact figFace_1_1_3 hω
  · exact figFace_1_2_0 hω
  · exact figFace_1_2_1 hω
  · exact figFace_1_2_3 hω
  · exact figFace_1_3_0 hω
  · exact figFace_1_3_1 hω
  · exact figFace_1_3_2 hω

theorem figCusp_0_0_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 0 1 ^ 2 * figPsi ω 1 3 = figPsi ω 0 1 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_0_0_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 0 2 ^ 2 * figPsi ω 1 1 = figPsi ω 0 2 := by
  simp [figScal, figPsi] <;> linear_combination (ω^2 + ω - 1) * hω
theorem figCusp_0_0_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 0 3 ^ 2 * figPsi ω 1 0 = figPsi ω 0 3 := by
  simp [figScal, figPsi] <;> linear_combination (ω^4 + ω^3 - ω^2) * hω
theorem figCusp_0_1_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 1 0 ^ 2 * figPsi ω 1 1 = figPsi ω 0 0 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_0_1_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 1 2 ^ 2 * figPsi ω 1 2 = figPsi ω 0 2 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_0_1_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 1 3 ^ 2 * figPsi ω 1 3 = figPsi ω 0 3 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_0_2_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 2 0 ^ 2 * figPsi ω 1 1 = figPsi ω 0 0 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_0_2_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 2 1 ^ 2 * figPsi ω 1 2 = figPsi ω 0 1 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_0_2_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 2 3 ^ 2 * figPsi ω 1 0 = figPsi ω 0 3 := by
  simp [figScal, figPsi] <;> linear_combination (ω^4 + ω^3 - ω^2) * hω
theorem figCusp_0_3_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 3 0 ^ 2 * figPsi ω 1 0 = figPsi ω 0 0 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_0_3_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 3 1 ^ 2 * figPsi ω 1 3 = figPsi ω 0 1 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_0_3_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 0 3 2 ^ 2 * figPsi ω 1 2 = figPsi ω 0 2 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_1_0_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 0 1 ^ 2 * figPsi ω 0 0 = figPsi ω 1 1 := by
  simp [figScal, figPsi] <;> linear_combination (ω^4 + ω^3 - ω^2) * hω
theorem figCusp_1_0_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 0 2 ^ 2 * figPsi ω 0 2 = figPsi ω 1 2 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_1_0_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 0 3 ^ 2 * figPsi ω 0 3 = figPsi ω 1 3 := by
  simp [figScal, figPsi] <;> linear_combination (ω^2 + ω - 1) * hω
theorem figCusp_1_1_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 1 0 ^ 2 * figPsi ω 0 0 = figPsi ω 1 0 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_1_1_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 1 2 ^ 2 * figPsi ω 0 2 = figPsi ω 1 2 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_1_1_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 1 3 ^ 2 * figPsi ω 0 1 = figPsi ω 1 3 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_1_2_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 2 0 ^ 2 * figPsi ω 0 3 = figPsi ω 1 0 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_1_2_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 2 1 ^ 2 * figPsi ω 0 2 = figPsi ω 1 1 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_1_2_3 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 2 3 ^ 2 * figPsi ω 0 1 = figPsi ω 1 3 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_1_3_0 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 3 0 ^ 2 * figPsi ω 0 3 = figPsi ω 1 0 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
theorem figCusp_1_3_1 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 3 1 ^ 2 * figPsi ω 0 0 = figPsi ω 1 1 := by
  simp [figScal, figPsi] <;> linear_combination (ω^4 + ω^3 - ω^2) * hω
theorem figCusp_1_3_2 {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figScal ω 1 3 2 ^ 2 * figPsi ω 0 1 = figPsi ω 1 2 := by
  simp [figScal, figPsi] <;> linear_combination (0) * hω
/-- **Cusp potential**: on every crossing, `scal² · ψ(target) = ψ(source)`. -/
theorem figCusp {ω : R} (hω : ω ^ 2 + ω + 1 = 0) (i : Fin 2) (k m : Fin 4) (hm : m ≠ k) :
    figScal ω i k m ^ 2 * figPsi ω (figGluing.partner i k).1 (figGluing.perm i k m) =
      figPsi ω i m := by
  fin_cases i <;> fin_cases k <;> fin_cases m <;> first | exact absurd rfl hm | skip
  · exact figCusp_0_0_1 hω
  · exact figCusp_0_0_2 hω
  · exact figCusp_0_0_3 hω
  · exact figCusp_0_1_0 hω
  · exact figCusp_0_1_2 hω
  · exact figCusp_0_1_3 hω
  · exact figCusp_0_2_0 hω
  · exact figCusp_0_2_1 hω
  · exact figCusp_0_2_3 hω
  · exact figCusp_0_3_0 hω
  · exact figCusp_0_3_1 hω
  · exact figCusp_0_3_2 hω
  · exact figCusp_1_0_1 hω
  · exact figCusp_1_0_2 hω
  · exact figCusp_1_0_3 hω
  · exact figCusp_1_1_0 hω
  · exact figCusp_1_1_2 hω
  · exact figCusp_1_1_3 hω
  · exact figCusp_1_2_0 hω
  · exact figCusp_1_2_1 hω
  · exact figCusp_1_2_3 hω
  · exact figCusp_1_3_0 hω
  · exact figCusp_1_3_1 hω
  · exact figCusp_1_3_2 hω

end Ring/-! ## The knot `5₂`

Ideal triangulation of the `5₂` complement in `ℤ[u]`. -/
/-- The face pairing of the 5_2 triangulation (generated from the census triangulation; checked below). -/
def ftGluing : Gluing 3 where
  partner := ![![(1, 0), (1, 1), (2, 2), (2, 3)], ![(0, 0), (0, 1), (2, 0), (2, 1)], ![(1, 2), (1, 3), (0, 2), (0, 3)]]
  perm := ![![![0, 2, 1, 3], ![2, 1, 0, 3], ![1, 0, 2, 3], ![0, 2, 1, 3]], ![![0, 2, 1, 3], ![2, 1, 0, 3], ![1, 3, 0, 2], ![0, 3, 2, 1]], ![![2, 0, 3, 1], ![0, 3, 2, 1], ![1, 0, 2, 3], ![0, 2, 1, 3]]]

theorem ftGluing_wellFormed : ftGluing.WellFormed := by decide

/-- One flag from each edge cycle. -/
def ftReps : Fin 6 → Flag 3 := ![(0, 0, 1), (0, 0, 2), (0, 0, 3), (0, 1, 2), (0, 1, 3), (0, 3, 1)]
/-- The length of each edge cycle. -/
def ftPeriod : Fin 6 → ℕ := ![7, 6, 7, 6, 5, 5]
theorem ftGluing_cover : ∀ φ : Flag 3, φ.2.1 ≠ φ.2.2 →
    ∃ r : Fin 6, ∃ m : Fin 7, ftGluing.next^[m] (ftReps r) = φ := by decide
theorem ftGluing_period : ∀ r : Fin 6, ftGluing.next^[ftPeriod r] (ftReps r) = ftReps r := by
  decide
theorem ftGluing_minimal : ∀ r : Fin 6, ∀ m : Fin 7, 0 < (m : ℕ) → (m : ℕ) < ftPeriod r →
    ftGluing.next^[m] (ftReps r) ≠ ftReps r := by decide
theorem ftGluing_keys_0 : (List.range 7).map (fun m => edgeKey (ftGluing.next^[m] (ftReps 0)))
    = [(0, 0), (1, 1), (2, 0), (1, 2), (0, 2), (2, 2), (1, 2)] := by decide
theorem ftGluing_exits_0 : (List.range 7).map (fun m => exitFace (ftGluing.next^[m] (ftReps 0)))
    = [(0, 0), (1, 2), (2, 1), (1, 0), (0, 3), (2, 0), (1, 1)] := by decide
theorem ftGluing_keys_1 : (List.range 6).map (fun m => edgeKey (ftGluing.next^[m] (ftReps 1)))
    = [(0, 1), (1, 0), (0, 2), (2, 1), (1, 0), (2, 2)] := by decide
theorem ftGluing_exits_1 : (List.range 6).map (fun m => exitFace (ftGluing.next^[m] (ftReps 1)))
    = [(0, 0), (1, 1), (0, 2), (2, 0), (1, 3), (2, 2)] := by decide
theorem ftGluing_keys_2 : (List.range 7).map (fun m => edgeKey (ftGluing.next^[m] (ftReps 2)))
    = [(0, 2), (1, 2), (2, 0), (1, 1), (0, 0), (1, 2), (2, 2)] := by decide
theorem ftGluing_exits_2 : (List.range 7).map (fun m => exitFace (ftGluing.next^[m] (ftReps 2)))
    = [(0, 0), (1, 3), (2, 0), (1, 0), (0, 1), (1, 2), (2, 3)] := by decide
theorem ftGluing_keys_3 : (List.range 6).map (fun m => edgeKey (ftGluing.next^[m] (ftReps 3)))
    = [(0, 2), (1, 0), (0, 1), (2, 2), (1, 0), (2, 1)] := by decide
theorem ftGluing_exits_3 : (List.range 6).map (fun m => exitFace (ftGluing.next^[m] (ftReps 3)))
    = [(0, 1), (1, 0), (0, 2), (2, 1), (1, 2), (2, 2)] := by decide
theorem ftGluing_keys_4 : (List.range 5).map (fun m => edgeKey (ftGluing.next^[m] (ftReps 4)))
    = [(0, 1), (1, 1), (2, 1), (0, 0), (2, 0)] := by decide
theorem ftGluing_exits_4 : (List.range 5).map (fun m => exitFace (ftGluing.next^[m] (ftReps 4)))
    = [(0, 1), (1, 3), (2, 3), (0, 2), (2, 3)] := by decide
theorem ftGluing_keys_5 : (List.range 5).map (fun m => edgeKey (ftGluing.next^[m] (ftReps 5)))
    = [(0, 1), (2, 0), (0, 0), (2, 1), (1, 1)] := by decide
theorem ftGluing_exits_5 : (List.range 5).map (fun m => exitFace (ftGluing.next^[m] (ftReps 5)))
    = [(0, 3), (2, 2), (0, 3), (2, 1), (1, 1)] := by decide

section Ring
variable {R : Type*} [CommRing R]
/-- The ideal vertices, as column vectors `(z, 1)` / `(1, 0)` over `R`. -/
def ftV (u : R) : Fin 3 → Fin 4 → Fin 2 → R := ![![ptInf, pt (-3*u^2 + 2*u - 5), pt (u^2 + 2), pt (-u^2 + u - 2)], ![ptInf, pt (-u^2 + u - 1), pt (-3*u^2 + 2*u - 5), pt (-2*u^2 + 2*u - 3)], ![ptInf, pt (u^2 + 2), pt (-3*u^2 + 2*u - 5), pt (-u^2 + u - 1)]]
/-- The face-pairing matrices: words in Riley's `X`, `Y`. -/
def ftPair (u : R) : Fin 3 → Fin 4 → Matrix (Fin 2) (Fin 2) R := ![![((rileyY u) * (rileyX) * (rileyYinv u) * (rileyXinv) * (rileyY u) * (rileyXinv) * (rileyYinv u)), ((rileyY u) * (rileyX) * (rileyYinv u) * (rileyXinv)), ((rileyX) * (rileyY u) * (rileyXinv) * (rileyYinv u)), 1], ![((rileyY u) * (rileyX) * (rileyYinv u) * (rileyX) * (rileyY u) * (rileyXinv) * (rileyYinv u)), ((rileyX) * (rileyY u) * (rileyXinv) * (rileyYinv u)), ((rileyY u) * (rileyX) * (rileyYinv u) * (rileyXinv) * (rileyYinv u) * (rileyX) * (rileyY u) * (rileyXinv) * (rileyYinv u)), 1], ![((rileyY u) * (rileyX) * (rileyYinv u) * (rileyXinv) * (rileyY u) * (rileyX) * (rileyY u) * (rileyXinv) * (rileyYinv u)), 1, ((rileyY u) * (rileyX) * (rileyYinv u) * (rileyXinv)), 1]]
/-- The scalar by which a pairing carries one vertex vector to the other (`0` on the opposite vertex). -/
def ftScal (u : R) : Fin 3 → Fin 4 → Fin 4 → R := ![![![(0), (1), (u^2 - u + 2), (u^2 + 1)], ![(-u^2), (0), (2*u^2 - u + 3), (u^2 + 1)], ![(u^2), (-2*u^2 + u - 3), (0), (1)], ![(1), (1), (1), (0)]], ![![(0), (u), (1), (u^2 - u + 1)], ![(u^2), (0), (-2*u^2 + u - 3), (u^2 - u + 1)], ![(u^2), (1), (0), (1 - u)], ![(1), (1), (1), (0)]], ![![(0), (2*u^2 - u + 3), (u^2 + 2), (1)], ![(1), (0), (1), (1)], ![(-u^2), (2*u^2 - u + 3), (0), (1)], ![(1), (1), (1), (0)]]]
/-- The cusp potential: `scal² · ψ(target) = ψ(source)` on every crossing. -/
def ftPsi (u : R) : Fin 3 → Fin 4 → R := ![![(u^4*(u^2 + 2)^2), ((u^2 + 2)^2), ((u^2 + 2)^2), (u^2*(u^2 + 2)^2)], ![(u^4*(u^2 + 2)^2), (u^2*(u^2 + 2)^2), ((u^2 + 2)^2), (1)], ![(u^4*(u^2 + 2)^2), ((u^2 + 2)^2), ((u^2 + 2)^2), (u^2*(u^2 + 2)^2)]]

theorem ftFace_0_0_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 0 *ᵥ ftV u 0 1 = ftScal u 0 0 1 • ftV u 1 2 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (3*u^2 + 4*u + 1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-3*u^3 - u^2) * hu
theorem ftFace_0_0_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 0 *ᵥ ftV u 0 2 = ftScal u 0 0 2 • ftV u 1 1 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-u^2 - u - 3) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (u^3 + u^2 + u + 1) * hu
theorem ftFace_0_0_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 0 *ᵥ ftV u 0 3 = ftScal u 0 0 3 • ftV u 1 3 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (u^2 + 3*u) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-u^3) * hu
theorem ftFace_0_1_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 1 *ᵥ ftV u 0 0 = ftScal u 0 1 0 • ftV u 1 2 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-3*u - 1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_0_1_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 1 *ᵥ ftV u 0 2 = ftScal u 0 1 2 • ftV u 1 0 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-u - 1) * hu
theorem ftFace_0_1_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 1 *ᵥ ftV u 0 3 = ftScal u 0 1 3 • ftV u 1 3 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (2*u - 1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (u) * hu
theorem ftFace_0_2_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 2 *ᵥ ftV u 0 0 = ftScal u 0 2 0 • ftV u 2 1 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-u - 1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_0_2_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 2 *ᵥ ftV u 0 1 = ftScal u 0 2 1 • ftV u 2 0 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (2 - 3*u) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-3*u - 1) * hu
theorem ftFace_0_2_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 2 *ᵥ ftV u 0 3 = ftScal u 0 2 3 • ftV u 2 3 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1 - u) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-u) * hu
theorem ftFace_0_3_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 3 *ᵥ ftV u 0 0 = ftScal u 0 3 0 • ftV u 2 0 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_0_3_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 3 *ᵥ ftV u 0 1 = ftScal u 0 3 1 • ftV u 2 2 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_0_3_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 0 3 *ᵥ ftV u 0 2 = ftScal u 0 3 2 • ftV u 2 1 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_1_0_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 0 *ᵥ ftV u 1 1 = ftScal u 1 0 1 • ftV u 0 2 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-u^2 - u) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (u^3 - u - 1) * hu
theorem ftFace_1_0_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 0 *ᵥ ftV u 1 2 = ftScal u 1 0 2 • ftV u 0 1 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-3*u^2 - 4*u - 1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (3*u^3 + u^2) * hu
theorem ftFace_1_0_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 0 *ᵥ ftV u 1 3 = ftScal u 1 0 3 • ftV u 0 3 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-2*u^2 - u) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (2*u^3 - u) * hu
theorem ftFace_1_1_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 1 *ᵥ ftV u 1 0 = ftScal u 1 1 0 • ftV u 0 2 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-u - 1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_1_1_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 1 *ᵥ ftV u 1 2 = ftScal u 1 1 2 • ftV u 0 0 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (2 - 3*u) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-3*u - 1) * hu
theorem ftFace_1_1_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 1 *ᵥ ftV u 1 3 = ftScal u 1 1 3 • ftV u 0 3 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1 - u) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-2*u) * hu
theorem ftFace_1_2_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 2 *ᵥ ftV u 1 0 = ftScal u 1 2 0 • ftV u 2 1 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-2*u - 1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (u^2 - u) * hu
theorem ftFace_1_2_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 2 *ᵥ ftV u 1 1 = ftScal u 1 2 1 • ftV u 2 3 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (u^3 - u^2) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-u^4 + 2*u^3 - 2*u^2 + u) * hu
theorem ftFace_1_2_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 2 *ᵥ ftV u 1 3 = ftScal u 1 2 3 • ftV u 2 2 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (2*u^3 - 2*u^2 + u - 2) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-2*u^4 + 4*u^3 - 5*u^2 + 2*u) * hu
theorem ftFace_1_3_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 3 *ᵥ ftV u 1 0 = ftScal u 1 3 0 • ftV u 2 0 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_1_3_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 3 *ᵥ ftV u 1 1 = ftScal u 1 3 1 • ftV u 2 3 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_1_3_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 1 3 *ᵥ ftV u 1 2 = ftScal u 1 3 2 • ftV u 2 2 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_2_0_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 0 *ᵥ ftV u 2 1 = ftScal u 2 0 1 • ftV u 1 0 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (u^3 + u + 1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-u^4 + u^3 - 2*u^2 - 1) * hu
theorem ftFace_2_0_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 0 *ᵥ ftV u 2 2 = ftScal u 2 0 2 • ftV u 1 3 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-3*u^3 + 2*u^2 - 1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (3*u^4 - 5*u^3 + 7*u^2 - 3*u + 1) * hu
theorem ftFace_2_0_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 0 *ᵥ ftV u 2 3 = ftScal u 2 0 3 • ftV u 1 1 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-u^3 + u^2) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (u^4 - 2*u^3 + 2*u^2 - u) * hu
theorem ftFace_2_1_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 1 *ᵥ ftV u 2 0 = ftScal u 2 1 0 • ftV u 1 0 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_2_1_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 1 *ᵥ ftV u 2 2 = ftScal u 2 1 2 • ftV u 1 2 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_2_1_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 1 *ᵥ ftV u 2 3 = ftScal u 2 1 3 • ftV u 1 1 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_2_2_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 2 *ᵥ ftV u 2 0 = ftScal u 2 2 0 • ftV u 0 1 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-3*u - 1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_2_2_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 2 *ᵥ ftV u 2 1 = ftScal u 2 2 1 • ftV u 0 0 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-u - 1) * hu
theorem ftFace_2_2_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 2 *ᵥ ftV u 2 3 = ftScal u 2 2 3 • ftV u 0 3 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-1) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (u) * hu
theorem ftFace_2_3_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 3 *ᵥ ftV u 2 0 = ftScal u 2 3 0 • ftV u 0 0 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_2_3_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 3 *ᵥ ftV u 2 1 = ftScal u 2 3 1 • ftV u 0 2 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
theorem ftFace_2_3_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftPair u 2 3 *ᵥ ftV u 2 2 = ftScal u 2 3 2 • ftV u 0 1 := by
  ext e; fin_cases e
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu
  · simp [ftPair, ftV, ftScal, rileyX, rileyXinv, rileyY, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hu

/-- **Face pairings on vertices**: each pairing carries the vertices of its face to the
vertices of the partner face (projectively, with scalar `ftScal`). -/
theorem ftFace {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (i : Fin 3) (k m : Fin 4) (hm : m ≠ k) :
    ftPair u i k *ᵥ ftV u i m =
      ftScal u i k m • ftV u (ftGluing.partner i k).1 (ftGluing.perm i k m) := by
  fin_cases i <;> fin_cases k <;> fin_cases m <;> first | exact absurd rfl hm | skip
  · exact ftFace_0_0_1 hu
  · exact ftFace_0_0_2 hu
  · exact ftFace_0_0_3 hu
  · exact ftFace_0_1_0 hu
  · exact ftFace_0_1_2 hu
  · exact ftFace_0_1_3 hu
  · exact ftFace_0_2_0 hu
  · exact ftFace_0_2_1 hu
  · exact ftFace_0_2_3 hu
  · exact ftFace_0_3_0 hu
  · exact ftFace_0_3_1 hu
  · exact ftFace_0_3_2 hu
  · exact ftFace_1_0_1 hu
  · exact ftFace_1_0_2 hu
  · exact ftFace_1_0_3 hu
  · exact ftFace_1_1_0 hu
  · exact ftFace_1_1_2 hu
  · exact ftFace_1_1_3 hu
  · exact ftFace_1_2_0 hu
  · exact ftFace_1_2_1 hu
  · exact ftFace_1_2_3 hu
  · exact ftFace_1_3_0 hu
  · exact ftFace_1_3_1 hu
  · exact ftFace_1_3_2 hu
  · exact ftFace_2_0_1 hu
  · exact ftFace_2_0_2 hu
  · exact ftFace_2_0_3 hu
  · exact ftFace_2_1_0 hu
  · exact ftFace_2_1_2 hu
  · exact ftFace_2_1_3 hu
  · exact ftFace_2_2_0 hu
  · exact ftFace_2_2_1 hu
  · exact ftFace_2_2_3 hu
  · exact ftFace_2_3_0 hu
  · exact ftFace_2_3_1 hu
  · exact ftFace_2_3_2 hu

theorem ftCusp_0_0_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 0 1 ^ 2 * ftPsi u 1 2 = ftPsi u 0 1 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_0_0_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 0 2 ^ 2 * ftPsi u 1 1 = ftPsi u 0 2 := by
  simp [ftScal, ftPsi] <;> linear_combination (u^7 - u^6 + 6*u^5 - 3*u^4 + 12*u^3 + 8*u + 4) * hu
theorem ftCusp_0_0_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 0 3 ^ 2 * ftPsi u 1 3 = ftPsi u 0 3 := by
  simp [ftScal, ftPsi] <;> linear_combination (-u^3 - u^2 - 2*u - 1) * hu
theorem ftCusp_0_1_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 1 0 ^ 2 * ftPsi u 1 2 = ftPsi u 0 0 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_0_1_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 1 2 ^ 2 * ftPsi u 1 0 = ftPsi u 0 2 := by
  simp [ftScal, ftPsi] <;> linear_combination (4*u^9 + 21*u^7 + 3*u^6 + 38*u^5 + 13*u^4 + 28*u^3 + 16*u^2 + 8*u + 4) * hu
theorem ftCusp_0_1_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 1 3 ^ 2 * ftPsi u 1 3 = ftPsi u 0 3 := by
  simp [ftScal, ftPsi] <;> linear_combination (-u^3 - u^2 - 2*u - 1) * hu
theorem ftCusp_0_2_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 2 0 ^ 2 * ftPsi u 2 1 = ftPsi u 0 0 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_0_2_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 2 1 ^ 2 * ftPsi u 2 0 = ftPsi u 0 1 := by
  simp [ftScal, ftPsi] <;> linear_combination (4*u^9 + 21*u^7 + 3*u^6 + 38*u^5 + 13*u^4 + 28*u^3 + 16*u^2 + 8*u + 4) * hu
theorem ftCusp_0_2_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 2 3 ^ 2 * ftPsi u 2 3 = ftPsi u 0 3 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_0_3_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 3 0 ^ 2 * ftPsi u 2 0 = ftPsi u 0 0 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_0_3_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 3 1 ^ 2 * ftPsi u 2 2 = ftPsi u 0 1 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_0_3_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 0 3 2 ^ 2 * ftPsi u 2 1 = ftPsi u 0 2 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_1_0_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 0 1 ^ 2 * ftPsi u 0 2 = ftPsi u 1 1 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_1_0_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 0 2 ^ 2 * ftPsi u 0 1 = ftPsi u 1 2 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_1_0_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 0 3 ^ 2 * ftPsi u 0 3 = ftPsi u 1 3 := by
  simp [ftScal, ftPsi] <;> linear_combination (u^7 - u^6 + 4*u^5 - 3*u^4 + 5*u^3 - u^2 + 2*u + 1) * hu
theorem ftCusp_1_1_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 1 0 ^ 2 * ftPsi u 0 2 = ftPsi u 1 0 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_1_1_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 1 2 ^ 2 * ftPsi u 0 0 = ftPsi u 1 2 := by
  simp [ftScal, ftPsi] <;> linear_combination (4*u^9 + 21*u^7 + 3*u^6 + 38*u^5 + 13*u^4 + 28*u^3 + 16*u^2 + 8*u + 4) * hu
theorem ftCusp_1_1_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 1 3 ^ 2 * ftPsi u 0 3 = ftPsi u 1 3 := by
  simp [ftScal, ftPsi] <;> linear_combination (u^7 - u^6 + 4*u^5 - 3*u^4 + 5*u^3 - u^2 + 2*u + 1) * hu
theorem ftCusp_1_2_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 2 0 ^ 2 * ftPsi u 2 1 = ftPsi u 1 0 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_1_2_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 2 1 ^ 2 * ftPsi u 2 3 = ftPsi u 1 1 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_1_2_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 2 3 ^ 2 * ftPsi u 2 2 = ftPsi u 1 3 := by
  simp [ftScal, ftPsi] <;> linear_combination (u^3 - u^2 + 2*u - 3) * hu
theorem ftCusp_1_3_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 3 0 ^ 2 * ftPsi u 2 0 = ftPsi u 1 0 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_1_3_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 3 1 ^ 2 * ftPsi u 2 3 = ftPsi u 1 1 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_1_3_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 1 3 2 ^ 2 * ftPsi u 2 2 = ftPsi u 1 2 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_2_0_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 0 1 ^ 2 * ftPsi u 1 0 = ftPsi u 2 1 := by
  simp [ftScal, ftPsi] <;> linear_combination (4*u^9 + 21*u^7 + 3*u^6 + 38*u^5 + 13*u^4 + 28*u^3 + 16*u^2 + 8*u + 4) * hu
theorem ftCusp_2_0_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 0 2 ^ 2 * ftPsi u 1 3 = ftPsi u 2 2 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_2_0_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 0 3 ^ 2 * ftPsi u 1 1 = ftPsi u 2 3 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_2_1_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 1 0 ^ 2 * ftPsi u 1 0 = ftPsi u 2 0 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_2_1_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 1 2 ^ 2 * ftPsi u 1 2 = ftPsi u 2 2 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_2_1_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 1 3 ^ 2 * ftPsi u 1 1 = ftPsi u 2 3 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_2_2_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 2 0 ^ 2 * ftPsi u 0 1 = ftPsi u 2 0 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_2_2_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 2 1 ^ 2 * ftPsi u 0 0 = ftPsi u 2 1 := by
  simp [ftScal, ftPsi] <;> linear_combination (4*u^9 + 21*u^7 + 3*u^6 + 38*u^5 + 13*u^4 + 28*u^3 + 16*u^2 + 8*u + 4) * hu
theorem ftCusp_2_2_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 2 3 ^ 2 * ftPsi u 0 3 = ftPsi u 2 3 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_2_3_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 3 0 ^ 2 * ftPsi u 0 0 = ftPsi u 2 0 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_2_3_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 3 1 ^ 2 * ftPsi u 0 2 = ftPsi u 2 1 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
theorem ftCusp_2_3_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    ftScal u 2 3 2 ^ 2 * ftPsi u 0 1 = ftPsi u 2 2 := by
  simp [ftScal, ftPsi] <;> linear_combination (0) * hu
/-- **Cusp potential**: on every crossing, `scal² · ψ(target) = ψ(source)`. -/
theorem ftCusp {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (i : Fin 3) (k m : Fin 4) (hm : m ≠ k) :
    ftScal u i k m ^ 2 * ftPsi u (ftGluing.partner i k).1 (ftGluing.perm i k m) =
      ftPsi u i m := by
  fin_cases i <;> fin_cases k <;> fin_cases m <;> first | exact absurd rfl hm | skip
  · exact ftCusp_0_0_1 hu
  · exact ftCusp_0_0_2 hu
  · exact ftCusp_0_0_3 hu
  · exact ftCusp_0_1_0 hu
  · exact ftCusp_0_1_2 hu
  · exact ftCusp_0_1_3 hu
  · exact ftCusp_0_2_0 hu
  · exact ftCusp_0_2_1 hu
  · exact ftCusp_0_2_3 hu
  · exact ftCusp_0_3_0 hu
  · exact ftCusp_0_3_1 hu
  · exact ftCusp_0_3_2 hu
  · exact ftCusp_1_0_1 hu
  · exact ftCusp_1_0_2 hu
  · exact ftCusp_1_0_3 hu
  · exact ftCusp_1_1_0 hu
  · exact ftCusp_1_1_2 hu
  · exact ftCusp_1_1_3 hu
  · exact ftCusp_1_2_0 hu
  · exact ftCusp_1_2_1 hu
  · exact ftCusp_1_2_3 hu
  · exact ftCusp_1_3_0 hu
  · exact ftCusp_1_3_1 hu
  · exact ftCusp_1_3_2 hu
  · exact ftCusp_2_0_1 hu
  · exact ftCusp_2_0_2 hu
  · exact ftCusp_2_0_3 hu
  · exact ftCusp_2_1_0 hu
  · exact ftCusp_2_1_2 hu
  · exact ftCusp_2_1_3 hu
  · exact ftCusp_2_2_0 hu
  · exact ftCusp_2_2_1 hu
  · exact ftCusp_2_2_3 hu
  · exact ftCusp_2_3_0 hu
  · exact ftCusp_2_3_1 hu
  · exact ftCusp_2_3_2 hu

/-! ### Shapes and non-vanishing certificates (ring identities) -/
/-- Tetrahedron 0 has shape `1 − u` at its vertex `1`: `P₃ = P₁ + (1 − u)(P₂ − P₁)`. -/
theorem ftShape_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    (-u^2 + u - 2) = (-3*u^2 + 2*u - 5) + (1 - u) * ((u^2 + 2) - (-3*u^2 + 2*u - 5)) := by
  linear_combination (4) * hu
/-- Tetrahedron 1 has shape `1 − u` at its vertex `1`: `P₃ = P₁ + (1 − u)(P₂ − P₁)`. -/
theorem ftShape_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    (-2*u^2 + 2*u - 3) = (-u^2 + u - 1) + (1 - u) * ((-3*u^2 + 2*u - 5) - (-u^2 + u - 1)) := by
  linear_combination (-2) * hu
/-- Tetrahedron 2 has shape `1 − u` at its vertex `1`: `P₃ = P₁ + (1 − u)(P₂ − P₁)`. -/
theorem ftShape_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    (-u^2 + u - 1) = (u^2 + 2) + (1 - u) * ((-3*u^2 + 2*u - 5) - (u^2 + 2)) := by
  linear_combination (-4) * hu
/-- Certificate that `u` is a unit. -/
theorem ftCert_u {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    (u) * (u^2 - u + 2) = 1 := by
  linear_combination (1) * hu
/-- Certificate that `u² + 2` is invertible (up to an integer). -/
theorem ftCert_u2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    (u^2 + 2) * (1 - u) = 1 := by
  linear_combination (-1) * hu
/-- Certificate that the vertices `P₁ ≠ P₂` of tetrahedron 0. -/
theorem ftCert_edge_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    (4*u^2 - 2*u + 7) * (2*u - 1) = 1 := by
  linear_combination (8) * hu
/-- Certificate that the vertices `P₁ ≠ P₂` of tetrahedron 1. -/
theorem ftCert_edge_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    (-2*u^2 + u - 4) * (u^2 - u) = 1 := by
  linear_combination (1 - 2*u) * hu
/-- Certificate that the vertices `P₁ ≠ P₂` of tetrahedron 2. -/
theorem ftCert_edge_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    (-4*u^2 + 2*u - 7) * (1 - 2*u) = 1 := by
  linear_combination (8) * hu
end Ring
end QOU.Core.RileyIdealTriangulations
