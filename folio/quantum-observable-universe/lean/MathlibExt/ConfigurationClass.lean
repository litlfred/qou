import MathlibExt.GroupCohomologyResolution
import MathlibExt.HomologicalStability
import MathlibExt.ListComplex

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Maps out of group homology given by configurations

Let a group `G` act on a set `V`, and let `T` be a set of lists of elements of `V` that is closed under
sublists and stable under `G`. Suppose that the complex of these lists is acyclic up to length `n + 1`. A
function `ψ` on the lists of length `n + 1` with values in a `k`-module `M` that is invariant under `G` and
zero on boundaries then gives a linear map `H_n(G; k) → M`.

* `OrderedClique.classMap`: this map. It is the composite of `n` connecting homomorphisms, for the cycles
  of the complex, with the map on coinvariants given by `ψ`.
* `OrderedClique.map_classMap`: if `δ ∘ ψ` is the coboundary of an invariant function on lists of length
  `n`, for a linear map `δ : M → N`, then `δ` is zero on the image.
-/

open CategoryTheory groupHomology

universe u

namespace OrderedClique

open Finsupp

variable (k : Type u) [CommRing k] {G V : Type u} [Group G] [MulAction G V]

noncomputable section

/-- The action of `G` on chains of lists. -/
def listRep (G V : Type u) [Group G] [MulAction G V] : Representation k G (List V →₀ k) where
  toFun g := lmapDomain k k (List.map (g • ·))
  map_one' := by
    refine lhom_ext fun l c => ?_
    simp
  map_mul' g h := by
    refine lhom_ext fun l c => ?_
    simp [mapDomain_single, mul_smul, Function.comp_def]

theorem listRep_apply (g : G) (z : List V →₀ k) :
    listRep k G V g z = z.mapDomain (List.map (g • ·)) := rfl

theorem listRep_single (g : G) (l : List V) (c : k) :
    listRep k G V g (single l c) = single (l.map (g • ·)) c := mapDomain_single

variable {k} in
/-- A submodule of chains that is stable under `G`, as a representation. -/
abbrev subRep (W : Submodule k (List V →₀ k)) (h : ∀ g : G, ∀ z ∈ W, listRep k G V g z ∈ W) :
    Rep k G :=
  Rep.of (X := W)
    { toFun g := (listRep k G V g).restrict (h g)
      map_one' := LinearMap.ext fun z => Subtype.ext (by
        rw [LinearMap.restrict_coe_apply, map_one]; rfl)
      map_mul' g g' := LinearMap.ext fun z => Subtype.ext (by
        rw [LinearMap.restrict_coe_apply, map_mul]; rfl) }

variable {T : Set (List V)}

theorem listRep_mem (hG : ∀ g : G, ∀ l ∈ T, l.map (g • ·) ∈ T) (n : ℕ) (g : G) :
    ∀ z ∈ supported k k (lev T n), listRep k G V g z ∈ supported k k (lev T n) := fun _ =>
  map_mem_of_single _ fun l hl => by
    rw [listRep_single]
    exact single_mem_supported k _ ⟨hG g l hl.1, by rw [List.length_map]; exact hl.2⟩

variable (T) in
/-- The cycles of length `n`. -/
def cyc (n : ℕ) : Submodule k (List V →₀ k) := supported k k (lev T n) ⊓ LinearMap.ker (bdry k V)

theorem listRep_mem_cyc (hG : ∀ g : G, ∀ l ∈ T, l.map (g • ·) ∈ T) (n : ℕ) (g : G) :
    ∀ z ∈ cyc k T n, listRep k G V g z ∈ cyc k T n := fun z hz =>
  ⟨listRep_mem k hG n g z hz.1, by
    change bdry k V _ = 0
    rw [listRep_apply, bdry_mapDomain, LinearMap.mem_ker.1 hz.2, mapDomain_zero]⟩

variable (hT : SublistClosed T) (hG : ∀ g : G, ∀ l ∈ T, l.map (g • ·) ∈ T)

/-- The representation on the chains of length `n`. -/
abbrev chainRep (n : ℕ) : Rep k G := subRep _ (listRep_mem k hG n)

/-- The representation on the cycles of length `n`. -/
abbrev cycRep (n : ℕ) : Rep k G := subRep _ (listRep_mem_cyc k hG n)

