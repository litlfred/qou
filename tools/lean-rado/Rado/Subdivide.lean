/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.LocTriangulation
import Mathlib.Topology.Order.Lattice

/-!
# Making given points vertices

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, with a given finite set of points as
vertices.

Let `x` be a point of the realization whose positive coordinates are the vertex set `σ`. The
**stellar subdivision** at `x` adds one vertex `none` placed at `x`. Each triangle `t ⊇ σ` is
replaced by the triangles `{none} ∪ (t \ {w})` for `w ∈ σ`; the other triangles stay. The new
realization maps onto the old one by `F y = y ∘ some + y none • x`. Its inverse sends `z` to
`(z - s z • x, s z)`, where `s z = min_{w ∈ σ} z w / x w`. Both maps are continuous on the
whole space, so the subdivision is homeomorphic to the old realization. Old vertices keep their
place, and the new vertex is `x`.

Iterating over a finite set of points gives `Triangulation.exists_vertices`: every
triangulation can be refined so that a given finite set of points are vertices, and a finite
triangulation stays finite.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Topology

namespace Subdiv

variable {V : Type}

variable [DecidableEq V] in
/-- The new triangles: triangles not containing `σ`, moved to `Option V`, and the cones from
the new vertex over the faces `t \ {w}` of triangles `t ⊇ σ`, for `w ∈ σ`. -/
def faces (K : Set (Finset V)) (σ : Finset V) : Set (Finset (Option V)) :=
  {t' | (∃ t ∈ K, ¬ σ ⊆ t ∧ t' = t.map Function.Embedding.some) ∨
    (∃ t ∈ K, σ ⊆ t ∧ ∃ w ∈ σ, t' = insert none ((t.erase w).map Function.Embedding.some))}

/-- The map from the new realization to the old. -/
noncomputable def F (x : V → ℝ) (y : Option V → ℝ) : V → ℝ := fun v => y (some v) + y none * x v

/-- The barycentric weight of the new vertex: the smallest ratio `z w / x w` over `w ∈ σ`. -/
noncomputable def s (x : V → ℝ) (σ : Finset V) (hσ : σ.Nonempty) (z : V → ℝ) : ℝ :=
  σ.inf' hσ fun w => z w / x w

/-- The map from the old realization to the new. -/
noncomputable def G (x : V → ℝ) (σ : Finset V) (hσ : σ.Nonempty) (z : V → ℝ) : Option V → ℝ :=
  fun o => match o with
    | none => s x σ hσ z
    | some v => z v - s x σ hσ z * x v

theorem continuous_F (x : V → ℝ) : Continuous (F x) := by
  unfold F; fun_prop

theorem continuous_s (x : V → ℝ) (σ : Finset V) (hσ : σ.Nonempty) : Continuous (s x σ hσ) := by
  unfold s
  exact Continuous.finset_inf'_apply hσ fun w _ => (continuous_apply w).div_const _

theorem continuous_G (x : V → ℝ) (σ : Finset V) (hσ : σ.Nonempty) : Continuous (G x σ hσ) := by
  refine continuous_pi fun o => ?_
  cases o with
  | none => exact continuous_s x σ hσ
  | some v => exact (continuous_apply v).sub ((continuous_s x σ hσ).mul continuous_const)

theorem F_G (x : V → ℝ) (σ : Finset V) (hσ : σ.Nonempty) (z : V → ℝ) : F x (G x σ hσ z) = z := by
  funext v; simp [F, G]

variable [DecidableEq V]

theorem sum_insert_none (s₀ : Finset V) (y : Option V → ℝ) :
    ∑ o ∈ insert none (s₀.map Function.Embedding.some), y o = y none + ∑ v ∈ s₀, y (some v) := by
  rw [Finset.sum_insert (by simp), Finset.sum_map]; rfl

section

variable {K : Set (Finset V)} {x : V → ℝ} {σ : Finset V} (hσ : σ.Nonempty)
  (hpos : ∀ w ∈ σ, 0 < x w) (hzero : ∀ v ∉ σ, x v = 0) (hsum : ∑ v ∈ σ, x v = 1)
include hpos

omit [DecidableEq V] in
theorem s_nonneg {z : V → ℝ} (hz : ∀ v, 0 ≤ z v) : 0 ≤ s x σ hσ z :=
  Finset.le_inf' _ _ fun w hw => div_nonneg (hz w) (hpos w hw).le

omit [DecidableEq V] in
theorem s_le {z : V → ℝ} {w : V} (hw : w ∈ σ) : s x σ hσ z * x w ≤ z w := by
  have := Finset.inf'_le (fun w => z w / x w) hw
  rw [← le_div_iff₀ (hpos w hw)]; exact this

omit [DecidableEq V] in
theorem s_eq_zero {z : V → ℝ} (hz : ∀ v, 0 ≤ z v) {w : V} (hw : w ∈ σ) (hzw : z w = 0) :
    s x σ hσ z = 0 := by
  refine le_antisymm ?_ (s_nonneg hσ hpos hz)
  have := Finset.inf'_le (fun w => z w / x w) hw
  simp only [hzw, zero_div] at this
  exact this

include hzero hsum

omit [DecidableEq V] hpos in
theorem sum_x {t : Finset V} (ht : σ ⊆ t) : ∑ v ∈ t, x v = 1 := by
  rw [← hsum]
  exact (Finset.sum_subset ht fun v _ hv => hzero v hv).symm

theorem G_mem {z : V → ℝ} (hz : z ∈ realizationS K) : G x σ hσ z ∈ realizationS (faces K σ) := by
  simp only [realizationS, mem_iUnion] at hz ⊢
  obtain ⟨t, htK, hzt⟩ := hz
  rw [mem_simplex_iff'] at hzt
  obtain ⟨hz0, hzout, hzsum⟩ := hzt
  by_cases hσt : σ ⊆ t
  · obtain ⟨w₀, hw₀, hmin⟩ := Finset.exists_mem_eq_inf' hσ (fun w => z w / x w)
    have hs : s x σ hσ z = z w₀ / x w₀ := hmin
    have hxw₀ := hpos w₀ hw₀
    refine ⟨_, Or.inr ⟨t, htK, hσt, w₀, hw₀, rfl⟩, ?_⟩
    rw [mem_simplex_iff']
    refine ⟨fun o => ?_, fun o ho => ?_, ?_⟩
    · cases o with
      | none => exact s_nonneg hσ hpos hz0
      | some v =>
        show 0 ≤ z v - s x σ hσ z * x v
        by_cases hv : v ∈ σ
        · linarith [s_le hσ hpos (z := z) hv]
        · rw [hzero v hv]; simpa using hz0 v
    · cases o with
      | none => simp at ho
      | some v =>
        show z v - s x σ hσ z * x v = 0
        by_cases hvw : v = w₀
        · subst hvw; rw [hs]; field_simp; ring
        · have hvt : v ∉ t := by simpa [hvw] using ho
          rw [hzout v hvt, hzero v fun h => hvt (hσt h)]; ring
    · rw [sum_insert_none]
      show s x σ hσ z + ∑ v ∈ t.erase w₀, (z v - s x σ hσ z * x v) = 1
      have hw₀t : w₀ ∈ t := hσt hw₀
      have hterm : z w₀ - s x σ hσ z * x w₀ = 0 := by rw [hs]; field_simp; ring
      have := Finset.add_sum_erase t (fun v => z v - s x σ hσ z * x v) hw₀t
      rw [hterm, zero_add] at this
      rw [this, Finset.sum_sub_distrib, ← Finset.mul_sum, hzsum, sum_x hzero hsum hσt]
      ring
  · obtain ⟨w, hwσ, hwt⟩ := Finset.not_subset.mp hσt
    have hs0 : s x σ hσ z = 0 := s_eq_zero hσ hpos hz0 hwσ (hzout w hwt)
    refine ⟨_, Or.inl ⟨t, htK, hσt, rfl⟩, ?_⟩
    rw [mem_simplex_iff']
    refine ⟨fun o => ?_, fun o ho => ?_, ?_⟩
    · cases o with
      | none => show 0 ≤ s x σ hσ z; exact hs0.symm.le
      | some v => show 0 ≤ z v - s x σ hσ z * x v; rw [hs0]; simpa using hz0 v
    · cases o with
      | none => exact hs0
      | some v =>
        show z v - s x σ hσ z * x v = 0
        rw [hs0, hzout v (by simpa using ho)]; ring
    · rw [Finset.sum_map]
      show ∑ v ∈ t, (z v - s x σ hσ z * x v) = 1
      simpa [hs0] using hzsum

theorem F_mem {y : Option V → ℝ} (hy : y ∈ realizationS (faces K σ)) :
    F x y ∈ realizationS K ∧ G x σ hσ (F x y) = y := by
  simp only [realizationS, mem_iUnion] at hy
  obtain ⟨t', ht', hyt⟩ := hy
  rw [mem_simplex_iff'] at hyt
  obtain ⟨hy0, hyout, hysum⟩ := hyt
  have hFnn : ∀ v, 0 ≤ F x y v := fun v =>
    add_nonneg (hy0 _) (mul_nonneg (hy0 _) (by
      by_cases hv : v ∈ σ
      · exact (hpos v hv).le
      · rw [hzero v hv]))
  rcases ht' with ⟨t, htK, hσt, rfl⟩ | ⟨t, htK, hσt, w₀, hw₀, rfl⟩
  · have hn : y none = 0 := hyout none (by simp)
    obtain ⟨w, hwσ, hwt⟩ := Finset.not_subset.mp hσt
    have hFw : F x y w = 0 := by simp [F, hn, hyout (some w) (by simpa using hwt)]
    have hs0 : s x σ hσ (F x y) = 0 := s_eq_zero hσ hpos hFnn hwσ hFw
    refine ⟨?_, ?_⟩
    · simp only [realizationS, mem_iUnion]
      refine ⟨t, htK, ?_⟩
      rw [mem_simplex_iff']
      refine ⟨hFnn, fun v hv => ?_, ?_⟩
      · simp [F, hn, hyout (some v) (by simpa using hv)]
      · rw [Finset.sum_map] at hysum; simpa [F, hn] using hysum
    · funext o
      cases o with
      | none => simp [G, hs0, hn]
      | some v => simp [G, F, hs0, hn]
  · have hn0 : y (some w₀) = 0 := hyout (some w₀) (by simp)
    have hs : s x σ hσ (F x y) = y none := by
      refine le_antisymm ?_ (Finset.le_inf' _ _ fun w hw => ?_)
      · have := Finset.inf'_le (fun w => F x y w / x w) hw₀
        have hxw₀ := hpos w₀ hw₀
        simp only [F, hn0, zero_add] at this
        rwa [mul_div_cancel_right₀ _ hxw₀.ne'] at this
      · rw [le_div_iff₀ (hpos w hw)]
        simp only [F]; linarith [hy0 (some w)]
    refine ⟨?_, ?_⟩
    · simp only [realizationS, mem_iUnion]
      refine ⟨t, htK, ?_⟩
      rw [mem_simplex_iff']
      refine ⟨hFnn, fun v hv => ?_, ?_⟩
      · have : y (some v) = 0 := hyout (some v) (by simp [hv])
        simp [F, this, hzero v fun h => hv (hσt h)]
      · rw [sum_insert_none] at hysum
        show ∑ v ∈ t, (y (some v) + y none * x v) = 1
        rw [Finset.sum_add_distrib, ← Finset.mul_sum, sum_x hzero hsum hσt, mul_one,
          ← Finset.add_sum_erase t _ (hσt hw₀), hn0, zero_add]
        linarith
    · funext o
      cases o with
      | none => simp [G, hs]
      | some v => simp [G, F, hs]

/-- The subdivided realization is homeomorphic to the old one. -/
noncomputable def homeo : realizationS (faces K σ) ≃ₜ realizationS K where
  toFun y := ⟨F x y, (F_mem hσ hpos hzero hsum y.2).1⟩
  invFun z := ⟨G x σ hσ z, G_mem hσ hpos hzero hsum z.2⟩
  left_inv y := Subtype.ext (F_mem hσ hpos hzero hsum y.2).2
  right_inv z := Subtype.ext (F_G x σ hσ z)
  continuous_toFun := ((continuous_F x).comp continuous_subtype_val).subtype_mk _
  continuous_invFun := ((continuous_G x σ hσ).comp continuous_subtype_val).subtype_mk _

end

theorem card_faces {K : Set (Finset V)} (hK : ∀ t ∈ K, t.card = 3) {σ : Finset V} :
    ∀ t' ∈ faces K σ, t'.card = 3 := by
  rintro _ (⟨t, htK, -, rfl⟩ | ⟨t, htK, hσt, w, hw, rfl⟩)
  · simp [hK t htK]
  · rw [Finset.card_insert_of_notMem (by simp), Finset.card_map,
      Finset.card_erase_of_mem (hσt hw), hK t htK]

/-- The new triangles containing a vertex `o` lie among finitely many images of old triangles. -/
theorem faces_subset (K : Set (Finset V)) (σ : Finset V) (o : Option V) (a : V)
    (ha : o = none → a ∈ σ) :
    {t' | t' ∈ faces K σ ∧ o ∈ t'} ⊆
      (fun t : Finset V => t.map Function.Embedding.some) ''
          {t | t ∈ K ∧ (o.elim a id) ∈ t} ∪
        ⋃ w ∈ σ, (fun t : Finset V => insert none ((t.erase w).map Function.Embedding.some)) ''
          {t | t ∈ K ∧ (o.elim a id) ∈ t} := by
  rintro _ ⟨(⟨t, htK, hσt, rfl⟩ | ⟨t, htK, hσt, w, hw, rfl⟩), ho⟩
  · cases o with
    | none => simp at ho
    | some v => exact Or.inl ⟨t, ⟨htK, by simpa using ho⟩, rfl⟩
  · refine Or.inr (mem_biUnion hw ⟨t, ⟨htK, ?_⟩, rfl⟩)
    cases o with
    | none => exact hσt (ha rfl)
    | some v =>
      have : v ∈ t.erase w := by simpa using ho
      exact Finset.mem_of_mem_erase this

theorem finite_faces {K : Set (Finset V)} (hK : K.Finite) (σ : Finset V) :
    (faces K σ).Finite := by
  have : faces K σ ⊆ (fun t : Finset V => t.map Function.Embedding.some) '' K ∪
      ⋃ w ∈ σ, (fun t : Finset V => insert none ((t.erase w).map Function.Embedding.some)) '' K := by
    rintro _ (⟨t, htK, -, rfl⟩ | ⟨t, htK, -, w, hw, rfl⟩)
    · exact Or.inl ⟨t, htK, rfl⟩
    · exact Or.inr (mem_biUnion hw ⟨t, htK, rfl⟩)
  exact ((hK.image _).union (σ.finite_toSet.biUnion fun w _ => hK.image _)).subset this

end Subdiv

variable {X : Type*} [TopologicalSpace X]

/-- The vertex `v`, as a point of the realization. -/
theorem Triangulation.vertexVec_mem (T : Triangulation X) (v : T.V) :
    @vertexVec T.V T.decEqV v ∈ @realizationS T.V T.decEqV T.faces := by
  letI := T.decEqV
  obtain ⟨t, ht, hv⟩ := T.vertex_mem v
  exact mem_biUnion ht (subset_convexHull ℝ _ ⟨v, hv, rfl⟩)

/-- The point of `X` at the vertex `v`. -/
noncomputable def Triangulation.vertexPt (T : Triangulation X) (v : T.V) : X :=
  T.homeo ⟨_, T.vertexVec_mem v⟩

/-- One subdivision step: any point of `X` becomes a vertex, old vertices stay vertices, and a
finite triangulation stays finite. -/
theorem Triangulation.exists_vertex (T : Triangulation X) (p : X) :
    ∃ T' : Triangulation X, p ∈ range T'.vertexPt ∧ range T.vertexPt ⊆ range T'.vertexPt ∧
      (T.faces.Finite → T'.faces.Finite) := by
  letI := T.decEqV
  set x : T.V → ℝ := (T.homeo.symm p).1 with hxdef
  have hx : x ∈ realizationS T.faces := (T.homeo.symm p).2
  have hxp : T.homeo ⟨x, hx⟩ = p := T.homeo.apply_symm_apply p
  obtain ⟨t₀, ht₀, hxt₀⟩ := by simpa only [realizationS, mem_iUnion, exists_prop] using hx
  rw [mem_simplex_iff'] at hxt₀
  obtain ⟨hx0, hxout, hxsum⟩ := hxt₀
  set σ := t₀.filter fun v => 0 < x v with hσdef
  have hpos : ∀ w ∈ σ, 0 < x w := fun w hw => (Finset.mem_filter.mp hw).2
  have hzero : ∀ v ∉ σ, x v = 0 := by
    intro v hv
    by_cases hvt : v ∈ t₀
    · exact le_antisymm (not_lt.mp fun h => hv (Finset.mem_filter.mpr ⟨hvt, h⟩)) (hx0 v)
    · exact hxout v hvt
  have hsum : ∑ v ∈ σ, x v = 1 := by
    rw [← hxsum]
    exact Finset.sum_subset (Finset.filter_subset _ _) fun v _ hv => hzero v hv
  have hσ : σ.Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty] at h
    rw [h, Finset.sum_empty] at hsum
    exact zero_ne_one hsum
  by_cases h1 : σ.card = 1
  · -- `x` is already a vertex.
    obtain ⟨w, hw⟩ := Finset.card_eq_one.mp h1
    refine ⟨T, ⟨w, ?_⟩, subset_rfl, id⟩
    have hxw : x = vertexVec w := by
      funext v
      by_cases hv : v = w
      · subst hv; simpa [hw, vertexVec] using hsum
      · rw [hzero v (by simp [hw, hv])]; simp [vertexVec, hv]
    rw [← hxp]
    simp only [Triangulation.vertexPt, hxw]
  · have h2 : 1 < σ.card := lt_of_le_of_ne hσ.card_pos (Ne.symm h1)
    let T' : Triangulation X :=
      { V := Option T.V
        faces := Subdiv.faces T.faces σ
        card_face := Subdiv.card_faces T.card_face
        vertex_mem := by
          intro o
          cases o with
          | none =>
            obtain ⟨w, hw⟩ := hσ
            refine ⟨_, Or.inr ⟨t₀, ht₀, Finset.filter_subset _ _, w, hw, rfl⟩, by simp⟩
          | some v =>
            obtain ⟨t, ht, hv⟩ := T.vertex_mem v
            by_cases hσt : σ ⊆ t
            · obtain ⟨w, hw, hwv⟩ := Finset.exists_mem_ne h2 v
              exact ⟨_, Or.inr ⟨t, ht, hσt, w, hw, rfl⟩, by simp [hv, Ne.symm hwv]⟩
            · exact ⟨_, Or.inl ⟨t, ht, hσt, rfl⟩, by simpa using hv⟩
        locFin := by
          intro o
          obtain ⟨a, ha⟩ := hσ
          refine Set.Finite.subset ?_ (Subdiv.faces_subset T.faces σ o a fun _ => ha)
          exact ((T.locFin _).image _).union
            (σ.finite_toSet.biUnion fun w _ => (T.locFin _).image _)
        homeo := (Subdiv.homeo hσ hpos hzero hsum).trans T.homeo }
    refine ⟨T', ⟨none, ?_⟩, ?_, fun hf => Subdiv.finite_faces hf σ⟩
    · rw [← hxp]
      show T.homeo ⟨Subdiv.F x (vertexVec none), _⟩ = T.homeo ⟨x, hx⟩
      congr 2
      funext v; simp [Subdiv.F, vertexVec]
    · rintro _ ⟨v, rfl⟩
      refine ⟨some v, ?_⟩
      show T.homeo ⟨Subdiv.F x (vertexVec (some v)), _⟩ = T.homeo ⟨vertexVec v, _⟩
      congr 2
      funext u; by_cases h : u = v
      · subst h; simp [Subdiv.F, vertexVec]
      · simp [Subdiv.F, vertexVec, h]

/-- **Radó with given vertices.** Any triangulation can be refined so that a given finite set of
points are vertices; a finite triangulation stays finite. -/
theorem Triangulation.exists_vertices (T : Triangulation X) {P : Set X} (hP : P.Finite) :
    ∃ T' : Triangulation X, P ⊆ range T'.vertexPt ∧ (T.faces.Finite → T'.faces.Finite) := by
  induction P, hP using Set.Finite.induction_on with
  | empty => exact ⟨T, empty_subset _, id⟩
  | @insert p P _ _ ih =>
    obtain ⟨T₁, hT₁, hf₁⟩ := ih
    obtain ⟨T₂, hp, hsub, hf₂⟩ := T₁.exists_vertex p
    exact ⟨T₂, insert_subset hp (hT₁.trans hsub), fun h => hf₂ (hf₁ h)⟩

end MathlibExt.Rado
