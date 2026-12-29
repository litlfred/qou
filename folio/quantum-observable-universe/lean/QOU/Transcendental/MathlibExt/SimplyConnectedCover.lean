import QOU.Transcendental.MathlibExt.PathGeneration.PathClosedAll

/-!
# A space with a good open cover is simply connected

Let a space `X` have an open cover by simply connected sets that all contain a point `o`, and let
the intersection of each two of them be path connected. Then `X` is simply connected
(`simplyConnectedSpace_of_cover`). This is the part of van Kampen's theorem without groups.

The proof takes for each point `x` of a member of the cover a path from `o` to `x` in this member.
Up to homotopy the path does not depend on the member, because `x` and `o` are joined in the
intersection of two members. So the paths `γ` from `x` to `y` for which the path to `x`, followed by
`γ`, is homotopic to the path to `y` have a property that `PathClosed.all` extends from the members
of the cover to `X`.

Archimedean step: T3 `simplyConnectedSpace_of_cover`
-/

open Topology

variable {X : Type*} [TopologicalSpace X]

/-- **A space is simply connected if it has an open cover by simply connected sets** that have a
common point and path connected intersections. -/
theorem simplyConnectedSpace_of_cover {ι : Type*} [Nonempty ι] (c : ι → Set X)
    (hc : ∀ i, IsOpen (c i)) (cover : ⋃ i, c i = Set.univ) {o : X} (ho : ∀ i, o ∈ c i)
    (hs : ∀ i, SimplyConnectedSpace (c i)) (hi : ∀ i j, IsPathConnected (c i ∩ c j)) :
    SimplyConnectedSpace X := by
  have mem (x : X) : ∃ i, x ∈ c i := Set.mem_iUnion.mp (cover ▸ Set.mem_univ x)
  have inner (i : ι) {x y : X} (γ γ' : Path x y) (h : Set.range γ ⊆ c i)
      (h' : Set.range γ' ⊆ c i) : γ.Homotopic γ' := by
    have hx : x ∈ c i := h ⟨0, γ.source⟩
    have hy : y ∈ c i := h ⟨1, γ.target⟩
    let δ : Path (⟨x, hx⟩ : c i) ⟨y, hy⟩ :=
      { toFun := fun t => ⟨γ t, h ⟨t, rfl⟩⟩
        continuous_toFun := γ.continuous.subtype_mk _
        source' := Subtype.ext γ.source
        target' := Subtype.ext γ.target }
    let δ' : Path (⟨x, hx⟩ : c i) ⟨y, hy⟩ :=
      { toFun := fun t => ⟨γ' t, h' ⟨t, rfl⟩⟩
        continuous_toFun := γ'.continuous.subtype_mk _
        source' := Subtype.ext γ'.source
        target' := Subtype.ext γ'.target }
    exact ((hs i).paths_homotopic δ δ').map ⟨Subtype.val, continuous_subtype_val⟩
  have pick (i : ι) (x : X) (hx : x ∈ c i) : ∃ γ : Path o x, Set.range γ ⊆ c i := by
    obtain ⟨γ, hγ⟩ := (Set.inter_self (c i) ▸ hi i i).joinedIn o (ho i) x hx
    exact ⟨γ, Set.range_subset_iff.mpr hγ⟩
  choose τ hτ using pick
  have same (i j : ι) (x : X) (h1 : x ∈ c i) (h2 : x ∈ c j) :
      (τ i x h1).Homotopic (τ j x h2) := by
    obtain ⟨γ, hγ⟩ := (hi i j).joinedIn o ⟨ho i, ho j⟩ x ⟨h1, h2⟩
    exact (inner i _ γ (hτ i x h1) (Set.range_subset_iff.mpr fun t => (hγ t).1)).trans
      (inner j γ _ (Set.range_subset_iff.mpr fun t => (hγ t).2) (hτ j x h2))
  have hP : PathClosed fun x y (γ : Path x y) => ∀ i j (h1 : x ∈ c i) (h2 : y ∈ c j),
      ((τ i x h1).trans γ).Homotopic (τ j y h2) :=
    { homotopic := fun h k i j h1 h2 =>
        ((Path.Homotopic.refl _).hcomp h.symm).trans (k i j h1 h2)
      trans := fun {x y z γ γ'} k k' i j h1 h2 => by
        obtain ⟨l, hl⟩ := mem y
        have a : (((τ i x h1).trans γ).trans γ').Homotopic ((τ i x h1).trans (γ.trans γ')) :=
          ⟨Path.Homotopy.transAssoc _ _ _⟩
        exact (a.symm.trans ((k i l h1 hl).hcomp (Path.Homotopic.refl γ'))).trans
          (k' l j hl h2) }
  have all := hP.all c hc cover fun k x y γ hγ i j h1 h2 => by
    have hx : x ∈ c k := hγ ⟨0, γ.source⟩
    have hy : y ∈ c k := hγ ⟨1, γ.target⟩
    refine (((same i k x h1 hx).hcomp (Path.Homotopic.refl γ)).trans
      (inner k _ _ ?_ (hτ k y hy))).trans (same k j y hy h2)
    rw [Path.trans_range]
    exact Set.union_subset (hτ k x hx) hγ
  refine simply_connected_iff_paths_homotopic'.mpr ⟨⟨⟨o⟩, fun x y => ?_⟩, fun {x y} γ γ' => ?_⟩
  · obtain ⟨i, h1⟩ := mem x
    obtain ⟨j, h2⟩ := mem y
    exact ⟨(τ i x h1).symm.trans (τ j y h2)⟩
  · obtain ⟨i, h1⟩ := mem x
    obtain ⟨j, h2⟩ := mem y
    have cancel (δ : Path x y) : ((τ i x h1).symm.trans ((τ i x h1).trans δ)).Homotopic δ :=
      (Path.Homotopic.symm ⟨Path.Homotopy.transAssoc _ _ _⟩).trans
        ((Path.Homotopic.hcomp (Path.Homotopic.symm ⟨Path.Homotopy.reflSymmTrans _⟩)
          (Path.Homotopic.refl δ)).trans ⟨Path.Homotopy.reflTrans δ⟩)
    exact (cancel γ).symm.trans (((Path.Homotopic.refl _).hcomp
      ((all x y γ i j h1 h2).trans (all x y γ' i j h1 h2).symm)).trans (cancel γ'))
