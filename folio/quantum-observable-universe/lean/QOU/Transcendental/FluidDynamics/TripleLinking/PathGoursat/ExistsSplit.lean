import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.SgSymm
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.TriConvex

/-!
# Goursat's argument for additive functions of paths: `exists_split`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

Archimedean step: T2 `exists_split`

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

variable {F}

/-- Near the midpoint of a segment in `U` there is a point that sees a given finite set and splits the segment. -/
lemma exists_split (hU : IsOpen U) (gen : Generic U) {a b : U} (h : segment ℝ (a : V) b ⊆ U) {s : Set V} (fs : s.Finite) (hs : s ⊆ U) {η : ℝ} (hη : 0 < η) :
    ∃ m : U, (∀ x ∈ s, segment ℝ x (m : V) ⊆ U) ∧ segment ℝ (a : V) m ⊆ U ∧ segment ℝ (m : V) b ⊆ U ∧
      ‖(m : V) - (2 : ℝ)⁻¹ • ((a : V) + b)‖ ≤ η ∧ ∀ F : PathHom U A, F.sg a b = F.sg a m + F.sg m b := by
  have cs : IsCompact (segment ℝ (a : V) b) := by
    rw [segment_eq_image_lineMap]; exact isCompact_Icc.image AffineMap.lineMap_continuous
  obtain ⟨δ, hδ, hd⟩ := cs.exists_cthickening_subset_open hU h
  have cv : Convex ℝ (Metric.cthickening δ (segment ℝ (a : V) b)) := (convex_segment _ _).cthickening δ
  obtain ⟨m, hm, hb⟩ := (gen (insert (a : V) (insert (b : V) s)) ((fs.insert _).insert _) (by
    intro x hx
    simp only [mem_insert_iff] at hx
    rcases hx with rfl | rfl | hx
    exacts [a.2, b.2, hs hx])).exists_dist_lt ((2 : ℝ)⁻¹ • ((a : V) + b)) (lt_min hδ hη)
  have mids : (2 : ℝ)⁻¹ • ((a : V) + b) ∈ segment ℝ (a : V) b :=
    ⟨2⁻¹, 2⁻¹, by norm_num, by norm_num, by norm_num, by rw [smul_add]⟩
  have mC : m ∈ Metric.cthickening δ (segment ℝ (a : V) b) :=
    Metric.mem_cthickening_of_dist_le _ _ _ _ mids (by rw [dist_comm]; exact (hb.trans_le (min_le_left _ _)).le)
  have sC := Metric.self_subset_cthickening (δ := δ) (segment ℝ (a : V) b)
  have ha' := sC (left_mem_segment ℝ (a : V) b)
  have hb' := sC (right_mem_segment ℝ (a : V) b)
  refine ⟨⟨m, hd mC⟩, fun x hx => hm x (by simp [hx]), hm _ (by simp), by rw [segment_symm]; exact hm _ (by simp), ?_, fun F => ?_⟩
  · rw [← dist_eq_norm, dist_comm]; exact (hb.trans_le (min_le_right _ _)).le
  · have := tri_convex (F := F) cv hd (a := a) (b := ⟨m, hd mC⟩) (c := b) ha' mC hb'
    rw [tri, sg_symm a b] at this
    exact (sub_eq_zero.1 (by rw [sub_eq_add_neg]; exact this)).symm

end PathHom

end QOU.TripleLinking
