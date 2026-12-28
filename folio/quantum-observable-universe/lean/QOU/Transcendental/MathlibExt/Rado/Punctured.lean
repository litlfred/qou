import QOU.Transcendental.MathlibExt.Rado.Triangulation
import Mathlib.Analysis.Convex.Star

/-!
# A face of a triangulation with its corners removed

Bean `qou-gu23`, step 3 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).

Every point of the closed simplex on `s` has nonnegative coordinates, all zero off `s`
(`simplex_subset_coords`), so the vertex `e_v` lies in it only when `v ∈ s`
(`mem_of_vertexVec_mem_simplex`). The barycentre `bary s` is a point of the simplex with every
coordinate on `s` positive (`bary_mem`, `bary_pos`). Remove the corners (`punctured`): when `s`
has at least two vertices, what is left is star-shaped about the barycentre
(`starConvex_punctured`), because a point strictly between the barycentre and the face is
positive in two coordinates and so is no vertex.

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

theorem simplex_subset_coords (s : Finset V) :
    simplex s ⊆ {x | (∀ w, 0 ≤ x w) ∧ ∀ w ∉ s, x w = 0} := by
  refine convexHull_min ?_ ?_
  · rintro _ ⟨v, hv, rfl⟩
    refine ⟨fun w => ?_, fun w hw => ?_⟩
    · simp only [vertexVec, Pi.single_apply]; split_ifs <;> norm_num
    · have : w ≠ v := fun h => hw (h ▸ hv)
      simp [vertexVec, this]
  · intro x hx y hy a b ha hb _
    refine ⟨fun w => ?_, fun w hw => ?_⟩
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      exact add_nonneg (mul_nonneg ha (hx.1 w)) (mul_nonneg hb (hy.1 w))
    · simp [hx.2 w hw, hy.2 w hw]

theorem mem_of_vertexVec_mem_simplex {s : Finset V} {v : V} (h : vertexVec v ∈ simplex s) :
    v ∈ s := by
  by_contra hv
  have := (simplex_subset_coords s h).2 v hv
  simp [vertexVec] at this

/-- The coordinates of a point of a simplex sum to one. -/
theorem sum_eq_one_of_mem_simplex [Fintype V] {s : Finset V} {x : V → ℝ} (hx : x ∈ simplex s) :
    ∑ w, x w = 1 := by
  refine (convexHull_min (t := {y : V → ℝ | ∑ w, y w = 1}) ?_ ?_ hx : _)
  · rintro _ ⟨v, -, rfl⟩
    simp [vertexVec]
  · intro y hy z hz a b _ _ hab
    simp only [Set.mem_setOf_eq, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
      ← Finset.mul_sum] at hy hz ⊢
    rw [hy, hz, mul_one, mul_one, hab]

/-- A point of a simplex with coordinate one at `v` is the corner `e_v`. -/
theorem eq_vertexVec_of_one_le [Fintype V] {s : Finset V} {x : V → ℝ} (hx : x ∈ simplex s)
    {v : V} (hv : 1 ≤ x v) : x = vertexVec v := by
  have hnn := (simplex_subset_coords s hx).1
  have hsum := sum_eq_one_of_mem_simplex hx
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ v)] at hsum
  have hrest : ∑ w ∈ Finset.univ.erase v, x w = 0 := by
    have := Finset.sum_nonneg (fun w (_ : w ∈ Finset.univ.erase v) => hnn w); linarith
  have hzero := (Finset.sum_eq_zero_iff_of_nonneg (fun w _ => hnn w)).1 hrest
  funext w
  by_cases hw : w = v
  · subst hw; simp [vertexVec]; linarith
  · simp [vertexVec, Pi.single_apply, hw, hzero w (Finset.mem_erase.2 ⟨hw, Finset.mem_univ _⟩)]

/-- The barycentre of a face. -/
noncomputable def bary (s : Finset V) : V → ℝ := s.centerMass (fun _ => (1 : ℝ)) vertexVec

theorem bary_mem (s : Finset V) (hs : s.Nonempty) : bary s ∈ simplex s :=
  Finset.centerMass_mem_convexHull _ (fun _ _ => zero_le_one)
    (by simpa using hs) (fun v hv => ⟨v, hv, rfl⟩)

theorem bary_pos (s : Finset V) {w : V} (hw : w ∈ s) : 0 < bary s w := by
  have hc : (0 : ℝ) < s.card := by exact_mod_cast Finset.card_pos.2 ⟨w, hw⟩
  simp only [bary, Finset.centerMass, Finset.sum_const, nsmul_eq_mul, mul_one, one_smul,
    Pi.smul_apply, Finset.sum_apply, vertexVec, smul_eq_mul]
  simp only [Pi.single_apply]
  rw [Finset.sum_ite_eq s w (fun _ => (1:ℝ))]
  simp [hw, hc]

/-- A closed face minus its corners. -/
def punctured (s : Finset V) : Set (V → ℝ) := simplex s \ (vertexVec '' (s : Set V))

theorem punctured_eq (s : Finset V) :
    punctured s = simplex s ∩ (vertexVec '' (s : Set V))ᶜ := rfl

