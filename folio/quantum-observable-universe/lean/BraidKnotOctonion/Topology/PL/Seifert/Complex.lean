/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Disc
import BraidKnotOctonion.Topology.PL.Seifert.Loops
import BraidKnotOctonion.Topology.PL.ConnectedSum.EdgeSystem

set_option autoImplicit false

/-!
# Surfaces from lists of triangles in space

To write down an embedded surface it is enough to list its triangles as triples of points (`Triangles`). Then two triangles have a
vertex in common when the points are equal, and no names for the vertices have to be given.

* `SeifertSurface.triangles` : the triangles of a surface,
* `Triangles.exists_link` : a set of edges with one edge out of each vertex and one into it, without opposite edges, is the set of the
  edges of a link,
* `Triangles.surface` : **triangles that form one fan at each vertex are the triangles of a surface**, with the same Euler
  characteristic.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

/-- **Triangles in space** that meet only in common faces and have coherent orientations. -/
structure Triangles (T : Type) where
  /-- The vertices of a triangle, in the order of its orientation. -/
  P : T → Fin 3 → Fin 3 → ℝ
  frame : ∀ t, Frame ℝ (P t 0) (P t 1) (P t 2)
  meet : ∀ t u x, x ∈ convexHull ℝ (Set.range (P t)) → x ∈ convexHull ℝ (Set.range (P u)) →
    x ∈ convexHull ℝ (Set.range (P t) ∩ Set.range (P u))
  coh : Function.Injective fun x : T × Fin 3 => (P x.1 x.2, P x.1 (x.2 + 1))

section hull

variable {V : Type} [Fintype V] [DecidableEq V] {f : V → Fin 3 → ℝ}

