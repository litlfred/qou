import MathlibExt.GroupHomologyDirectedUnion
import MathlibExt.RationalKGroup

/-!
# Primitive homology classes of a directed union, and of `GL(R)`

If `G` is the union of a directed family of subgroups `S i`, then the primitive part of
`H_n(G; k)` is the colimit of the primitive parts of the `H_n(S i; k)`: a class that becomes
primitive in `G` is already primitive at some finite stage.  The coefficient ring `k` is any
commutative ring.

Applied to `GL(R) = ⋃ GL_N(R)`, this says that the K-groups defined in
`MathlibExt.RationalKGroup` are determined by the groups `GL_N(R)` at finite level.  It holds for
every commutative ring `R`, with no homological stability assumption.

* `KTheory.exists_primitive_homologyMap_eq`: primitive classes of `G` come from primitive classes
  of some `S j`.
* `KTheory.exists_homologyMap_inclusion_eq_zero`: a class of `S i` that dies in `G` dies in some
  `S j`.
* `KTheory.exists_primitive_levelGL`, `KTheory.exists_levelGL_eq_zero`: the case of `GL(R)`.
-/

open CategoryTheory groupHomology

namespace KTheory

universe u

variable (k : Type u) [CommRing k]

section Union

variable {G : Type u} [Group G] {ι : Type*} {S : ι → Subgroup G}

theorem exists_homologyMap_subtype_eq [Nonempty ι] (hS : Directed (· ≤ ·) S)
    (hG : ⨆ i, S i = ⊤) (n : ℕ) (x : groupHomology (Rep.trivial k G k) n) :
    ∃ i, ∃ y, homologyMap k (S i).subtype n y = x :=
  exists_corestrict_eq hS hG (Rep.trivial k G k) n x

theorem exists_homologyMap_inclusion_eq_zero (hS : Directed (· ≤ ·) S) (hG : ⨆ i, S i = ⊤)
    (n : ℕ) {i : ι} (x : groupHomology (Rep.trivial k (S i) k) n)
    (hx : homologyMap k (S i).subtype n x = 0) :
    ∃ j, ∃ h : S i ≤ S j, homologyMap k (Subgroup.inclusion h) n x = 0 :=
  exists_corestrict_eq_zero hS hG (Rep.trivial k G k) n x hx

/-- The squares `S i × S i` exhaust `G × G`. -/
theorem iSup_prod_self [Nonempty ι] (hS : Directed (· ≤ ·) S) (hG : ⨆ i, S i = ⊤) :
    ⨆ i, (S i).prod (S i) = ⊤ := by
  have hd : Directed (· ≤ ·) fun i => (S i).prod (S i) := fun i j =>
    let ⟨l, hi, hj⟩ := hS i j
    ⟨l, Subgroup.prod_mono hi hi, Subgroup.prod_mono hj hj⟩
  refine eq_top_iff.2 fun p _ => ?_
  have h (g : G) : ∃ i, g ∈ S i := by
    rw [← Subgroup.mem_iSup_of_directed hS, hG]; trivial
  obtain ⟨i, hi⟩ := h p.1
  obtain ⟨j, hj⟩ := h p.2
  obtain ⟨l, hil, hjl⟩ := hS i j
  exact (Subgroup.mem_iSup_of_directed hd).2 ⟨l, Subgroup.mem_prod.2 ⟨hil hi, hjl hj⟩⟩

/-- A class of `S i × S i` that dies in `G × G` dies in some `S j × S j`. -/
theorem exists_homologyMap_prodMap_eq_zero (hS : Directed (· ≤ ·) S) (hG : ⨆ i, S i = ⊤)
    (n : ℕ) {i : ι} (x : groupHomology (Rep.trivial k (S i × S i) k) n)
    (hx : homologyMap k ((S i).subtype.prodMap (S i).subtype) n x = 0) :
    ∃ j, ∃ h : S i ≤ S j,
      homologyMap k ((Subgroup.inclusion h).prodMap (Subgroup.inclusion h)) n x = 0 := by
  have : Nonempty ι := ⟨i⟩
  have hd : Directed (· ≤ ·) fun i => (S i).prod (S i) := fun i j =>
    let ⟨l, hi, hj⟩ := hS i j
    ⟨l, Subgroup.prod_mono hi hi, Subgroup.prod_mono hj hj⟩
  obtain ⟨j, h, e⟩ := exists_homologyMap_inclusion_eq_zero k hd (iSup_prod_self hS hG) n
    (homologyMap k ((S i).prodEquiv (S i)).symm.toMonoidHom n x)
    (by rw [← homologyMap_comp]; exact hx)
  have hij : S i ≤ S j := fun g hg => (h (Subgroup.mem_prod.2 ⟨hg, hg⟩ : (g, g) ∈ _)).1
  refine ⟨j, hij, ?_⟩
  have := congrArg (homologyMap k ((S j).prodEquiv (S j)).toMonoidHom n) e
  rw [← homologyMap_comp, ← homologyMap_comp, map_zero] at this
  exact this