/-- The inclusion of the cycles. -/
def cycIncl (n : ℕ) : cycRep k hG n ⟶ chainRep k hG n :=
  Rep.ofHom ⟨(Submodule.inclusion inf_le_left), fun _ => rfl⟩

include hT in
theorem bdry_mem_cyc {n : ℕ} {z : List V →₀ k} (hz : z ∈ supported k k (lev T (n + 1))) :
    bdry k V z ∈ cyc k T n :=
  ⟨bdry_mem (fun _ hl _ => lev_sublist hT hl) hz, bdry_bdry z⟩

/-- The boundary map to the cycles. -/
def toCyc (n : ℕ) : chainRep k hG (n + 1) ⟶ cycRep k hG n :=
  Rep.ofHom ⟨(bdry k V).restrict fun _ => bdry_mem_cyc k hT,
    fun g => (LinearMap.ext fun z => Subtype.ext
    (bdry_mapDomain (k := k) g z.1))⟩

/-- `0 → Z_{n+1} → C_{n+1} → Z_n → 0`. -/
abbrev cycSequence (n : ℕ) : ShortComplex (Rep k G) :=
  ShortComplex.mk (cycIncl k hG (n + 1)) (toCyc k hT hG n)
    (Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun z => Subtype.ext z.2.2)))

theorem cycSequence_shortExact {n : ℕ} (h : Acyc k T n) : (cycSequence k hT hG n).ShortExact where
  exact := (Rep.exact_iff _).2 fun x hx => ⟨⟨x.1, x.2, congrArg Subtype.val hx⟩, rfl⟩
  mono_f := (Rep.mono_iff_injective _).2 fun x y hxy =>
    Subtype.ext (congrArg (fun z : chainRep k hG (n + 1) => z.1) hxy)
  epi_g := (Rep.epi_iff_surjective _).2 fun x => by
    obtain ⟨w, hw, h⟩ := h x.1 x.2.1 x.2.2
    exact ⟨⟨w, hw⟩, Subtype.ext h⟩

/-- The iterated connecting map `H_{m+n}(G; Z_0) → H_m(G; Z_n)`. -/
def iterCon : ∀ (n : ℕ) (_ : ∀ i < n, Acyc k T i) (m p : ℕ) (_ : p = m + n),
    groupHomology (cycRep k hG 0) p ⟶ groupHomology (cycRep k hG n) m
  | 0, _, m, _, hp => eqToHom (by rw [hp, Nat.add_zero])
  | n + 1, h, m, p, hp => iterCon n (fun i hi => h i (by omega)) (m + 1) p (by omega) ≫
        δ (cycSequence_shortExact k hT hG (h n (by omega))) (m + 1) m rfl

theorem iterCon_incl {n : ℕ} (h : ∀ i < n + 1, Acyc k T i) (m p : ℕ) (hp : p = m + (n + 1)) :
    iterCon k hT hG (n + 1) h m p hp ≫ (functor k G m).map (cycIncl k hG (n + 1)) = 0 := by
  rw [iterCon, Category.assoc]
  have := (mapShortComplex₁ (cycSequence_shortExact k hT hG (h n (by omega))) (rfl : m + 1 = m + 1)).zero
  exact (congrArg (_ ≫ ·) this).trans Limits.comp_zero

/-- `k → Z_0`, the empty list. -/
def nilHom (h : [] ∈ T) : Rep.trivial k G k ⟶ cycRep k hG 0 :=
  Rep.ofHom ⟨((lsingle []).codRestrict (cyc k T 0) fun c =>
    ⟨single_mem_supported k c ⟨h, rfl⟩, bdry_single_nil c⟩), fun g => (LinearMap.ext fun c => Subtype.ext (listRep_single k g [] c).symm)⟩

section Value

variable {M : Type u} [AddCommGroup M] [Module k M]

/-- The linear map on chains given by a function on lists. -/
abbrev value (ψ : List V → M) : (List V →₀ k) →ₗ[k] M := linearCombination k ψ

/-- The linear form on `H_0(G; A)` given by an invariant linear map `A → M`. -/
def coinv (A : Rep k G) (φ : A ⟶ Rep.trivial k G M) : groupHomology A 0 →ₗ[k] M :=
  ((functor k G 0).map φ ≫ (H0IsoOfIsTrivial (Rep.trivial k G M)).hom).hom

