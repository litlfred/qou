import QOU.MassTheory.MTower.LogDetSubmodular
import QOU.MassTheory.MTower.ContactSpectralFunctional

/-!
# F15e: faces, not edges — 2-cell terms on the nucleon simplex

Bean `qou-mx0b`, front F15e (owner-chosen lead "Faces, not edges (⁴He)"). Pre-registration
`computations/probes/mtower/mx0b/f15e_faces_preregistration.md`. Nothing adopted (#10604); the
pasted per-face constant is fitted and rejected.

* `sub_edges_faces` (F1): with PSD edge groups and PSD face groups,
  `D(all) − D(∅) ≤ Σ_edges (D(G_e) − D(∅)) + Σ_faces (D(F_f) − D(∅))`
  (a corollary of `LogDetSubmodular.sub_pairwise` on the disjoint union of the index sets).
* `ratio_K3_faces`, `ratio_K4_faces` (F1): if `B(3) ≤ 3 b_e + b_f`, `B(4) ≤ 6 b_e + 4 b_f` and
  `B(2) = b_e > 0`, then `B(3)/B(2) ≤ 3 + b_f/b_e` and `B(4)/B(2) ≤ 6 + 4 b_f/b_e`: face counting
  lifts the pairwise caps 3, 6 by an amount set by the face/edge gain ratio.
* `needs_face_ratio` (F3): a ratio `B(4)/B(2) ≥ r` forces `b_f/b_e ≥ (r − 6)/4` (and
  `B(3)/B(2) ≥ r` forces `b_f/b_e ≥ r − 3`) — necessary conditions on any derived face weight.
* `tetra_two_cycle` (F2): the four oriented face boundaries of the tetrahedron in the edge space
  `ℤ⁶` satisfy `∂f₁₂₃ − ∂f₀₂₃ + ∂f₀₁₃ − ∂f₀₁₂ = 0` (the closed `H₂` cycle), so they span at most
  3 directions: the cycle cannot enhance the face gain.

No `sorry`, no axiom.
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.MTower.FaceTerms

open Matrix QOU.MassTheory.MTower.LogDetSubmodular

variable {n : Type*} [Fintype n] [DecidableEq n] {E : Type*} [DecidableEq E]

/-- **F1.** Edges and faces as disjoint groups of PSD rank-one terms. -/
theorem sub_edges_faces {ιe ιf : Type*} [DecidableEq ιe] [DecidableEq ιf] {X : Matrix n n ℝ}
    (hX : X.PosDef) (g : E → n → ℝ) (Ge : ιe → Finset E) (Gf : ιf → Finset E)
    (edges : Finset ιe) (faces : Finset ιf)
    (hdisj : ∀ p ∈ edges.disjSum faces, ∀ p' ∈ edges.disjSum faces, p ≠ p' →
      Disjoint (Sum.elim Ge Gf p) (Sum.elim Ge Gf p')) :
    D X g ((edges.disjSum faces).biUnion (Sum.elim Ge Gf)) - D X g ∅ ≤
      ∑ p ∈ edges, (D X g (Ge p) - D X g ∅) + ∑ f ∈ faces, (D X g (Gf f) - D X g ∅) := by
  have h := sub_pairwise hX g (Sum.elim Ge Gf) (edges.disjSum faces) hdisj
  rwa [Finset.sum_disjSum] at h

/-- **F1, `K₃`.** `B(3)/B(2) ≤ 3 + b_f/b_e`. -/
theorem ratio_K3_faces (B3 be bf : ℝ) (hbe : 0 < be) (h : B3 ≤ 3 * be + bf) :
    B3 / be ≤ 3 + bf / be := by
  rw [div_le_iff₀ hbe, add_mul, div_mul_cancel₀ _ hbe.ne']; linarith

/-- **F1, `K₄`.** `B(4)/B(2) ≤ 6 + 4 b_f/b_e`. -/
theorem ratio_K4_faces (B4 be bf : ℝ) (hbe : 0 < be) (h : B4 ≤ 6 * be + 4 * bf) :
    B4 / be ≤ 6 + 4 * (bf / be) := by
  rw [div_le_iff₀ hbe, add_mul, mul_assoc, div_mul_cancel₀ _ hbe.ne']; linarith

/-- **F3.** What a target ratio forces on the face/edge gain ratio. -/
theorem needs_face_ratio (B3 B4 be bf r3 r4 : ℝ) (hbe : 0 < be) (h3 : B3 ≤ 3 * be + bf)
    (h4 : B4 ≤ 6 * be + 4 * bf) (hr3 : r3 ≤ B3 / be) (hr4 : r4 ≤ B4 / be) :
    r3 - 3 ≤ bf / be ∧ (r4 - 6) / 4 ≤ bf / be := by
  have a := ratio_K3_faces B3 be bf hbe h3
  have b := ratio_K4_faces B4 be bf hbe h4
  constructor <;> linarith

/-! ### F2 — the closed 2-cycle of the tetrahedron -/

/-- Edge coordinates of `K₄`: `01, 02, 03, 12, 13, 23` ↦ `0..5`. Oriented face boundaries
`∂[a,b,c] = [b,c] − [a,c] + [a,b]`. -/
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

end QOU.MassTheory.MTower.FaceTerms

/-! ### Stop-condition test: unit-weight Hodge 1-Laplacian on the nucleon simplex

Pre-registration `computations/probes/mtower/mx0b/f15e_stop_preregistration.md`. Unit cell weights
(the corpus convention for its Bring cochain complexes), so no per-face constant enters. With all
faces, `L₁ = B₁ᵀB₁ + B₂B₂ᵀ = A·I` on the edges of `Δ²` and of the 2-skeleton of `Δ³`
(`hodge_K3`, `hodge_K4`), so `B(3) = 3g(3c)`, `B(4) = 6g(4c)` against `B(2) = g(2c)`. Per slot
level `g` is `ln(1 + yz)`, and `triangle_sub_pairwise`, `tetra_sub_pairwise` give
`B(3) < 4.5 B(2)` and `B(4) < 12 B(2)` at every scale (`hodge_faces_caps`): the ⁴He ratio of this
reading is capped at `12`. -/

namespace QOU.MassTheory.MTower.FaceTerms

open Matrix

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

/-- **The caps of the unit-weight face reading.** Per slot level with coupling `z > 0`,
`3 ln(1+3z) < 4.5 ln(1+2z)` and `6 ln(1+4z) < 12 ln(1+2z)`; summed over any nonempty set of
levels the same strict caps hold for `B(3)/B(2)` and `B(4)/B(2)`. -/
theorem hodge_faces_caps {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (z : ι → ℝ)
    (hz : ∀ i ∈ S, 0 < z i) :
    ∑ i ∈ S, 3 * Real.log (1 + 3 * z i) < (9 / 2) * ∑ i ∈ S, Real.log (1 + 2 * z i) ∧
      ∑ i ∈ S, 6 * Real.log (1 + 4 * z i) < 12 * ∑ i ∈ S, Real.log (1 + 2 * z i) := by
  have h3 := QOU.MassTheory.MTower.ContactSpectralFunctional.sum_triangle_sub_pairwise S hS z hz
  have h4 := QOU.MassTheory.MTower.ContactSpectralFunctional.sum_tetra_sub_pairwise S hS z hz
  constructor
  · have e : ∑ i ∈ S, 3 * Real.log (1 + 3 * z i) = (3 / 2) * ∑ i ∈ S, 2 * Real.log (1 + 3 * z i) := by
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl (fun i _ => by ring)
    rw [e]; linarith
  · have e : ∑ i ∈ S, 6 * Real.log (1 + 4 * z i) = 2 * ∑ i ∈ S, 3 * Real.log (1 + 4 * z i) := by
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl (fun i _ => by ring)
    rw [e]; linarith

end QOU.MassTheory.MTower.FaceTerms