/-- **Primitive classes are detected at a finite stage.**  Every primitive class of a directed
union `G` of subgroups is the image of a primitive class of one of them. -/
theorem exists_primitive_homologyMap_eq [Nonempty ι] (hS : Directed (· ≤ ·) S)
    (hG : ⨆ i, S i = ⊤) {n : ℕ} {x : groupHomology (Rep.trivial k G k) n}
    (hx : x ∈ primitiveHomology k G n) :
    ∃ j, ∃ y ∈ primitiveHomology k (S j) n, homologyMap k (S j).subtype n y = x := by
  obtain ⟨i, y, rfl⟩ := exists_homologyMap_subtype_eq k hS hG n x
  have hx' := (mem_primitiveHomology k).1 hx
  obtain ⟨j, h, e⟩ := exists_homologyMap_prodMap_eq_zero k hS hG n
    (homologyMap k ((MonoidHom.id (S i)).prod (MonoidHom.id (S i))) n y -
      (homologyMap k (MonoidHom.inl (S i) (S i)) n y +
        homologyMap k (MonoidHom.inr (S i) (S i)) n y)) (by
      rw [map_sub, map_add, sub_eq_zero, homologyMap_prodMap_diag, homologyMap_prodMap_inl,
        homologyMap_prodMap_inr, hx'])
  refine ⟨j, homologyMap k (Subgroup.inclusion h) n y, ?_, ?_⟩
  · rwa [map_sub, map_add, sub_eq_zero, homologyMap_prodMap_diag, homologyMap_prodMap_inl,
      homologyMap_prodMap_inr] at e
  · rw [← homologyMap_comp]; rfl

end Union

section StableGL

variable (R : Type u) [CommRing R]

/-- `GL_N(R)` as a subgroup of `GL(R)`. -/
noncomputable abbrev levelInStable (N : ℕ) : Subgroup (stableGL R) :=
  (levelGL R N).subgroupOf (stableGL R)

theorem levelInStable_directed : Directed (· ≤ ·) (levelInStable R) :=
  Monotone.directed_le fun _ _ h _ hg => levelGL_mono R h hg

theorem iSup_levelInStable : ⨆ N, levelInStable R N = ⊤ :=
  eq_top_iff.2 fun g _ => (Subgroup.mem_iSup_of_directed (levelInStable_directed R)).2
    (mem_stableGL.1 g.2)

variable {R}

/-- Every primitive class of `GL(R)` is the image of a primitive class of some `GL_N(R)`. -/
theorem exists_primitive_levelGL {n : ℕ} {x : groupHomology (Rep.trivial k (stableGL R) k) n}
    (hx : x ∈ primitiveHomology k (stableGL R) n) :
    ∃ N, ∃ y ∈ primitiveHomology k (levelInStable R N) n,
      homologyMap k (levelInStable R N).subtype n y = x :=
  exists_primitive_homologyMap_eq k (levelInStable_directed R) (iSup_levelInStable R) hx

/-- A class of `GL_M(R)` that dies in `GL(R)` dies in some `GL_N(R)`. -/
theorem exists_levelGL_eq_zero {n M : ℕ}
    (x : groupHomology (Rep.trivial k (levelInStable R M) k) n)
    (hx : homologyMap k (levelInStable R M).subtype n x = 0) :
    ∃ N, ∃ h : levelInStable R M ≤ levelInStable R N,
      homologyMap k (Subgroup.inclusion h) n x = 0 :=
  exists_homologyMap_inclusion_eq_zero k (levelInStable_directed R) (iSup_levelInStable R) n x hx

end StableGL

end KTheory