theorem coinv_π (A : Rep k G) (φ : A ⟶ Rep.trivial k G M) (a : A) :
    coinv k A φ ((H0π A).hom a) = φ.hom a := by
  let B : Rep k G := Rep.trivial k G M
  have h₁ : H0π A ≫ (functor k G 0).map φ = Rep.Hom.toModuleCatHom φ ≫ H0π B :=
    H0π_comp_map (A := A) (B := B) (MonoidHom.id G) φ
  have h₂ : H0π B ≫ (H0IsoOfIsTrivial B).hom = 𝟙 _ := (H0IsoOfIsTrivial B).inv_hom_id
  have h₃ := congrArg (fun F => F.hom a) h₁
  exact (congrArg (H0IsoOfIsTrivial B).hom.hom h₃).trans
    (congrArg (fun F => F.hom (φ.hom a)) h₂)

theorem coinv_comp {A B : Rep k G} (i : A ⟶ B) (φ : B ⟶ Rep.trivial k G M) (x) :
    coinv k A (i ≫ φ) x = coinv k B φ (((functor k G 0).map i).hom x) := by
  rw [coinv, Functor.map_comp, Category.assoc]
  rfl

theorem map_coinv {N : Type u} [AddCommGroup N] [Module k N] (δ : M →ₗ[k] N) {A : Rep k G}
    (φ : A ⟶ Rep.trivial k G M) (φ' : A ⟶ Rep.trivial k G N)
    (h : ∀ a : A, δ (φ.hom a) = φ'.hom a) (x) : δ (coinv k A φ x) = coinv k A φ' x := by
  obtain ⟨a, rfl⟩ := (ModuleCat.epi_iff_surjective (H0π A)).1 inferInstance x
  exact (congrArg δ (coinv_π k A φ a)).trans ((h a).trans (coinv_π k A φ' a).symm)

variable (G T) in
/-- A function on lists of length `n + 1` that is invariant and zero on boundaries. -/
structure IsCocycle (n : ℕ) (ψ : List V → M) : Prop where
  smul (g : G) (l) : l ∈ lev T (n + 1) → ψ (l.map (g • ·)) = ψ l
  bdry (l) : l ∈ lev T (n + 2) → value k ψ (bdryList k l) = 0

variable {k} {ψ : List V → M} {n : ℕ}

theorem eq_zero_of_single {N : Type*} [AddCommGroup N] [Module k N] {A : Set (List V)}
    (f : (List V →₀ k) →ₗ[k] N) (h : ∀ l ∈ A, f (single l 1) = 0) {z : List V →₀ k}
    (hz : z ∈ supported k k A) : f z = 0 := by
  have : supported k k A ≤ LinearMap.ker f := by
    rw [supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨l, hl, rfl⟩
    exact h l hl
  exact this hz

theorem value_smul (h : ∀ (g : G), ∀ l ∈ lev T n, ψ (l.map (g • ·)) = ψ l) (g : G)
    {z : List V →₀ k} (hz : z ∈ supported k k (lev T n)) :
    value k ψ (listRep k G V g z) = value k ψ z :=
  sub_eq_zero.1 (eq_zero_of_single (value k ψ ∘ₗ listRep k G V g - value k ψ) (fun l hl => by
    rw [LinearMap.sub_apply, LinearMap.comp_apply, listRep_single, linearCombination_single,
      linearCombination_single, h g l hl, sub_self]) hz)

/-- An invariant function on lists of length `n`, on the chains. -/
def chainValue (ψ : List V → M) (h : ∀ (g : G), ∀ l ∈ lev T n, ψ (l.map (g • ·)) = ψ l) :
    chainRep k hG n ⟶ Rep.trivial k G M :=
  Rep.ofHom ⟨value k ψ ∘ₗ Submodule.subtype _,
    fun g => LinearMap.ext fun z => value_smul h g z.2⟩

include hT hG in
theorem exists_cycValue (h : IsCocycle k G T n ψ) (h₁ : Acyc k T n) (h₂ : Acyc k T (n + 1)) :
    ∃ φ : cycRep k hG n ⟶ Rep.trivial k G M, toCyc k hT hG n ≫ φ = chainValue hG ψ h.smul := by
  have hz (w : List V →₀ k) (hw : w ∈ supported k k (lev T (n + 1))) (h₀ : bdry k V w = 0) :
      value k ψ w = 0 := by
    obtain ⟨v, hv, rfl⟩ := h₂ w hw h₀
    exact eq_zero_of_single (value k ψ ∘ₗ bdry k V) (fun l hl => by
      rw [LinearMap.comp_apply, bdry_single, one_smul, h.bdry l hl]) hv
  have : Epi (toCyc k hT hG n) := (cycSequence_shortExact k hT hG h₁).epi_g
  have hS := cycSequence_shortExact k hT hG h₁
  have := hS.mono_f
  refine ⟨hS.exact.desc (chainValue hG ψ h.smul) ?_, hS.exact.g_desc _ _⟩
  exact Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun z => hz z.1 z.2.1 z.2.2))

/-- **The map given by a cocycle on configurations**: an invariant function on lists of length `n + 1`
with values in `M` that is zero on boundaries gives a linear map `H_n(G; k) → M`. -/
def classMap (h : IsCocycle k G T n ψ) (hA : ∀ i ≤ n + 1, Acyc k T i) (h₀ : [] ∈ T) :
    groupHomology (Rep.trivial k G k) n →ₗ[k] M :=
  coinv k _ (exists_cycValue hT hG h (hA n (by omega)) (hA (n + 1) le_rfl)).choose ∘ₗ
    ((functor k G n).map (nilHom k hG h₀) ≫
      iterCon k hT hG n (fun i hi => hA i (by omega)) 0 n (by omega)).hom

/-- `classMap` as a homomorphism of groups. -/
def classHom (h : IsCocycle k G T n ψ) (hA : ∀ i ≤ n + 1, Acyc k T i) (h₀ : [] ∈ T) :
    groupHomology (Rep.trivial k G k) n →+ M :=
  (classMap hT hG h hA h₀).toAddMonoidHom

/-- If the cocycle becomes a coboundary under a linear map `δ : M → N`, then the values of `classMap`
are in the kernel of `δ`. -/
theorem map_classMap {N : Type u} [AddCommGroup N] [Module k N] (δ : M →ₗ[k] N) (f : List V → N)
    (hf : ∀ (g : G), ∀ l ∈ lev T (n + 1), f (l.map (g • ·)) = f l)
    {ψ : List V → M} (h : IsCocycle k G T (n + 1) ψ)
    (hd : ∀ l ∈ lev T (n + 2), δ (ψ l) = value k f (bdryList k l))
    (hA : ∀ i ≤ n + 2, Acyc k T i) (h₀ : [] ∈ T) (x : groupHomology (Rep.trivial k G k) (n + 1)) :
    δ (classMap hT hG h hA h₀ x) = 0 := by
  have hφ := (exists_cycValue hT hG h (hA (n + 1) (by omega)) (hA (n + 1 + 1) le_rfl)).choose_spec
  refine (map_coinv k δ _ (cycIncl k hG (n + 1) ≫ chainValue hG f hf) (fun z => ?_) _).trans ?_
  · obtain ⟨w, hw, hwz⟩ := hA (n + 1) (by omega) z.1 z.2.1 z.2.2
    have h₁ : (toCyc k hT hG (n + 1)).hom ⟨w, hw⟩ = z := Subtype.ext hwz
    rw [← h₁]
    refine (congrArg δ (congrArg (fun F => F.hom ⟨w, hw⟩) hφ)).trans ?_
    change δ (value k ψ w) = value k f (bdry k V w)
    exact sub_eq_zero.1 (eq_zero_of_single (δ ∘ₗ value k ψ - value k f ∘ₗ bdry k V) (fun l hl => by
      rw [LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.comp_apply, bdry_single, one_smul,
        linearCombination_single, one_smul, hd l hl, sub_self]) hw)
  · rw [coinv_comp]
    have h₂ := iterCon_incl k hT hG (n := n) (fun i hi => hA i (by omega)) 0 (n + 1) (by omega)
    refine (congrArg (coinv k _ (chainValue hG f hf)) (congrArg (fun F => F.hom
      (((functor k G (n + 1)).map (nilHom k hG h₀)).hom x)) h₂)).trans ?_
    exact map_zero _

end Value

end

end OrderedClique