theorem bary_mem_punctured (s : Finset V) (hs : 2 ≤ s.card) : bary s ∈ punctured s := by
  have hne : s.Nonempty := Finset.card_pos.1 (by omega)
  refine ⟨bary_mem s hne, ?_⟩
  rintro ⟨v, hv, hb⟩
  obtain ⟨w, hw, hwv⟩ := Finset.exists_mem_ne (by omega : 1 < s.card) v
  have := congrFun hb w
  simp [vertexVec, hwv] at this
  exact (bary_pos s hw).ne' this.symm

/-- The barycentre of a face with at least two corners has every coordinate below one. -/
theorem bary_lt_one [Fintype V] (s : Finset V) (hs : 2 ≤ s.card) (v : V) : bary s v < 1 := by
  have hne : s.Nonempty := Finset.card_pos.1 (by omega)
  obtain ⟨w, hw, hwv⟩ := Finset.exists_mem_ne (by omega : 1 < s.card) v
  have hnn := (simplex_subset_coords s (bary_mem s hne)).1
  have hsum := sum_eq_one_of_mem_simplex (bary_mem s hne)
  have hle : ∑ u ∈ ({v, w} : Finset V), bary s u ≤ ∑ u, bary s u :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun u _ _ => hnn u)
  rw [Finset.sum_pair (Ne.symm hwv)] at hle
  have := bary_pos s hw
  linarith

/-- **The segment from a corner toward the barycentre lies in the face minus its corners**,
except for the corner itself. -/
theorem segment_mem_punctured [Fintype V] (s : Finset V) (hs : 2 ≤ s.card) {v : V} (hv : v ∈ s)
    {ε : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1) :
    (1 - ε) • vertexVec v + ε • bary s ∈ punctured s := by
  have hne : s.Nonempty := Finset.card_pos.1 (by omega)
  refine ⟨(convex_convexHull ℝ _) (subset_convexHull ℝ _ (Set.mem_image_of_mem _ hv)) (bary_mem s hne)
    (by linarith) h0.le (by ring), ?_⟩
  rintro ⟨u, -, hpu⟩
  have h := congrFun hpu v
  have hb := bary_lt_one s hs v
  have hbp := bary_pos s hv
  by_cases huv : u = v
  · subst huv
    simp [vertexVec] at h
    nlinarith
  · simp [vertexVec, huv] at h
    nlinarith

/-- **A face minus its corners is star-shaped about its barycentre.** -/
theorem starConvex_punctured (s : Finset V) (hs : 2 ≤ s.card) :
    StarConvex ℝ (bary s) (punctured s) := by
  have hne : s.Nonempty := Finset.card_pos.1 (by omega)
  intro x hx a b ha hb hab
  refine ⟨(convex_convexHull ℝ _) (bary_mem s hne) hx.1 ha hb hab, ?_⟩
  rintro ⟨v, hv, hxv⟩
  rcases hb.lt_or_eq with hb' | rfl
  · rcases (eq_or_lt_of_le (show b ≤ 1 by linarith)) with rfl | hb1
    · apply hx.2; refine ⟨v, hv, ?_⟩; rw [hxv]; simp [show a = 0 by linarith]
    · obtain ⟨w, hw, hwv⟩ := Finset.exists_mem_ne (by omega : 1 < s.card) v
      have h := congrFun hxv w
      simp only [vertexVec, Pi.single_apply, hwv, if_false, Pi.add_apply, Pi.smul_apply,
        smul_eq_mul] at h
      have := bary_pos s hw
      have hxw := (simplex_subset_coords s hx.1).1 w
      nlinarith
  · obtain ⟨w, hw, hwv⟩ := Finset.exists_mem_ne (by omega : 1 < s.card) v
    have h := congrFun hxv w
    simp only [vertexVec, Pi.single_apply, hwv, if_false, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, zero_mul, add_zero] at h
    have := bary_pos s hw
    nlinarith

theorem FiniteTriangulation.punctured_subset_realization {X : Type*} [TopologicalSpace X]
    (T : FiniteTriangulation X) {t : Finset T.V} (ht : t ∈ T.faces) :
    punctured t ⊆ realization T.faces :=
  fun _ hx => Set.mem_biUnion ht hx.1

/-- A cell `s` of a face `t` (here an edge) lies, minus its corners, in the realization. -/
theorem FiniteTriangulation.punctured_subset_realization_of_subset {X : Type*}
    [TopologicalSpace X] (T : FiniteTriangulation X) {s t : Finset T.V} (ht : t ∈ T.faces)
    (hst : s ⊆ t) : punctured s ⊆ realization T.faces :=
  fun _ hx => Set.mem_biUnion ht (convexHull_mono (Set.image_mono (by exact_mod_cast hst)) hx.1)

/-- Every edge lies in a triangle. -/
theorem FiniteTriangulation.exists_face_of_mem_edges {X : Type*} [TopologicalSpace X]
    (T : FiniteTriangulation X) {e : Finset T.V} (he : e ∈ T.edges) : ∃ t ∈ T.faces, e ⊆ t := by
  obtain ⟨t, ht, he⟩ := Finset.mem_biUnion.1 he
  exact ⟨t, ht, (Finset.mem_powersetCard.1 he).1⟩

end MathlibExt.Rado