/-- The points of a convex hull are the points with barycentric weights. -/
lemma mem_hull_iff {A : Finset V} {x : Fin 3 → ℝ} : x ∈ convexHull ℝ (f '' A) ↔ ∃ t, IsBaryOn A t ∧ realize f t = x := by
  constructor
  · intro h
    refine convexHull_min (t := {x | ∃ t, IsBaryOn A t ∧ realize f t = x}) ?_ ?_ h
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨h1, h2⟩ := isBaryOn_pair (pos := f) (mem_coe.1 hv) (mem_coe.1 hv) (zero_le_one' ℝ) le_rfl (add_zero 1)
      exact ⟨_, h1, by rw [h2]; module⟩
    · rintro _ ⟨t, ht, rfl⟩ _ ⟨s, hs, rfl⟩ a b ha hb hab
      refine ⟨fun v => a * t v + b * s v, ⟨fun v => add_nonneg (mul_nonneg ha (ht.1 v)) (mul_nonneg hb (hs.1 v)), ?_, fun v hv => ?_⟩, ?_⟩
      · rw [sum_add_distrib, ← mul_sum, ← mul_sum, ht.2.1, hs.2.1, mul_one, mul_one, hab]
      · change a * t v + b * s v = 0; rw [ht.2.2 v hv, hs.2.2 v hv, mul_zero, mul_zero, add_zero]
      · unfold realize
        rw [smul_sum, smul_sum, ← sum_add_distrib]
        exact sum_congr rfl fun v _ => by module
  · rintro ⟨t, ht, rfl⟩
    have e : realize f t = ∑ v ∈ A, t v • f v :=
      (sum_subset (subset_univ _) fun v _ hv => by rw [ht.2.2 v hv, zero_smul]).symm
    rw [e]
    refine (convex_convexHull ℝ _).sum_mem (fun v _ => ht.1 v) ?_ fun v hv => subset_convexHull ℝ _ ⟨v, hv, rfl⟩
    rw [← ht.2.1]
    exact sum_subset (subset_univ _) fun v _ hv => ht.2.2 v hv

omit [DecidableEq V] in
lemma ne_of_frame {a b c : Fin 3 → ℝ} (hp : Frame ℝ a b c) : a ≠ b ∧ a ≠ c ∧ b ≠ c :=
  ⟨fun e => one_ne_zero (hp 1 0 (by rw [e]; module)).1, fun e => one_ne_zero (hp 0 1 (by rw [e]; module)).2,
    fun e => one_ne_zero (hp 1 (-1) (by rw [e]; module)).1⟩

/-- On a triangle the weights are determined by the point. -/
lemma unique_of_frame {p : Fin 3 → V} (hp : Frame ℝ (f (p 0)) (f (p 1)) (f (p 2))) {t s : V → ℝ} (ht : IsBaryOn (univ.image p) t)
    (hs : IsBaryOn (univ.image p) s) (h : realize f t = realize f s) : t = s := by
  obtain ⟨h1, h2, h3⟩ := ne_of_frame hp
  have h1 : p 0 ≠ p 1 := fun e => h1 (congrArg f e)
  have h2 : p 0 ≠ p 2 := fun e => h2 (congrArg f e)
  have h3 : p 1 ≠ p 2 := fun e => h3 (congrArg f e)
  have inj : Function.Injective p := by
    intro i j e
    fin_cases i <;> fin_cases j <;> simp_all
  have hsum : ∀ {M : Type} [AddCommMonoid M] (g : V → M), (∀ v, v ∉ univ.image p → g v = 0) → ∑ v, g v = g (p 0) + g (p 1) + g (p 2) := by
    intro M _ g hg
    rw [← sum_subset (subset_univ (univ.image p)) fun v _ hv => hg v hv, sum_image fun i _ j _ e => inj e, Fin.sum_univ_three]
  have h1 := hsum t ht.2.2
  have h2 := hsum s hs.2.2
  rw [ht.2.1] at h1; rw [hs.2.1] at h2
  unfold realize at h
  rw [hsum (fun v => t v • f v) fun v hv => by change t v • f v = 0; rw [ht.2.2 v hv, zero_smul],
    hsum (fun v => s v • f v) fun v hv => by change s v • f v = 0; rw [hs.2.2 v hv, zero_smul]] at h
  obtain ⟨g1, g2⟩ := hp (t (p 1) - s (p 1)) (t (p 2) - s (p 2)) (by
    have e1 : t (p 0) = 1 - t (p 1) - t (p 2) := by linarith
    have e2 : s (p 0) = 1 - s (p 1) - s (p 2) := by linarith
    rw [e1, e2] at h
    rw [← sub_eq_zero] at h
    rw [← h]; module)
  funext v
  by_cases hv : v ∈ univ.image p
  · obtain ⟨i, -, rfl⟩ := mem_image.1 hv
    fin_cases i
    · change t (p 0) = s (p 0); linarith
    · change t (p 1) = s (p 1); linarith
    · change t (p 2) = s (p 2); linarith
  · rw [ht.2.2 v hv, hs.2.2 v hv]

end hull

namespace Shelling

variable {V W T : Type} [DecidableEq V] [DecidableEq W] {tri : T → Fin 3 → V} {f : V → W} (hf : Function.Injective f) (X : Finset T)

lemma dirs_comp : dirs (fun t k => f (tri t k)) X = (dirs tri X).image (Prod.map f f) := by
  unfold dirs; rw [image_image]; rfl

include hf in
/-- The names of the vertices do not matter. -/
lemma eul_comp : eul (fun t k => f (tri t k)) X = eul tri X := by
  have h1 : verts (fun t k => f (tri t k)) X = (verts tri X).image f := by unfold verts; rw [image_image]; rfl
  have hff := hf.prodMap hf
  have h2 : bd (fun t k => f (tri t k)) X = (bd tri X).image (Prod.map f f) := by
    unfold bd
    rw [dirs_comp, filter_image]
    congr 1
    refine filter_congr fun e _ => not_congr ?_
    exact hff.mem_finset_image (a := e.swap)
  unfold eul
  rw [h1, h2, card_image_of_injective _ hf, card_image_of_injective _ hff]

end Shelling

namespace Triangles

variable {T : Type} (Q : Triangles T)

lemma injective (t : T) : Function.Injective (Q.P t) := by
  obtain ⟨h1, h2, h3⟩ := ne_of_frame (Q.frame t)
  intro i j e
  fin_cases i <;> fin_cases j <;> simp_all

variable [Fintype T]

/-- The vertices. -/
noncomputable def vts : Finset (Fin 3 → ℝ) := univ.image fun x : T × Fin 3 => Q.P x.1 x.2

lemma mem_vts {t : T} {k : Fin 3} : Q.P t k ∈ Q.vts := mem_image.2 ⟨(t, k), mem_univ _, rfl⟩

/-- The vertices of a triangle, as elements of the set of the vertices. -/
noncomputable def tri (t : T) (k : Fin 3) : {x // x ∈ Q.vts} := ⟨Q.P t k, Q.mem_vts⟩

lemma image_tri (t : T) : Subtype.val '' (univ.image (Q.tri t) : Set {x // x ∈ Q.vts}) = Set.range (Q.P t) := by
  rw [coe_image, coe_univ, Set.image_univ, ← Set.range_comp]; rfl

theorem meets (t u : T) : MeetsProperly (Subtype.val : {x // x ∈ Q.vts} → Fin 3 → ℝ) (univ.image (Q.tri t)) (univ.image (Q.tri u)) := by
  intro w w' hw hw' h
  have h1 : realize Subtype.val w ∈ convexHull ℝ (Set.range (Q.P t)) := by
    rw [← image_tri]; exact mem_hull_iff.2 ⟨w, hw, rfl⟩
  have h2 : realize Subtype.val w ∈ convexHull ℝ (Set.range (Q.P u)) := by
    rw [← image_tri, h]; exact mem_hull_iff.2 ⟨w', hw', rfl⟩
  have h3 := Q.meet t u _ h1 h2
  rw [← image_tri, ← image_tri, ← Set.image_inter Subtype.val_injective, ← coe_inter] at h3
  obtain ⟨s, hs, h4⟩ := mem_hull_iff.1 h3
  have mono : ∀ {A B : Finset {x // x ∈ Q.vts}}, A ⊆ B → IsBaryOn A s → IsBaryOn B s := fun h hs => ⟨hs.1, hs.2.1, fun v hv => hs.2.2 v fun hA => hv (h hA)⟩
  rw [unique_of_frame (p := Q.tri t) (Q.frame t) hw (mono inter_subset_left hs) h4.symm,
    unique_of_frame (p := Q.tri u) (Q.frame u) hw' (mono inter_subset_right hs) (h.symm.trans h4.symm)]

variable [DecidableEq T]

/-- **A set of edges that closes up is a link.** -/
theorem exists_link {F : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hF : F ⊆ dirs Q.P univ) (out : ∀ {a b c}, (a, b) ∈ F → (a, c) ∈ F → b = c)
    (next : ∀ {a b}, (a, b) ∈ F → ∃ c, (b, c) ∈ F) (prev : ∀ {a b}, (a, b) ∈ F → ∃ c, (c, a) ∈ F) (opp : ∀ {a b}, (a, b) ∈ F → (b, a) ∉ F) :
    ∃ L : PolygonalLink ℝ (Fin 3 → ℝ), L.dedges = F := by
  have key : ∀ i : {e // e ∈ F}, ∃ x y : {x // x ∈ Q.vts}, x.1 = i.1.1 ∧ y.1 = i.1.2 ∧ x ≠ y ∧ ∃ t, x ∈ univ.image (Q.tri t) ∧ y ∈ univ.image (Q.tri t) := by
    rintro ⟨⟨a, b⟩, h⟩
    obtain ⟨t, -, k, e⟩ := mem_dirs.1 (hF h)
    obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
    refine ⟨Q.tri t k, Q.tri t (k + 1), e1, e2, fun e => ?_, t, mem_image_of_mem _ (mem_univ _), mem_image_of_mem _ (mem_univ _)⟩
    exact absurd (Q.injective t (congrArg Subtype.val e)) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
  have H : EdgeSystem ℝ (fun i : {e // e ∈ F} => i.1.1) fun i => i.1.2 := by
    refine ⟨fun i j u u' hu hu' h => ?_, fun i => ?_, fun i => ?_⟩
    · obtain ⟨x, y, h1, h2, h3, t, h4, h5⟩ := key i
      obtain ⟨x', y', h1', h2', h3', t', h4', h5'⟩ := key j
      obtain ⟨g1, g2⟩ := isBaryOn_pair (pos := Subtype.val) h4 h5 (by linarith [hu.2] : 0 ≤ 1 - u) hu.1 (by ring)
      obtain ⟨g1', g2'⟩ := isBaryOn_pair (pos := Subtype.val) h4' h5' (by linarith [hu'.2] : 0 ≤ 1 - u') hu'.1 (by ring)
      have h := Q.meets t t' _ _ g1 g1' (by rw [g2, g2', h1, h2, h1', h2']; exact h)
      have ev := fun v => congrFun h v
      simp only [Pi.add_apply] at ev
      have hxx : x = x' := by
        by_contra hne
        have e1 := ev x
        rw [Pi.single_eq_same, Pi.single_eq_of_ne h3, Pi.single_eq_of_ne hne] at e1
        have hxy : x = y' := by
          by_contra hne'
          rw [Pi.single_eq_of_ne hne'] at e1; linarith [hu.2]
        have e2 := ev x'
        rw [Pi.single_eq_same, Pi.single_eq_of_ne (Ne.symm hne), Pi.single_eq_of_ne h3'] at e2
        have hyx : x' = y := by
          by_contra hne'
          rw [Pi.single_eq_of_ne hne'] at e2; linarith [hu'.2]
        have g : (i.1.2, i.1.1) = j.1 := Prod.ext (by rw [← h2, ← hyx, h1']) (by rw [← h1, hxy, h2'])
        exact opp i.2 (g ▸ j.2)
      subst hxx
      have hij : i = j := by
        have e1 : i.1.1 = j.1.1 := by rw [← h1, h1']
        have : (i.1.1, j.1.2) ∈ F := by rw [e1]; exact j.2
        exact Subtype.ext (Prod.ext e1 (out i.2 this))
      refine ⟨hij, ?_⟩
      have e1 := ev x
      rw [Pi.single_eq_same, Pi.single_eq_of_ne h3, Pi.single_eq_same, Pi.single_eq_of_ne h3'] at e1
      linarith
    · obtain ⟨c, hc⟩ := next i.2; exact ⟨⟨_, hc⟩, rfl⟩
    · obtain ⟨c, hc⟩ := prev i.2; exact ⟨⟨_, hc⟩, rfl⟩
  obtain ⟨L, hL⟩ := H.exists_link
  refine ⟨L, hL.trans ?_⟩
  ext e
  simp [edgeSet]

omit [Fintype T] [DecidableEq T] in
/-- The relation that two triangles at `v` have an edge at `v` in common. -/
def Fan (P : T → Fin 3 → Fin 3 → ℝ) (v : Fin 3 → ℝ) (i j : T) : Prop :=
  ∃ w, w ≠ v ∧ (∃ k, P i k = v) ∧ (∃ k, P i k = w) ∧ (∃ k, P j k = v) ∧ ∃ k, P j k = w

/-- **The surface with these triangles.** -/
noncomputable def surface {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hfan : ∀ v i j, (∃ k, Q.P i k = v) → (∃ k, Q.P j k = v) → Relation.ReflTransGen (Fan Q.P v) i j)
    (hL : L.dedges = (bd Q.P univ : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)))) : SeifertSurface L where
  V := {x // x ∈ Q.vts}
  T := T
  pos := Subtype.val
  tri := Q.tri
  tri_injective t _ _ e := Q.injective t (congrArg Subtype.val e)
  meets := Q.meets
  coherent x y e := Q.coh (by
    obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
    exact Prod.ext (congrArg Subtype.val e1) (congrArg Subtype.val e2))
  used v := by
    obtain ⟨⟨t, k⟩, -, e⟩ := mem_image.1 v.2
    exact ⟨t, k, Subtype.ext e⟩
  fan v i j hi hj := by
    have e : ∀ {t} {v : {x // x ∈ Q.vts}}, (∃ k, Q.tri t k = v) ↔ ∃ k, Q.P t k = v.1 := fun {t v} =>
      exists_congr fun k => ⟨congrArg Subtype.val, fun h => Subtype.ext h⟩
    refine Relation.ReflTransGen.mono (fun a b h => ?_) _ _ (hfan v.1 i j (e.1 hi) (e.1 hj))
    obtain ⟨w, h1, h2, ⟨k, rfl⟩, h4, h5⟩ := h
    exact ⟨Q.tri a k, fun h => h1 (congrArg Subtype.val h), e.2 h2, ⟨k, rfl⟩, e.2 h4, e.2 h5⟩
  boundary := by
    rw [hL]
    ext e
    constructor
    · intro h
      obtain ⟨h1, h2⟩ := mem_bd.1 (mem_coe.1 h)
      obtain ⟨t, ht, k, rfl⟩ := mem_dirs.1 h1
      refine ⟨t, k, rfl, fun j l e => h2 (mem_dirs.2 ⟨j, mem_univ _, l, ?_⟩)⟩
      obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
      exact Prod.ext (congrArg Subtype.val e1) (congrArg Subtype.val e2)
    · rintro ⟨i, k, rfl, h⟩
      refine mem_coe.2 (mem_bd.2 ⟨mem_dirs.2 ⟨i, mem_univ _, k, rfl⟩, fun h' => ?_⟩)
      obtain ⟨j, -, l, e⟩ := mem_dirs.1 h'
      obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
      exact h j l (Prod.ext (Subtype.ext e1) (Subtype.ext e2))

end Triangles

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface L)

/-- The triangles of a surface. -/
noncomputable def triangles : Triangles S.T where
  P t k := S.pos (S.tri t k)
  frame t := by
    have h : ∀ k l : Fin 3, k ≠ l → S.tri t k ≠ S.tri t l := fun k l h e => h (S.tri_injective t e)
    exact frame_of_meets (S.meets t t) (mem_image_of_mem _ (mem_univ _)) (mem_image_of_mem _ (mem_univ _)) (mem_image_of_mem _ (mem_univ _))
      (h _ _ (by decide)) (h _ _ (by decide)) (h _ _ (by decide))
  meet t u x h1 h2 := by
    have e : ∀ t, Set.range (fun k => S.pos (S.tri t k)) = S.pos '' (univ.image (S.tri t) : Finset S.V) := fun t => by
      rw [coe_image, coe_univ, Set.image_univ, ← Set.range_comp]; rfl
    rw [e] at h1 h2 ⊢
    rw [e, ← Set.image_inter S.pos_injective, ← coe_inter]
    obtain ⟨w, hw, h3⟩ := mem_hull_iff.1 h1
    obtain ⟨w', hw', h4⟩ := mem_hull_iff.1 h2
    obtain rfl := S.meets t u w w' hw hw' (h3.trans h4.symm)
    refine mem_hull_iff.2 ⟨w, ⟨hw.1, hw.2.1, fun v hv => ?_⟩, h3⟩
    by_cases g : v ∈ univ.image (S.tri t)
    · exact hw'.2.2 v fun g' => hv (mem_inter.2 ⟨g, g'⟩)
    · exact hw.2.2 v g
  coh x y e := S.coherent (by
    obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
    exact Prod.ext (S.pos_injective e1) (S.pos_injective e2))

end SeifertSurface

namespace Triangles

variable {T : Type} [Fintype T] [DecidableEq T] (Q : Triangles T) {L : PolygonalLink ℝ (Fin 3 → ℝ)}
  (hfan : ∀ v i j, (∃ k, Q.P i k = v) → (∃ k, Q.P j k = v) → Relation.ReflTransGen (Fan Q.P v) i j)
  (hL : L.dedges = (bd Q.P univ : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))))

lemma eul_surface : 2 * (Q.surface hfan hL).euler = eul Q.P univ := by
  rw [← SeifertSurface.eul_univ]
  convert (eul_comp (tri := (Q.surface hfan hL).tri) (f := Subtype.val) Subtype.val_injective univ).symm
  all_goals first | rfl | (obtain rfl := eq_of_heq ‹_ ≍ _›; rfl) | (try simp)

lemma connected_surface (h : Conn Q.P univ) : (Q.surface hfan hL).Connected := by
  obtain ⟨t₀, -⟩ := h.1
  refine ⟨⟨t₀⟩, fun i j => ?_⟩
  have hR := Set.toFinite {j | Relation.ReflTransGen (fun i j => ∃ k l, Q.tri i k = Q.tri j l) i j}
  have := h.2 hR.toFinset (subset_univ _) ⟨i, hR.mem_toFinset.2 .refl⟩ fun u hu v _ huv => by
    obtain ⟨k, l, e⟩ := huv
    exact hR.mem_toFinset.2 (Relation.ReflTransGen.tail (hR.mem_toFinset.1 hu) ⟨k, l + 1, Subtype.ext (Prod.ext_iff.1 e).1⟩)
  have hj : j ∈ hR.toFinset := by rw [this]; exact Finset.mem_univ _
  exact hR.mem_toFinset.1 hj

end Triangles

end QOU.MathlibExt.PL
