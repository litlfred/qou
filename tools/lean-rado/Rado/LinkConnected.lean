/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.Fan
import Mathlib.Topology.Connected.Clopen
import Rado.PuncturedChart

/-!
# The triangles round a vertex are linked through edges

Bean `qou-eutb`, step 3 (links): towards the Euler number of a closed surface from Radó's
triangulation.

Let `T` be a finite triangulation of a space in which every point has arbitrarily small open
neighbourhoods whose punctured version is preconnected (true of any surface). Then any two
triangles at a vertex `v` are joined by a chain of triangles at `v`, each sharing with the next
an edge through `v`.

The proof splits the open star of `v` minus `v` by the class of the triangle a point lies in. The
two parts are open and disjoint, and `v` lies in the closure of each, so a small punctured
neighbourhood of `v` would be disconnected if there were two classes.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Topology

namespace FiniteTriangulation

variable {X : Type*} [TopologicalSpace X] (T : FiniteTriangulation X) (v : T.V)

/-- Two triangles at `v` sharing an edge through `v`. -/
def LinkAdj (s s' : Finset T.V) : Prop :=
  s ∈ T.faces ∧ s' ∈ T.faces ∧ ∃ w, w ≠ v ∧ v ∈ s ∧ w ∈ s ∧ v ∈ s' ∧ w ∈ s'

/-- The points of the realization, as a type. -/
abbrev R := ↥(realization T.faces)

variable {T}

theorem continuous_coord (u : T.V) : Continuous fun x : R T => (x : T.V → ℝ) u :=
  (continuous_apply u).comp continuous_subtype_val

theorem exists_face (x : R T) : ∃ s ∈ T.faces, ∀ u, 0 < (x : T.V → ℝ) u → u ∈ s := by
  obtain ⟨s, hs, hx⟩ := mem_iUnion₂.1 x.2
  refine ⟨s, hs, fun u hu => ?_⟩
  by_contra hus
  rw [(mem_simplex_iff s _).1 hx |>.2.1 u hus] at hu
  exact lt_irrefl _ hu

theorem coord_nonneg (x : R T) (u : T.V) : 0 ≤ (x : T.V → ℝ) u := by
  obtain ⟨s, -, hx⟩ := mem_iUnion₂.1 x.2
  exact ((mem_simplex_iff s _).1 hx).1 u

theorem coord_sum (x : R T) : ∑ u, (x : T.V → ℝ) u = 1 := by
  obtain ⟨s, -, hx⟩ := mem_iUnion₂.1 x.2
  exact ((mem_simplex_iff s _).1 hx).2.2

/-- The vertex `v` as a point of the realization. -/
noncomputable def vR (v : T.V) : R T := ⟨vertexVec v, T.vertexVec_mem_realization v⟩

/-- A point of the open star other than `v` has a second positive coordinate. -/
theorem exists_pos_ne {x : R T} (hx : x ≠ vR v) : ∃ w, w ≠ v ∧ 0 < (x : T.V → ℝ) w := by
  by_contra h
  push Not at h
  have h0 : ∀ w, w ≠ v → (x : T.V → ℝ) w = 0 := fun w hw =>
    le_antisymm (h w hw) (coord_nonneg x w)
  have hv : (x : T.V → ℝ) v = 1 := by
    rw [← coord_sum x, Finset.sum_eq_single v (fun w _ hw => h0 w hw) (by simp)]
  apply hx
  apply Subtype.ext
  funext w
  simp only [vR, vertexVec, Pi.single_apply]
  split_ifs with hw
  · rw [hw, hv]
  · exact h0 w hw

/-- Near `v`, inside any triangle at `v`, there are points with both `v` and a chosen second
vertex `w` of the triangle positive. -/
theorem exists_near {s : Finset T.V} (hs : s ∈ T.faces) (hv : v ∈ s) {w : T.V} (hw : w ∈ s)
    (hwv : w ≠ v) {N : Set (R T)} (hN : N ∈ 𝓝 (vR v)) :
    ∃ x ∈ N, 0 < (x : T.V → ℝ) v ∧ 0 < (x : T.V → ℝ) w := by
  let g : ℝ → (T.V → ℝ) := fun ε => (1 - ε) • vertexVec v + ε • vertexVec w
  have hg : Continuous g := by fun_prop
  have hgS : ∀ ε, 0 ≤ ε → ε ≤ 1 → g ε ∈ realization T.faces := fun ε h0 h1 =>
    mem_biUnion hs ((convex_convexHull ℝ _) (subset_convexHull ℝ (vertexVec '' (s : Set T.V)) (mem_image_of_mem _ hv))
      (subset_convexHull ℝ (vertexVec '' (s : Set T.V)) (mem_image_of_mem _ hw)) (by linarith) h0 (by ring))
  obtain ⟨u, hu, hsub⟩ := mem_nhds_subtype _ _ _ |>.1 hN
  have h0 : g 0 = vertexVec v := by simp [g]
  have hu0 : g ⁻¹' u ∈ 𝓝 (0 : ℝ) := hg.continuousAt.preimage_mem_nhds (by rw [h0]; exact hu)
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hu0
  set ε := min (δ / 2) (1 / 2) with hε
  have hε0 : 0 < ε := lt_min (by linarith) (by norm_num)
  have hε1 : ε ≤ 1 / 2 := min_le_right _ _
  have hεδ : ε < δ := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hdist : ε ∈ Metric.ball (0 : ℝ) δ := by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hε0]
    exact hεδ
  have hmem : g ε ∈ u := hball hdist
  refine ⟨⟨g ε, hgS ε hε0.le (by linarith)⟩, hsub hmem, ?_, ?_⟩
  · simp [g, vertexVec, hwv.symm]; linarith
  · simp [g, vertexVec, hwv]; exact hε0

