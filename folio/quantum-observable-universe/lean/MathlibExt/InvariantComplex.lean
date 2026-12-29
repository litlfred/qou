import MathlibExt.HomologicalStability

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The complex of simplices of a `G`-invariant clique complex, as representations

Let `G` act on `V`, preserving a relation `r` and a set `Y`.  The simplices of length `l` (pairwise
related lists of `l` elements of `Y`, `OrderedClique.simplices`) form a `G`-set, and their
permutation representations `C l` form a complex of representations
`⋯ → C 2 → C 1 → C 0 = k`, which is exact where the complex of simplices is acyclic.

This is the general form of the complex used in `MathlibExt.HomologicalStability`, for any group
acting on any invariant clique complex.

* `OrderedClique.bd`, `OrderedClique.bd_exact`: the boundary of chains on simplices, for any
  clique complex, and its exactness where the complex is acyclic.
* `InvariantComplex.d`, `InvariantComplex.d_comp_d`, `InvariantComplex.d_exact`,
  `InvariantComplex.d_zero_surjective`.
-/

open CategoryTheory OrderedClique

universe u

namespace OrderedClique

variable {V : Type u} (r : V → V → Prop) (Y : Set V)

/-- The simplices of length `l`, as a type. -/
abbrev Simp (l : ℕ) : Type u := simplices r Y l

variable (k : Type u) [CommRing k]

noncomputable section

/-- Chains on simplices as chains on lists. -/
def toLists (l : ℕ) : (Simp r Y l →₀ k) →ₗ[k] (List V →₀ k) :=
  Finsupp.lmapDomain k k Subtype.val

variable {r Y k}

@[simp] theorem toLists_single {l : ℕ} (σ : Simp r Y l) (c : k) :
    toLists r Y k l (Finsupp.single σ c) = Finsupp.single (σ : List V) c := by simp [toLists]

theorem toLists_injective (l : ℕ) : Function.Injective (toLists r Y k l) :=
  Finsupp.mapDomain_injective Subtype.val_injective

theorem mem_range_toLists {l : ℕ} {z : List V →₀ k} :
    z ∈ Finsupp.supported k k (simplices r Y l) ↔ ∃ y, toLists r Y k l y = z := by
  constructor
  · intro hz
    have : Finsupp.supported k k (simplices r Y l) ≤ LinearMap.range (toLists r Y k l) := by
      rw [Finsupp.supported_eq_span_single, Submodule.span_le]
      rintro _ ⟨σ, hσ, rfl⟩
      exact ⟨Finsupp.single ⟨σ, hσ⟩ 1, by simp⟩
    exact this hz
  · rintro ⟨y, rfl⟩
    induction y using Finsupp.induction_linear with
    | zero => rw [map_zero]; exact zero_mem _
    | add a b ha hb => rw [map_add]; exact add_mem ha hb
    | single σ c => rw [toLists_single]; exact Finsupp.single_mem_supported k _ σ.2

theorem bdry_toLists (l : ℕ) (y : Simp r Y (l + 1) →₀ k) :
    ∃ w, toLists r Y k l w = bdry k V (toLists r Y k (l + 1) y) :=
  mem_range_toLists.1 (bdry_mem (fun _ hl _ h1 h2 => simplices_sublist hl h1 h2)
    (mem_range_toLists.2 ⟨y, rfl⟩))

variable (r Y k) in
/-- The boundary map on simplices. -/
def bd (l : ℕ) : (Simp r Y (l + 1) →₀ k) →ₗ[k] (Simp r Y l →₀ k) where
  toFun y := (bdry_toLists l y).choose
  map_add' x y := toLists_injective l (by
    rw [(bdry_toLists l _).choose_spec, map_add, map_add, map_add,
      (bdry_toLists l x).choose_spec, (bdry_toLists l y).choose_spec])
  map_smul' c x := toLists_injective l (by
    rw [(bdry_toLists l _).choose_spec, map_smul, map_smul, map_smul,
      (bdry_toLists l x).choose_spec]; rfl)

theorem toLists_bd (l : ℕ) (y : Simp r Y (l + 1) →₀ k) :
    toLists r Y k l (bd r Y k l y) = bdry k V (toLists r Y k (l + 1) y) :=
  (bdry_toLists l y).choose_spec

theorem bd_bd (l : ℕ) (y : Simp r Y (l + 2) →₀ k) : bd r Y k l (bd r Y k (l + 1) y) = 0 :=
  toLists_injective l (by rw [toLists_bd, toLists_bd, bdry_bdry, map_zero])

theorem exists_bd_eq {l : ℕ} (h : Acyclic k r Y l) (y : Simp r Y l →₀ k)
    (hy : bdry k V (toLists r Y k l y) = 0) : ∃ w, bd r Y k l w = y := by
  obtain ⟨w, hw, hwy⟩ := h _ (mem_range_toLists.2 ⟨y, rfl⟩) hy
  obtain ⟨w, rfl⟩ := mem_range_toLists.1 hw
  exact ⟨w, toLists_injective l (by rw [toLists_bd, hwy])⟩

