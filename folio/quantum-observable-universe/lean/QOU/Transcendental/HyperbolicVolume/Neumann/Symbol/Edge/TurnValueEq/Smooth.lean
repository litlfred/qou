import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.TriangleTurn

/-!
# The term of an edge is well defined: `smooth`

Archimedean step: T3 IsEdgeTurn.smooth
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set

open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {u u' : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- The logarithms are smooth along the edge. -/
theorem IsEdgeTurn.smooth {L : LabelSystem u A} {L' : LabelSystem u' A} {m n : A} {φ : (Fin 3 → ℝ) → ℂ} {k s : A → ℤ} (h : IsEdgeTurn L L' m n φ k s) :
    ∃ W : Set ℝ, IsOpen W ∧ Icc 0 1 ⊆ W ∧ ContDiffOn ℝ 1 (fun t => L.l m (edgePt (L.pos m) (L.pos n) t)) W ∧
      ContDiffOn ℝ 1 (fun t => L'.l m (edgePt (L.pos m) (L.pos n) t)) W := by
  obtain ⟨β', hβ⟩ := h
  let v : Fin 3 → Fin 3 → ℝ := ![L.pos m, L.pos n, L.pos n]
  obtain ⟨hVo, hP, -⟩ := contDiffOn_straightPt v
  have hO : IsOpen ({q | 0 < rad v q} ∩ straightPt v ⁻¹' (L.N m ∩ L'.N m)) := hP.continuousOn.isOpen_inter_preimage hVo ((L.isOpen m).inter (L'.isOpen m))
  have hj : ContDiff ℝ 1 fun t : ℝ => (![t, 0] : Fin 2 → ℝ) := contDiff_pi.2 fun j => by
    fin_cases j
    exacts [contDiff_id, contDiff_const]
  have hP1 : ContDiffOn ℝ 1 (straightPt v) {q | 0 < rad v q} := hP.of_le (by exact WithTop.coe_le_coe.2 (le_top : (1 : ℕ∞) ≤ ⊤))
  refine ⟨_, hO.preimage hj.continuous, fun t ht => ⟨(hβ t ht).1, ((hβ t ht).2.2 m (Or.inl rfl)).1⟩, ?_, ?_⟩
  · exact ((L.smooth m).of_le (by norm_num)).comp (hP1.comp hj.contDiffOn fun t ht => ht.1) fun t ht => ht.2.1
  · exact ((L'.smooth m).of_le (by norm_num)).comp (hP1.comp hj.contDiffOn fun t ht => ht.1) fun t ht => ht.2.2

end QOU.HyperbolicVolume.Neumann
