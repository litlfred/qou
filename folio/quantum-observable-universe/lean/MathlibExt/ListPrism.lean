import MathlibExt.ListComplex

/-!
# Prism homotopies for complexes of lists

Let `f : V → V`.  The prism of a list `x₀, …, x_k` is the alternating sum of the lists
`x₀, …, xᵢ, f xᵢ, …, f x_k`, and the dual prism that of `g x₀, …, g xᵢ, xᵢ, …, x_k`.

* `OrderedClique.bdry_prismMap`: `∂ P + P ∂ = f_* - 1`.
* `OrderedClique.bdry_coprismMap`: `∂ Q + Q ∂ = 1 - g_*`.
* `OrderedClique.exists_bdry_eq_map_sub`, `OrderedClique.exists_bdry_eq_sub_map`: so a cycle of
  ordered cliques is homologous to its image when `f` is above the identity (`r x (f x)`), or
  below it, in a way compatible with the relation.

This is the usual homotopy between comparable maps of posets, for ordered simplices.
-/

namespace OrderedClique

open Finsupp

variable {k V : Type*} [CommRing k]

noncomputable section

theorem mapDomain_app (f : V → V) (v : V) (z : List V →₀ k) :
    mapDomain (List.map f) (app k [v] z) = app k [f v] (mapDomain (List.map f) z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp only [mapDomain_add, map_add, ha, hb]
  | single l c => simp [mapDomain_single]

theorem mapDomain_bdryList (f : V → V) (l : List V) :
    mapDomain (List.map f) (bdryList k l) = bdryList k (l.map f) := by
  have h := bdry_map (k := k) f (single l 1)
  simpa [mapDomain_single, bdry_single] using h.symm

variable (k) in
/-- The prism of a list. -/
def prism (f : V → V) : List V → (List V →₀ k)
  | [] => 0
  | v :: l => single (v :: (v :: l).map f) 1 - app k [v] (prism f l)

variable (k) in
/-- The prism, on chains. -/
def prismMap (f : V → V) : (List V →₀ k) →ₗ[k] (List V →₀ k) := linearCombination k (prism k f)

theorem prismMap_single (f : V → V) (l : List V) (c : k) :
    prismMap k f (single l c) = c • prism k f l := by simp [prismMap]

theorem prismMap_app (f : V → V) (v : V) (z : List V →₀ k) :
    prismMap k f (app k [v] z) =
      app k [v] (app k [f v] (mapDomain (List.map f) z)) - app k [v] (prismMap k f z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb, mapDomain_add]; abel
  | single l c =>
    rw [app_single, prismMap_single, prismMap_single, mapDomain_single, app_single, app_single,
      List.singleton_append, List.singleton_append, prism, smul_sub, map_smul]
    congr 1
    simp

theorem bdry_prism (f : V → V) (l : List V) :
    bdry k V (prism k f l) + prismMap k f (bdryList k l) = single (l.map f) 1 - single l 1 := by
  induction l with
  | nil => simp [prism, bdryList]
  | cons v l ih =>
    have e1 : (single (v :: (v :: l).map f) 1 : List V →₀ k) =
        app k [v] (single ((v :: l).map f) 1) := by rw [app_single]; rfl
    have e2 : bdry k V (single ((v :: l).map f) (1 : k)) =
        mapDomain (List.map f) (single l 1 - app k [v] (bdryList k l)) := by
      rw [bdry_single, one_smul, ← mapDomain_bdryList, bdryList]
    have e3 : mapDomain (List.map f) (single l 1 - app k [v] (bdryList k l)) =
        single (l.map f) 1 - app k [f v] (mapDomain (List.map f) (bdryList k l)) := by
      rw [show ∀ x y : List V →₀ k, mapDomain (List.map f) (x - y) =
        mapDomain (List.map f) x - mapDomain (List.map f) y from
          fun x y => map_sub (lmapDomain k k (List.map f)) x y, mapDomain_single, mapDomain_app]
    have ih' := congrArg (app k [v]) ih
    rw [map_add, map_sub] at ih'
    have e4 : (single ((v :: l).map f) 1 : List V →₀ k) =
        app k [f v] (single (l.map f) 1) := by rw [app_single]; rfl
    have e5 : (single (v :: l) 1 : List V →₀ k) = app k [v] (single l 1) := by rw [app_single]; rfl
    have h := eq_sub_of_add_eq ih'
    rw [prism, bdryList]
    simp only [map_sub]
    rw [e1, bdry_cons, e2, e3, bdry_cons, prismMap_app, prismMap_single, one_smul]
    simp only [map_sub]
    rw [e4, e5, h]
    abel

variable (k) in
/-- The dual prism of a list. -/
def coprism (g : V → V) : List V → (List V →₀ k)
  | [] => 0
  | v :: l => single (g v :: v :: l) 1 - app k [g v] (coprism g l)

variable (k) in
/-- The dual prism, on chains. -/
def coprismMap (g : V → V) : (List V →₀ k) →ₗ[k] (List V →₀ k) :=
  linearCombination k (coprism k g)

theorem coprismMap_single (g : V → V) (l : List V) (c : k) :
    coprismMap k g (single l c) = c • coprism k g l := by simp [coprismMap]

theorem coprismMap_app (g : V → V) (v : V) (z : List V →₀ k) :
    coprismMap k g (app k [v] z) = app k [g v] (app k [v] z) - app k [g v] (coprismMap k g z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]; abel
  | single l c =>
    simp only [app_single, coprismMap_single, List.singleton_append, coprism, smul_sub, map_smul,
      smul_single, smul_eq_mul, mul_one]

theorem bdry_coprism (g : V → V) (l : List V) :
    bdry k V (coprism k g l) + coprismMap k g (bdryList k l) = single l 1 - single (l.map g) 1 := by
  induction l with
  | nil => simp [coprism, bdryList]
  | cons v l ih =>
    have e1 : (single (g v :: v :: l) 1 : List V →₀ k) = app k [g v] (single (v :: l) 1) := by
      rw [app_single]; rfl
    have e5 : (single (v :: l) 1 : List V →₀ k) = app k [v] (single l 1) := by rw [app_single]; rfl
    have ih' := congrArg (app k [g v]) ih
    rw [map_add, map_sub] at ih'
    have e4 : (single ((v :: l).map g) 1 : List V →₀ k) =
        app k [g v] (single (l.map g) 1) := by rw [app_single]; rfl
    have h := eq_sub_of_add_eq ih'
    rw [coprism, bdryList]
    simp only [map_sub]
    rw [e1, bdry_cons, bdry_cons, bdry_single (v :: l), one_smul, bdryList, coprismMap_app,
      coprismMap_single, one_smul]
    simp only [map_sub]
    rw [e4, h]
    abel

/-! ### Cycles are homologous to their images -/

variable {r : V → V → Prop} {Y : Set V}

theorem prism_mem {f : V → V} (h1 : ∀ x ∈ Y, r x (f x))
    (h2 : ∀ x ∈ Y, ∀ y ∈ Y, r x y → r x (f y)) (h3 : ∀ x ∈ Y, ∀ y ∈ Y, r x y → r (f x) (f y))
    (hf : ∀ x ∈ Y, f x ∈ Y) (l : List V) : (∀ x ∈ l, x ∈ Y) → l.Pairwise r →
      prism k f l ∈ supported k k {m | m ∈ simplices r Y (l.length + 1) ∧
        ∀ x ∈ m, ∃ y ∈ l, x = y ∨ x = f y} := by
  induction l with
  | nil => exact fun _ _ => zero_mem _
  | cons v l ih =>
    intro hY hp
    rw [List.pairwise_cons] at hp
    have hv := hY v (by simp)
    have hl : ∀ x ∈ l, x ∈ Y := fun x hx => hY x (by simp [hx])
    refine sub_mem (single_mem_supported k _ (Set.mem_setOf.2 ⟨⟨fun x hx => ?_, ?_, by simp⟩,
      fun x hx => ?_⟩)) (app_mem (fun m hm => Set.mem_setOf.2 ⟨⟨fun x hx => ?_, ?_,
        by simp [hm.1.2.2]⟩, fun x hx => ?_⟩) (ih hl hp.2))
    · simp only [List.map_cons, List.mem_cons, List.mem_map] at hx
      rcases hx with rfl | rfl | ⟨y, hy, rfl⟩
      exacts [hv, hf _ hv, hf _ (hl y hy)]
    · simp only [List.map_cons, List.pairwise_cons, List.mem_cons, List.mem_map]
      refine ⟨?_, ?_, List.pairwise_map.2 (hp.2.imp_of_mem fun ha hb h => h3 _ (hl _ ha) _ (hl _ hb) h)⟩
      · rintro x (rfl | ⟨y, hy, rfl⟩)
        exacts [h1 _ hv, h2 _ hv _ (hl y hy) (hp.1 y hy)]
      · rintro x ⟨y, hy, rfl⟩
        exact h3 _ hv _ (hl y hy) (hp.1 y hy)
    · simp only [List.map_cons, List.mem_cons, List.mem_map] at hx
      rcases hx with rfl | rfl | ⟨y, hy, rfl⟩
      · exact ⟨_, List.mem_cons_self, Or.inl rfl⟩
      · exact ⟨_, List.mem_cons_self, Or.inr rfl⟩
      · exact ⟨y, by simp [hy], Or.inr rfl⟩
    · rcases List.mem_cons.1 (by simpa using hx) with rfl | hx
      · exact hv
      · exact hm.1.1 x hx
    · refine List.pairwise_cons.2 ⟨fun x hx => ?_, hm.1.2.1⟩
      obtain ⟨y, hy, rfl | rfl⟩ := hm.2 x hx
      exacts [hp.1 _ hy, h2 _ hv _ (hl y hy) (hp.1 y hy)]
    · rcases List.mem_cons.1 (by simpa using hx) with rfl | hx
      · exact ⟨_, List.mem_cons_self, Or.inl rfl⟩
      · obtain ⟨y, hy, h⟩ := hm.2 x hx
        exact ⟨y, by simp [hy], h⟩

theorem coprism_mem {g : V → V} (h1 : ∀ x ∈ Y, r (g x) x)
    (h2 : ∀ x ∈ Y, ∀ y ∈ Y, r x y → r (g x) y) (h3 : ∀ x ∈ Y, ∀ y ∈ Y, r x y → r (g x) (g y))
    (hg : ∀ x ∈ Y, g x ∈ Y) (l : List V) : (∀ x ∈ l, x ∈ Y) → l.Pairwise r →
      coprism k g l ∈ supported k k {m | m ∈ simplices r Y (l.length + 1) ∧
        ∀ x ∈ m, ∃ y ∈ l, x = y ∨ x = g y} := by
  induction l with
  | nil => exact fun _ _ => zero_mem _
  | cons v l ih =>
    intro hY hp
    rw [List.pairwise_cons] at hp
    have hv := hY v (by simp)
    have hl : ∀ x ∈ l, x ∈ Y := fun x hx => hY x (by simp [hx])
    refine sub_mem (single_mem_supported k _ (Set.mem_setOf.2 ⟨⟨fun x hx => ?_, ?_, by simp⟩,
      fun x hx => ?_⟩)) (app_mem (fun m hm => Set.mem_setOf.2 ⟨⟨fun x hx => ?_, ?_,
        by simp [hm.1.2.2]⟩, fun x hx => ?_⟩) (ih hl hp.2))
    · simp only [List.mem_cons] at hx
      rcases hx with rfl | rfl | hx
      exacts [hg _ hv, hv, hl x hx]
    · simp only [List.pairwise_cons, List.mem_cons]
      refine ⟨?_, hp.1, hp.2⟩
      rintro x (rfl | hx)
      exacts [h1 _ hv, h2 _ hv _ (hl x hx) (hp.1 x hx)]
    · simp only [List.mem_cons] at hx
      rcases hx with rfl | rfl | hx
      · exact ⟨_, List.mem_cons_self, Or.inr rfl⟩
      · exact ⟨_, List.mem_cons_self, Or.inl rfl⟩
      · exact ⟨x, by simp [hx], Or.inl rfl⟩
    · rcases List.mem_cons.1 (by simpa using hx) with rfl | hx
      · exact hg _ hv
      · exact hm.1.1 x hx
    · refine List.pairwise_cons.2 ⟨fun x hx => ?_, hm.1.2.1⟩
      obtain ⟨y, hy, h | h⟩ := hm.2 x hx
      · rw [h]; exact h2 _ hv _ (hl y hy) (hp.1 y hy)
      · rw [h]; exact h3 _ hv _ (hl y hy) (hp.1 y hy)
    · rcases List.mem_cons.1 (by simpa using hx) with rfl | hx
      · exact ⟨_, List.mem_cons_self, Or.inr rfl⟩
      · obtain ⟨y, hy, h⟩ := hm.2 x hx
        exact ⟨y, by simp [hy], h⟩

theorem mapDomain_mem_simplices {f : V → V} (h3 : ∀ x ∈ Y, ∀ y ∈ Y, r x y → r (f x) (f y))
    {Z : Set V} (hf : ∀ x ∈ Y, f x ∈ Z) {n : ℕ} {z : List V →₀ k}
    (hz : z ∈ supported k k (simplices r Y n)) :
    mapDomain (List.map f) z ∈ supported k k (simplices r Z n) :=
  mapDomain_mem (B := simplices r Z n) (fun l hl => ⟨fun x hx => by
    obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
    exact hf y (hl.1 y hy), List.pairwise_map.2 (hl.2.1.imp_of_mem fun ha hb h =>
      h3 _ (hl.1 _ ha) _ (hl.1 _ hb) h), by simp [hl.2.2]⟩) hz

/-- A cycle is homologous to its image under a map above the identity. -/
theorem exists_bdry_eq_map_sub {f : V → V} (h1 : ∀ x ∈ Y, r x (f x))
    (h2 : ∀ x ∈ Y, ∀ y ∈ Y, r x y → r x (f y)) (h3 : ∀ x ∈ Y, ∀ y ∈ Y, r x y → r (f x) (f y))
    (hf : ∀ x ∈ Y, f x ∈ Y) {n : ℕ} {z : List V →₀ k}
    (hz : z ∈ supported k k (simplices r Y n)) (h0 : bdry k V z = 0) :
    ∃ w ∈ supported k k (simplices r Y (n + 1)), bdry k V w = mapDomain (List.map f) z - z := by
  refine ⟨prismMap k f z, map_mem_of_single _ (fun l hl => ?_) hz, ?_⟩
  · rw [prismMap_single, one_smul]
    have := prism_mem (k := k) h1 h2 h3 hf l hl.1 hl.2.1
    rw [hl.2.2] at this
    exact supported_mono (fun m hm => hm.1) this
  · have key : ∀ z : List V →₀ k, bdry k V (prismMap k f z) + prismMap k f (bdry k V z) =
        mapDomain (List.map f) z - z := by
      intro z
      induction z using Finsupp.induction_linear with
      | zero => simp
      | add a b ha hb =>
        simp only [map_add, mapDomain_add]
        rw [add_sub_add_comm, ← ha, ← hb]; abel
      | single l c =>
        rw [prismMap_single, bdry_single, map_smul, map_smul, ← smul_add, bdry_prism,
          mapDomain_single]
        simp [smul_sub, smul_single]
    have := key z
    rwa [h0, map_zero, add_zero] at this

/-- A cycle is homologous to its image under a map below the identity. -/
theorem exists_bdry_eq_sub_map {g : V → V} (h1 : ∀ x ∈ Y, r (g x) x)
    (h2 : ∀ x ∈ Y, ∀ y ∈ Y, r x y → r (g x) y) (h3 : ∀ x ∈ Y, ∀ y ∈ Y, r x y → r (g x) (g y))
    (hg : ∀ x ∈ Y, g x ∈ Y) {n : ℕ} {z : List V →₀ k}
    (hz : z ∈ supported k k (simplices r Y n)) (h0 : bdry k V z = 0) :
    ∃ w ∈ supported k k (simplices r Y (n + 1)), bdry k V w = z - mapDomain (List.map g) z := by
  refine ⟨coprismMap k g z, map_mem_of_single _ (fun l hl => ?_) hz, ?_⟩
  · rw [coprismMap_single, one_smul]
    have := coprism_mem (k := k) h1 h2 h3 hg l hl.1 hl.2.1
    rw [hl.2.2] at this
    exact supported_mono (fun m hm => hm.1) this
  · have key : ∀ z : List V →₀ k, bdry k V (coprismMap k g z) + coprismMap k g (bdry k V z) =
        z - mapDomain (List.map g) z := by
      intro z
      induction z using Finsupp.induction_linear with
      | zero => simp
      | add a b ha hb =>
        simp only [map_add, mapDomain_add]
        rw [add_sub_add_comm, ← ha, ← hb]; abel
      | single l c =>
        rw [coprismMap_single, bdry_single, map_smul, map_smul, ← smul_add, bdry_coprism,
          mapDomain_single]
        simp [smul_sub, smul_single]
    have := key z
    rwa [h0, map_zero, add_zero] at this

end

end OrderedClique