open Relation in
/-- **Links are connected.** In a triangulated space whose points have small open neighbourhoods
with preconnected punctured versions, any two triangles at a vertex are joined by triangles at
the vertex, consecutive ones sharing an edge through it. -/
theorem link_connected
    (hloc : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ N ⊆ U, IsOpen N ∧ x ∈ N ∧ IsPreconnected (N \ {x}))
    {t t' : Finset T.V} (ht : t ∈ T.faces) (hvt : v ∈ t) (ht' : t' ∈ T.faces) (hvt' : v ∈ t') :
    ReflTransGen (T.LinkAdj v) t t' := by
  by_contra hnot
  set Rel : Finset T.V → Prop := fun s => ReflTransGen (T.LinkAdj v) t s
  -- two vertices besides `v` in a triangle
  have hsecond : ∀ s ∈ T.faces, v ∈ s → ∃ w ∈ s, w ≠ v := by
    intro s hs hv
    have h3 := T.card_face s hs
    by_contra h
    push Not at h
    have : s ⊆ {v} := fun w hw => by simp [h w hw]
    have := Finset.card_le_card this
    rw [h3, Finset.card_singleton] at this
    omega
  let P : Set (R T) := {x | 0 < (x : T.V → ℝ) v} ∩
    ⋃ w ∈ {w | w ≠ v ∧ ∃ s ∈ T.faces, v ∈ s ∧ w ∈ s ∧ Rel s}, {x | 0 < (x : T.V → ℝ) w}
  let Q : Set (R T) := {x | 0 < (x : T.V → ℝ) v} ∩
    ⋃ w ∈ {w | w ≠ v ∧ ∃ s ∈ T.faces, v ∈ s ∧ w ∈ s ∧ ¬ Rel s}, {x | 0 < (x : T.V → ℝ) w}
  have hopen : ∀ u : T.V, IsOpen {x : R T | 0 < (x : T.V → ℝ) u} := fun u =>
    isOpen_lt continuous_const (continuous_coord u)
  have hP : IsOpen P := (hopen v).inter (isOpen_biUnion fun w _ => hopen w)
  have hQ : IsOpen Q := (hopen v).inter (isOpen_biUnion fun w _ => hopen w)
  -- disjoint
  have hPQ : ∀ x, x ∈ P → x ∈ Q → False := by
    rintro x ⟨hxv, hxP⟩ ⟨-, hxQ⟩
    obtain ⟨w, ⟨hwv, s, hs, hvs, hws, hRs⟩, hxw⟩ := mem_iUnion₂.1 hxP
    obtain ⟨w', ⟨hwv', s', hs', hvs', hws', hRs'⟩, hxw'⟩ := mem_iUnion₂.1 hxQ
    obtain ⟨s0, hs0, hsub⟩ := exists_face x
    have h1 : Rel s0 := hRs.tail ⟨hs, hs0, w, hwv, hvs, hws, hsub v hxv, hsub w hxw⟩
    exact hRs' (h1.tail ⟨hs0, hs', w', hwv', hsub v hxv, hsub w' hxw', hvs', hws'⟩)
  -- the neighbourhood
  set p := T.homeo (vR v)
  have hS : T.homeo '' {x | 0 < (x : T.V → ℝ) v} ∈ 𝓝 p :=
    T.homeo.isOpenMap _ (hopen v) |>.mem_nhds ⟨vR v, by simp [vR, vertexVec], rfl⟩
  obtain ⟨N, hNS, hNo, hpN, hNc⟩ := hloc p _ hS
  set N' := T.homeo ⁻¹' N
  have hN'o : IsOpen N' := hNo.preimage T.homeo.continuous
  have hvN' : vR v ∈ N' := hpN
  have hN'n : N' ∈ 𝓝 (vR v) := hN'o.mem_nhds hvN'
  have hN'S : ∀ x ∈ N', 0 < (x : T.V → ℝ) v := by
    intro x hx
    obtain ⟨y, hy, hyx⟩ := hNS hx
    rw [T.homeo.injective hyx] at hy
    exact hy
  have hc : IsPreconnected (N' \ {vR v}) := by
    have : N' \ {vR v} = T.homeo.symm '' (N \ {p}) := by
      ext x
      simp only [mem_sdiff, mem_singleton_iff, mem_image, N', mem_preimage]
      constructor
      · rintro ⟨hx, hne⟩
        exact ⟨T.homeo x, ⟨hx, fun h => hne (T.homeo.injective h)⟩, by simp⟩
      · rintro ⟨y, ⟨hy, hne⟩, rfl⟩
        refine ⟨by simpa using hy, fun h => hne ?_⟩
        have := congrArg T.homeo h
        simpa [p] using this
    rw [this]
    exact hNc.image _ T.homeo.symm.continuous.continuousOn
  have hcov : N' \ {vR v} ⊆ P ∪ Q := by
    rintro x ⟨hx, hne⟩
    have hxv := hN'S x hx
    obtain ⟨w, hwv, hxw⟩ := exists_pos_ne v (x := x) hne
    obtain ⟨s0, hs0, hsub⟩ := exists_face x
    by_cases hR : Rel s0
    · exact Or.inl ⟨hxv, mem_iUnion₂.2 ⟨w, ⟨hwv, s0, hs0, hsub v hxv, hsub w hxw, hR⟩, hxw⟩⟩
    · exact Or.inr ⟨hxv, mem_iUnion₂.2 ⟨w, ⟨hwv, s0, hs0, hsub v hxv, hsub w hxw, hR⟩, hxw⟩⟩
  have hdisj : (N' \ {vR v}) ∩ (P ∩ Q) = ∅ :=
    eq_empty_iff_forall_notMem.2 fun x hx => hPQ x hx.2.1 hx.2.2
  -- points of each part near `v`
  have hne_v : ∀ x : R T, ∀ w, w ≠ v → 0 < (x : T.V → ℝ) w → x ≠ vR v := by
    intro x w hwv hxw h
    rw [h] at hxw
    simp [vR, vertexVec, hwv] at hxw
  obtain ⟨w, hwt, hwv⟩ := hsecond t ht hvt
  obtain ⟨x, hxN, hxv, hxw⟩ := exists_near v ht hvt hwt hwv hN'n
  obtain ⟨w', hwt', hwv'⟩ := hsecond t' ht' hvt'
  obtain ⟨y, hyN, hyv, hyw⟩ := exists_near v ht' hvt' hwt' hwv' hN'n
  have hxP : x ∈ P :=
    ⟨hxv, mem_iUnion₂.2 ⟨w, ⟨hwv, t, ht, hvt, hwt, ReflTransGen.refl⟩, hxw⟩⟩
  have hyQ : y ∈ Q := ⟨hyv, mem_iUnion₂.2 ⟨w', ⟨hwv', t', ht', hvt', hwt', hnot⟩, hyw⟩⟩
  rcases isPreconnected_iff_subset_of_disjoint.1 hc P Q hP hQ hcov hdisj with h | h
  · exact hPQ y (h ⟨hyN, hne_v y w' hwv' hyw⟩) hyQ
  · exact hPQ x hxP (h ⟨hxN, hne_v x w hwv hxw⟩)

open Relation in
/-- **Links are connected on a surface modelled on `ℂ`.** -/
theorem link_connected_of_charted [ChartedSpace ℂ X]
    {t t' : Finset T.V} (ht : t ∈ T.faces) (hvt : v ∈ t) (ht' : t' ∈ T.faces) (hvt' : v ∈ t') :
    ReflTransGen (T.LinkAdj v) t t' :=
  link_connected v (fun x _ hU => exists_open_punctured_preconnected x hU) ht hvt ht' hvt'

end FiniteTriangulation

end MathlibExt.Rado
