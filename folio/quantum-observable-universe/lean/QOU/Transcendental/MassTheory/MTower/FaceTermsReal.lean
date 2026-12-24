import QOU.MassTheory.MTower.FaceTerms
import QOU.Transcendental.MassTheory.MTower.LogDetSubmodularReal
import QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal

/-!
# Archimedean `Real.log` Caps for `FaceTerms` (`ℝ`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/FaceTerms.lean`.

Archimedean step: T2 `hodge_faces_caps`
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.MTower.FaceTerms

open Matrix QOU.MassTheory.MTower.LogDetSubmodular

variable {n : Type*} [Fintype n] [DecidableEq n] {E : Type*} [DecidableEq E]

/-- **F1.** Edges and faces as disjoint groups of PSD rank-one terms (`Real.log`). -/
theorem sub_edges_faces {ιe ιf : Type*} [DecidableEq ιe] [DecidableEq ιf] {X : Matrix n n ℝ}
    (hX : X.PosDef) (g : E → n → ℝ) (Ge : ιe → Finset E) (Gf : ιf → Finset E)
    (edges : Finset ιe) (faces : Finset ιf)
    (hdisj : ∀ p ∈ edges.disjSum faces, ∀ p' ∈ edges.disjSum faces, p ≠ p' →
      Disjoint (Sum.elim Ge Gf p) (Sum.elim Ge Gf p')) :
    D X g ((edges.disjSum faces).biUnion (Sum.elim Ge Gf)) - D X g ∅ ≤
      ∑ p ∈ edges, (D X g (Ge p) - D X g ∅) + ∑ f ∈ faces, (D X g (Gf f) - D X g ∅) := by
  have h := sub_pairwise hX g (Sum.elim Ge Gf) (edges.disjSum faces) hdisj
  rwa [Finset.sum_disjSum] at h

/-- **The caps of the unit-weight face reading (`Real.log`).** -/
theorem hodge_faces_caps {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (z : ι → ℝ)
    (hz : ∀ i ∈ S, 0 < z i) :
    ∑ i ∈ S, 3 * Real.log (1 + 3 * z i) < (9 / 2) * ∑ i ∈ S, Real.log (1 + 2 * z i) ∧
      ∑ i ∈ S, 6 * Real.log (1 + 4 * z i) < 12 * ∑ i ∈ S, Real.log (1 + 2 * z i) := by
  have h3 := QOU.MassTheory.MTower.ContactSpectralFunctional.sum_triangle_sub_pairwise S hS z hz
  have h4 := QOU.MassTheory.MTower.ContactSpectralFunctional.sum_tetra_sub_pairwise S hS z hz
  constructor
  · have e : ∑ i ∈ S, 3 * Real.log (1 + 3 * z i) =
        (3 / 2) * ∑ i ∈ S, 2 * Real.log (1 + 3 * z i) := by
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl (fun i _ => by ring)
    rw [e]; linarith
  · have e : ∑ i ∈ S, 6 * Real.log (1 + 4 * z i) =
        2 * ∑ i ∈ S, 3 * Real.log (1 + 4 * z i) := by
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl (fun i _ => by ring)
    rw [e]; linarith

end QOU.MassTheory.MTower.FaceTerms