theorem bd_exact {l : ℕ} (h : Acyclic k r Y (l + 1)) :
    Function.Exact (bd r Y k (l + 1)) (bd r Y k l) := by
  intro y
  constructor
  · intro hy
    refine exists_bd_eq h y ?_
    rw [← toLists_bd, hy, map_zero]
  · rintro ⟨w, rfl⟩
    exact bd_bd l w

theorem bd_zero_surjective (h : Acyclic k r Y 0) : Function.Surjective (bd r Y k 0) := by
  intro y
  refine exists_bd_eq h y ?_
  have : bdry k V (toLists r Y k 0 y) ∈ Finsupp.supported k k (∅ : Set (List V)) :=
    bdry_mem (fun l hl l' _ hn => by have := hl.2.2; omega) (mem_range_toLists.2 ⟨y, rfl⟩)
  rwa [Finsupp.supported_empty, Submodule.mem_bot] at this

end

end OrderedClique

/-- A relation and a set, both invariant under `G`. -/
structure InvariantComplex (G V : Type u) [Group G] [MulAction G V] where
  /-- the relation -/
  r : V → V → Prop
  /-- the vertices -/
  Y : Set V
  r_smul : ∀ (g : G) {a b : V}, r a b → r (g • a) (g • b)
  smul_mem : ∀ (g : G) {y : V}, y ∈ Y → g • y ∈ Y

namespace InvariantComplex

variable {G V : Type u} [Group G] [MulAction G V] (F : InvariantComplex G V)

instance (l : ℕ) : MulAction G (Simp F.r F.Y l) where
  smul g σ := ⟨σ.1.map (g • ·), by
    refine ⟨fun x hx => ?_, σ.2.2.1.map _ fun _ _ => F.r_smul g, by simpa using σ.2.2.2⟩
    obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
    exact F.smul_mem g (σ.2.1 y hy)⟩
  one_smul σ := Subtype.ext (by
    change σ.1.map ((1 : G) • ·) = σ.1
    simp)
  mul_smul g h σ := Subtype.ext (by
    change σ.1.map ((g * h) • ·) = (σ.1.map (h • ·)).map (g • ·)
    simp [mul_smul])

theorem coe_smul {l : ℕ} (g : G) (σ : Simp F.r F.Y l) :
    ((g • σ : Simp F.r F.Y l) : List V) = (σ : List V).map (g • ·) := rfl

variable (k : Type u) [CommRing k]

noncomputable section

/-- The permutation representation on simplices of length `l`. -/
abbrev C (l : ℕ) : Rep k G := Rep.ofMulActionFinsupp k G (Simp F.r F.Y l)

theorem toLists_ρ {l : ℕ} (g : G) (y : Simp F.r F.Y l →₀ k) :
    toLists F.r F.Y k l (Representation.ofMulActionFinsupp k G (Simp F.r F.Y l) g y) =
      (toLists F.r F.Y k l y).mapDomain (List.map (g • ·)) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb, Finsupp.mapDomain_add]
  | single σ c =>
    rw [Representation.ofMulActionFinsupp_single, toLists_single, toLists_single,
      Finsupp.mapDomain_single, coe_smul]

/-- The boundary map as a map of representations. -/
def d (l : ℕ) : F.C k (l + 1) ⟶ F.C k l :=
  Rep.ofHom ⟨(bd F.r F.Y k l), fun g => LinearMap.ext fun y => by
    refine toLists_injective l ?_
    change toLists F.r F.Y k l (bd F.r F.Y k l (Representation.ofMulActionFinsupp k _ _ g y)) =
      toLists F.r F.Y k l (Representation.ofMulActionFinsupp k _ _ g (bd F.r F.Y k l y))
    rw [toLists_bd, toLists_ρ, toLists_ρ, toLists_bd, bdry_mapDomain]⟩

theorem d_apply (l : ℕ) (y : Simp F.r F.Y (l + 1) →₀ k) :
    (F.d k l).hom y = bd F.r F.Y k l y := rfl

theorem d_comp_d (l : ℕ) : F.d k (l + 1) ≫ F.d k l = 0 := by
  exact Rep.hom_ext <| Representation.IntertwiningMap.ext <| LinearMap.ext fun y => bd_bd l y

theorem d_zero_surjective (h : Acyclic k F.r F.Y 0) : Function.Surjective (F.d k 0).hom :=
  bd_zero_surjective h

theorem d_exact {l : ℕ} (h : Acyclic k F.r F.Y (l + 1)) :
    Function.Exact (F.d k (l + 1)).hom (F.d k l).hom :=
  bd_exact h

end

end InvariantComplex
