import MathlibExt.CentralKill
import MathlibExt.ConfigurationClass

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Naturality of the maps given by configurations

Let `T` be a set of lists of elements of a `G`-set `V`, closed under sublists and stable under `G`, whose complex is
acyclic. An invariant function `ψ` on the lists of length `n + 1` that is zero on boundaries gives a linear map
`OrderedClique.classMap : H_n(G; k) → M`.

* `OrderedClique.exists_chain`: for each class `x` there is one chain `w` with `classMap ψ x = ∑ w(l) ψ(l)` for all `ψ`.
* `OrderedClique.classMap_map`: the map is natural for a homomorphism `f : G → H` and an equivariant map of sets of lists.
* `OrderedClique.fullMap`: the map for the set of all lists.
* `OrderedClique.exists_coboundary`: for the lists of elements of `G`, if the map is zero then `ψ` is the coboundary of
  an invariant function on lists of length `n`.
-/

set_option autoImplicit false

open CategoryTheory groupHomology

universe u

namespace OrderedClique

open Finsupp KTheory

noncomputable section

variable (k : Type u) [CommRing k] {G V : Type u} [Group G] [MulAction G V] {T : Set (List V)}
  (hT : SublistClosed T) (hG : ∀ g : G, ∀ l ∈ T, l.map (g • ·) ∈ T)

section Chain

variable {k} {n : ℕ}

theorem classMap_congr {M : Type u} [AddCommGroup M] [Module k M] {ψ ψ' : List V → M} (e : ψ = ψ')
    (h : IsCocycle k G T n ψ) (h' : IsCocycle k G T n ψ') (hA : ∀ i ≤ n + 1, Acyc k T i) (h₀ : [] ∈ T) (x) :
    classMap hT hG h hA h₀ x = classMap hT hG h' hA h₀ x := by
  subst e
  rfl

/-- The value of a cocycle on the class of a boundary. -/
theorem coinv_toCyc {M : Type u} [AddCommGroup M] [Module k M] {ψ : List V → M} (h : IsCocycle k G T n ψ)
    (φ : cycRep k hG n ⟶ Rep.trivial k G M) (hφ : toCyc k hT hG n ≫ φ = chainValue hG ψ h.smul)
    (a : cycRep k hG n) (w : List V →₀ k) (hw : w ∈ supported k k (lev T (n + 1))) (hwa : bdry k V w = a.1) :
    coinv k (cycRep k hG n) φ ((H0π (cycRep k hG n)).hom a) = value k ψ w := by
  let w' : chainRep k hG (n + 1) := (⟨w, hw⟩ : supported k k (lev T (n + 1)))
  have h₁ : a = (toCyc k hT hG n).hom w' := Subtype.ext hwa.symm
  refine (coinv_π k (cycRep k hG n) φ a).trans ?_
  rw [h₁]
  exact LinearMap.congr_fun (congrArg (fun F => F.hom.toLinearMap) hφ) w'

/-- **One chain for all cocycles.** -/
theorem exists_chain (hA : ∀ i ≤ n + 1, Acyc k T i) (h₀ : [] ∈ T) (x : groupHomology (Rep.trivial k G k) n) :
    ∃ w ∈ supported k k (lev T (n + 1)), ∀ (M : Type u) [AddCommGroup M] [Module k M] (ψ : List V → M)
      (h : IsCocycle k G T n ψ), classMap hT hG h hA h₀ x = value k ψ w := by
  obtain ⟨a, ha⟩ := (ModuleCat.epi_iff_surjective (H0π (cycRep k hG n))).1 inferInstance
    (((functor k G n).map (nilHom k hG h₀) ≫ iterCon k hT hG n (fun i hi => hA i (by omega)) 0 n (by omega)).hom x)
  obtain ⟨w, hw, hwa⟩ := hA n (by omega) a.1 a.2.1 a.2.2
  refine ⟨w, hw, fun M _ _ ψ h => ?_⟩
  refine Eq.trans ?_ (coinv_toCyc hT hG h _
    (exists_cycValue hT hG h (hA n (by omega)) (hA (n + 1) le_rfl)).choose_spec a w hw hwa)
  exact congrArg (coinv k (cycRep k hG n)
    (exists_cycValue hT hG h (hA n (by omega)) (hA (n + 1) le_rfl)).choose) ha.symm

end Chain

section Natural

variable {H W : Type u} [Group H] [MulAction H W] {T' : Set (List W)} (hT' : SublistClosed T')
  (hH : ∀ g : H, ∀ l ∈ T', l.map (g • ·) ∈ T') (f : G →* H) (j : V → W) (hj : ∀ g v, j (g • v) = f g • j v)
  (hjT : ∀ l ∈ T, l.map j ∈ T')

include hj in
theorem mapDomain_listRep (g : G) (z : List V →₀ k) :
    mapDomain (List.map j) (listRep k G V g z) = listRep k H W (f g) (mapDomain (List.map j) z) := by
  rw [listRep_apply, listRep_apply, ← mapDomain_comp, ← mapDomain_comp]
  refine congrArg (mapDomain · z) (funext fun l => ?_)
  rw [Function.comp_apply, Function.comp_apply, List.map_map, List.map_map]
  exact List.map_congr_left fun v _ => hj g v

include hjT in
theorem mapDomain_supported (n : ℕ) : ∀ z ∈ supported k k (lev T n),
    lmapDomain k k (List.map j) z ∈ supported k k (lev T' n) := fun _ hz =>
  mapDomain_mem (B := lev T' n) (fun l hl => ⟨hjT l hl.1, by rw [List.length_map]; exact hl.2⟩) hz

include hjT in
theorem mapDomain_cyc (n : ℕ) : ∀ z ∈ cyc k T n, lmapDomain k k (List.map j) z ∈ cyc k T' n := by
  intro z hz
  have h₁ := mapDomain_supported k j hjT n z hz.1
  have h₂ : bdry k W (mapDomain (List.map j) z) = 0 := by
    rw [bdry_map, LinearMap.mem_ker.1 hz.2, mapDomain_zero]
  exact ⟨h₁, h₂⟩

/-- The map on chains. -/
def natC (n : ℕ) : chainRep k hG n ⟶ (Rep.resFunctor f).obj (chainRep k hH n) :=
  Rep.ofHom ⟨(lmapDomain k k (List.map j)).restrict (mapDomain_supported k j hjT n),
    fun g => LinearMap.ext fun z => Subtype.ext (mapDomain_listRep k f j hj g z.1)⟩

/-- The map on cycles. -/
def natZ (n : ℕ) : cycRep k hG n ⟶ (Rep.resFunctor f).obj (cycRep k hH n) :=
  Rep.ofHom ⟨(lmapDomain k k (List.map j)).restrict (mapDomain_cyc k j hjT n),
    fun g => LinearMap.ext fun z => Subtype.ext (mapDomain_listRep k f j hj g z.1)⟩

theorem iterCon_natural : ∀ (n : ℕ) (h : ∀ i < n, Acyc k T i) (h' : ∀ i < n, Acyc k T' i) (m p : ℕ) (hp : p = m + n),
    iterCon k hT hG n h m p hp ≫ groupHomology.map f (natZ k hG hH f j hj hjT n) m =
      groupHomology.map f (natZ k hG hH f j hj hjT 0) p ≫ iterCon k hT' hH n h' m p hp
  | 0, _, _, m, p, hp => by
    obtain rfl : p = m := hp
    change eqToHom rfl ≫ _ = _ ≫ eqToHom rfl
    rw [eqToHom_refl, eqToHom_refl, Category.id_comp, Category.comp_id]
  | n + 1, h, h', m, p, hp => by
    have ih := iterCon_natural n (fun i hi => h i (by omega)) (fun i hi => h' i (by omega)) (m + 1) p (by omega)
    have e := groupHomology.map_δ f (cycSequence_shortExact k hT hG (h n (by omega)))
      (cycSequence_shortExact k hT' hH (h' n (by omega))) (natZ k hG hH f j hj hjT (n + 1))
      (natC k hG hH f j hj hjT (n + 1)) (natZ k hG hH f j hj hjT n) rfl
      (Rep.hom_ext (Representation.IntertwiningMap.ext
        (LinearMap.ext fun z => Subtype.ext (bdry_map j z.1)))) (m + 1) m rfl
    rw [iterCon, iterCon, Category.assoc]
    refine (congrArg (_ ≫ ·) e).trans ?_
    refine (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ _) ih).trans (Category.assoc _ _ _))

variable {k} {M : Type u} [AddCommGroup M] [Module k M] {ψ : List W → M} {n : ℕ}

theorem value_map (ψ : List W → M) (z : List V →₀ k) :
    value k ψ (mapDomain (List.map j) z) = value k (fun l => ψ (l.map j)) z :=
  linearCombination_mapDomain k (List.map j) z

include hj hjT in
/-- A cocycle on `T'` gives one on `T`. -/
theorem IsCocycle.comp (h : IsCocycle k H T' n ψ) : IsCocycle k G T n fun l => ψ (l.map j) where
  smul g l hl := by
    have e : (l.map (g • ·)).map j = (l.map j).map (f g • ·) := by
      rw [List.map_map, List.map_map]
      exact List.map_congr_left fun v _ => hj g v
    change ψ _ = _
    rw [e]
    exact h.smul (f g) _ ⟨hjT l hl.1, by rw [List.length_map]; exact hl.2⟩
  bdry l hl := by
    have e := bdry_map (k := k) j (single l 1)
    rw [mapDomain_single, bdry_single, bdry_single, one_smul, one_smul] at e
    rw [← value_map, ← e]
    exact h.bdry _ ⟨hjT l hl.1, by rw [List.length_map]; exact hl.2⟩

/-- **The map given by a cocycle is natural.** -/
theorem classMap_map (h : IsCocycle k H T' n ψ) (hA : ∀ i ≤ n + 1, Acyc k T i) (hA' : ∀ i ≤ n + 1, Acyc k T' i)
    (h₀ : [] ∈ T) (h₀' : [] ∈ T') (x : groupHomology (Rep.trivial k G k) n) :
    classMap hT' hH h hA' h₀' (homologyMap k f n x) = classMap hT hG (h.comp f j hj hjT) hA h₀ x := by
  set y := ((functor k G n).map (nilHom k hG h₀)).hom x
  have e₀ : ((functor k H n).map (nilHom k hH h₀')).hom (homologyMap k f n x) =
      (groupHomology.map f (natZ k hG hH f j hj hjT 0) n).hom y := by
    have e₁ := groupHomology.map_comp (A := Rep.trivial k G k) (B := cycRep k hG 0)
      (C := cycRep k hH 0) (MonoidHom.id G) f (nilHom k hG h₀) (natZ k hG hH f j hj hjT 0) n
    have e₂ := groupHomology.map_comp (A := Rep.trivial k G k) (B := Rep.trivial k H k)
      (C := cycRep k hH 0) f (MonoidHom.id H) (𝟙 _) (nilHom k hH h₀') n
    refine (congrArg (fun F => F.hom x) e₂).symm.trans (Eq.trans ?_ (congrArg (fun F => F.hom x) e₁))
    refine congrArg (fun φ : Rep.trivial k G k ⟶ (Rep.resFunctor f).obj (cycRep k hH 0) =>
      (groupHomology.map f φ n).hom x) (Rep.hom_ext (Representation.IntertwiningMap.ext
        (LinearMap.ext fun r => Subtype.ext ?_)))
    exact (mapDomain_single (f := List.map j) (a := ([] : List V)) (b := (r : k))).symm
  have e₃ := congrArg (fun F => F.hom y) (iterCon_natural k hT hG hT' hH f j hj hjT n (fun i hi => hA i (by omega))
    (fun i hi => hA' i (by omega)) 0 n (by omega))
  set c := (iterCon k hT hG n (fun i hi => hA i (by omega)) 0 n (by omega)).hom y with hc
  obtain ⟨a, ha⟩ := (ModuleCat.epi_iff_surjective (H0π (cycRep k hG n))).1 inferInstance c
  have e₄ : (groupHomology.map f (natZ k hG hH f j hj hjT n) 0).hom ((H0π (cycRep k hG n)).hom a) =
      (H0π (cycRep k hH n)).hom ((natZ k hG hH f j hj hjT n).hom a) :=
    congrArg (fun F => F.hom a) (H0π_comp_map (A := cycRep k hG n) (B := cycRep k hH n) f (natZ k hG hH f j hj hjT n))
  obtain ⟨w, hw, hwa⟩ := hA n (by omega) a.1 a.2.1 a.2.2
  have hφ := (exists_cycValue hT hG (h.comp f j hj hjT) (hA n (by omega)) (hA (n + 1) le_rfl)).choose_spec
  have hφ' := (exists_cycValue hT' hH h (hA' n (by omega)) (hA' (n + 1) le_rfl)).choose_spec
  have l : classMap hT' hH h hA' h₀' (homologyMap k f n x) = value k ψ (mapDomain (List.map j) w) := by
    refine Eq.trans ?_ (coinv_toCyc hT' hH h _ hφ' ((natZ k hG hH f j hj hjT n).hom a) _
      (mapDomain_supported k j hjT (n + 1) w hw) ((bdry_map j w).trans (congrArg _ hwa)))
    refine congrArg (coinv k (cycRep k hH n)
      (exists_cycValue hT' hH h (hA' n (by omega)) (hA' (n + 1) le_rfl)).choose) ?_
    refine Eq.trans ?_ e₄
    rw [ha]
    refine Eq.trans ?_ e₃.symm
    exact congrArg (iterCon k hT' hH n (fun i hi => hA' i (by omega)) 0 n (by omega)).hom e₀
  have r : classMap hT hG (h.comp f j hj hjT) hA h₀ x = value k (fun l => ψ (l.map j)) w := by
    refine Eq.trans ?_ (coinv_toCyc hT hG (h.comp f j hj hjT) _ hφ a w hw hwa)
    exact congrArg (coinv k (cycRep k hG n)
      (exists_cycValue hT hG (h.comp f j hj hjT) (hA n (by omega)) (hA (n + 1) le_rfl)).choose) ha.symm
  rw [l, r]
  exact value_map j ψ w

end Natural

section Coboundary

variable {k} {M : Type u} [AddCommGroup M] [Module k M]

/-- Extension of a linear map to an injective module along a map whose kernel it kills. -/
theorem exists_extension {A B : Type u} [AddCommGroup A] [Module k A] [AddCommGroup B] [Module k B]
    [Module.Injective k M] (f : A →ₗ[k] B) (g : A →ₗ[k] M) (h : ∀ a, f a = 0 → g a = 0) :
    ∃ χ : B →ₗ[k] M, ∀ a, χ (f a) = g a := by
  let f' := (LinearMap.ker f).liftQ f le_rfl
  have hf' : Function.Injective f' := LinearMap.ker_eq_bot.1 (Submodule.ker_liftQ_eq_bot _ _ _ le_rfl)
  obtain ⟨χ, hχ⟩ := Module.Injective.out f' hf' ((LinearMap.ker f).liftQ g fun a ha => h a ha)
  exact ⟨χ, fun a => hχ ((LinearMap.ker f).mkQ a)⟩

variable (k G) in
/-- The homology of a group with coefficients in the chains on its nonempty lists is zero in positive degrees. -/
theorem chains_acyclic [DecidableEq G] (n q : ℕ)
    (x : groupHomology (chainRep k (CentralKill.hG (MonoidHom.id G)) (n + 1)) (q + 1)) : x = 0 := by
  let c : Unit → k := fun _ => 1
  have hs : Subsingleton (MonoidHom.id G).ker := ⟨fun a b => Subtype.ext (a.2.trans b.2.symm)⟩
  have h := CentralKill.hmap_opC_eq_zero k (MonoidHom.id G) c (n := n) (fun _ => 1) Function.surjective_id
    (fun _ x => (one_mul x).trans (mul_one x).symm) (q := q + 1) (fun z => by
      have := ModuleCat.subsingleton_of_isZero (isZero_groupHomology_succ_of_subsingleton
        (Rep.trivial k (MonoidHom.id G).ker k) q)
      exact Subsingleton.elim _ _) x
  have e₀ (z : List (CentralKill.Via (MonoidHom.id G)) →₀ k) :
      CentralKill.op k (MonoidHom.id G) c (fun _ => ((MonoidHom.id G) 1)⁻¹) z = z := by
    rw [CentralKill.op_apply, Fintype.sum_unique, one_smul]
    have : (MulOpposite.op ((MonoidHom.id G) 1)⁻¹ : Gᵐᵒᵖ) = 1 := by simp
    rw [this, map_one, Module.End.one_apply]
  have e : CentralKill.opC k (MonoidHom.id G) c (fun _ => ((MonoidHom.id G) 1)⁻¹) (n + 1) = 𝟙 _ :=
    Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun z => Subtype.ext (e₀ z.1)))
  exact (congrArg (fun φ => φ.hom x) ((functor k G (q + 1)).map_id _)).symm.trans ((congrArg (fun φ => hmap φ (q + 1) x) e).symm.trans h)

theorem iterCon_surjective [DecidableEq G] : ∀ (n : ℕ) (m p : ℕ) (hp : p = m + n), 1 ≤ m →
    Function.Surjective (iterCon k (CentralKill.hT (MonoidHom.id G)) (CentralKill.hG (MonoidHom.id G)) n
      (fun i _ => CentralKill.acyc k _ i) m p hp).hom
  | 0, m, p, hp, _ => by
    obtain rfl : p = m := hp
    exact Function.surjective_id
  | n + 1, m, p, hp, hm => by
    have ih := iterCon_surjective n (m + 1) p (by omega) (by omega)
    intro y
    obtain ⟨m, rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
    have hS := cycSequence_shortExact k (CentralKill.hT (MonoidHom.id G)) (CentralKill.hG (MonoidHom.id G))
      (CentralKill.acyc k _ n)
    obtain ⟨z, hz⟩ := (ShortComplex.moduleCat_exact_iff _).1
      (mapShortComplex₁_exact hS (i := m + 1 + 1) (j := m + 1) rfl) y (chains_acyclic k G n m _)
    obtain ⟨x, hx⟩ := ih z
    exact ⟨x, (congrArg (δ hS (m + 1 + 1) (m + 1) rfl).hom hx).trans hz⟩

theorem nilHom_surjective [DecidableEq G] (n : ℕ) : Function.Surjective (hmap
    (nilHom k (CentralKill.hG (MonoidHom.id G)) (T := CentralKill.T _) trivial) n) := by
  have hb : Function.Bijective (nilHom k (CentralKill.hG (MonoidHom.id G)) (T := CentralKill.T _) trivial).hom := by
    constructor
    · intro a b h
      exact single_injective _ (congrArg Subtype.val h)
    · intro z
      refine ⟨z.1 [], Subtype.ext (Finsupp.ext fun l => ?_)⟩
      change (single [] (z.1 [])) l = z.1 l
      by_cases hl : l = []
      · rw [hl, single_eq_same]
      · rw [single_eq_of_ne hl]
        by_contra h'
        exact hl (List.length_eq_zero_iff.1 (z.2.1 (mem_support_iff.2 (Ne.symm h'))).2)
  have : IsIso (nilHom k (CentralKill.hG (MonoidHom.id G)) (T := CentralKill.T _) trivial) :=
    (ConcreteCategory.isIso_iff_bijective _).2 hb
  exact (ModuleCat.epi_iff_surjective ((functor k G n).map _)).1 inferInstance

/-- A cocycle on the lists of elements of `G` that gives the zero map is a coboundary. -/
theorem exists_coboundary' [DecidableEq G] [Module.Injective k M] {n : ℕ} {ψ : List (CentralKill.Via (MonoidHom.id G)) → M}
    (h : IsCocycle k G (CentralKill.T (MonoidHom.id G)) (n + 1) ψ)
    (h0 : classMap (CentralKill.hT _) (CentralKill.hG _) h (fun i _ => CentralKill.acyc k _ i) trivial = 0) :
    ∃ b : List (CentralKill.Via (MonoidHom.id G)) → M,
      (∀ (g : G) l, l.length = n + 1 → b (l.map (g • ·)) = b l) ∧
      ∀ l, l.length = n + 2 → ψ l = value k b (bdryList k l) := by
  have hT : SublistClosed (CentralKill.T (MonoidHom.id G)) := CentralKill.hT _
  have hG := CentralKill.hG (MonoidHom.id G)
  have hA := CentralKill.acyc k (MonoidHom.id G)
  obtain ⟨φ, hφ⟩ : ∃ φ, φ = (exists_cycValue hT hG h (hA (n + 1)) (hA (n + 1 + 1))).choose := ⟨_, rfl⟩
  have hφ' : toCyc k hT hG (n + 1) ≫ φ = chainValue hG ψ h.smul := by
    rw [hφ]; exact (exists_cycValue hT hG h (hA (n + 1)) (hA (n + 1 + 1))).choose_spec
  have hS := cycSequence_shortExact k hT hG (hA n)
  have hker (y : groupHomology (cycRep k hG (n + 1)) 0) (hy : hmap (cycIncl k hG (n + 1)) 0 y = 0) :
      coinv k (cycRep k hG (n + 1)) φ y = 0 := by
    obtain ⟨z, hz⟩ := (ShortComplex.moduleCat_exact_iff _).1
      (mapShortComplex₁_exact hS (i := 1) (j := 0) rfl) y hy
    obtain ⟨u, hu⟩ := iterCon_surjective (k := k) (G := G) n 1 (n + 1) (by omega) le_rfl z
    obtain ⟨x, hx⟩ := nilHom_surjective (k := k) (G := G) (n + 1) u
    have := LinearMap.congr_fun h0 x
    rw [LinearMap.zero_apply] at this
    rw [← this, ← hz, ← hu, ← hx, hφ]
    rfl
  obtain ⟨χ, hχ⟩ := exists_extension (hmap (cycIncl k hG (n + 1)) 0) (coinv k (cycRep k hG (n + 1)) φ) hker
  let F : supported k k (lev (CentralKill.T (MonoidHom.id G)) (n + 1)) →ₗ[k] M :=
    χ ∘ₗ (H0π (chainRep k hG (n + 1))).hom
  letI : DecidablePred (· ∈ lev (CentralKill.T (MonoidHom.id G)) (n + 1)) := fun l =>
    decidable_of_iff (l.length = n + 1) ⟨fun h => ⟨trivial, h⟩, fun h => h.2⟩
  let P := restrictDom k k (lev (CentralKill.T (MonoidHom.id G)) (n + 1))
  have hP (z) (hz : z ∈ supported k k (lev (CentralKill.T (MonoidHom.id G)) (n + 1))) : P z = ⟨z, hz⟩ :=
    Subtype.ext ((filter_eq_self_iff _ _).2 fun l hl => hz (mem_support_iff.2 hl))
  let b : List (CentralKill.Via (MonoidHom.id G)) → M := fun l => F (P (single l 1))
  have hb (z : List (CentralKill.Via (MonoidHom.id G)) →₀ k) (hz : z ∈ supported k k (lev (CentralKill.T (MonoidHom.id G)) (n + 1))) :
      value k b z = F ⟨z, hz⟩ := by
    rw [← hP z hz]
    refine LinearMap.congr_fun (f := value k b) (g := F ∘ₗ P) (lhom_ext' fun l => LinearMap.ext_ring ?_) z
    change value k b (single l 1) = F (P (single l 1))
    rw [linearCombination_single, one_smul]
  refine ⟨b, fun g l hl => ?_, fun l hl => ?_⟩
  · have hl' : (l.map (g • ·)).length = n + 1 := by rw [List.length_map]; exact hl
    change F (P _) = F (P _)
    rw [hP _ (single_mem_supported k 1 ⟨trivial, hl⟩), hP _ (single_mem_supported k 1 ⟨trivial, hl'⟩)]
    refine congrArg χ (Eq.trans ?_ (proj_rho (chainRep k hG (n + 1)) g
      (⟨single l 1, single_mem_supported k 1 ⟨trivial, hl⟩⟩ :
        supported k k (lev (CentralKill.T (MonoidHom.id G)) (n + 1)))))
    exact congrArg (H0π (chainRep k hG (n + 1))).hom (Subtype.ext (listRep_single k g l 1).symm)
  · have hl' : single l (1 : k) ∈ supported k k (lev (CentralKill.T (MonoidHom.id G)) (n + 2)) :=
      single_mem_supported k 1 ⟨trivial, hl⟩
    have hz := bdry_mem_cyc k hT hl'
    have h₁ := coinv_toCyc hT hG h φ hφ' ⟨_, hz⟩ _ hl' rfl
    rw [linearCombination_single, one_smul] at h₁
    have e : bdry k (CentralKill.Via (MonoidHom.id G)) (single l 1) = bdryList k l := by rw [bdry_single, one_smul]
    rw [← h₁, ← hχ, ← e, hb _ hz.1]
    refine congrArg χ ?_
    exact congrArg (fun F => F.hom (⟨_, hz⟩ : cyc k (CentralKill.T (MonoidHom.id G)) (n + 1)))
      (H0π_comp_map (A := cycRep k hG (n + 1)) (B := chainRep k hG (n + 1)) (MonoidHom.id G) (cycIncl k hG (n + 1)))

theorem univ_sublistClosed {V : Type*} : SublistClosed (Set.univ : Set (List V)) := fun _ _ => trivial

theorem acyc_univ {V : Type*} [Nonempty V] (n : ℕ) : Acyc k (Set.univ : Set (List V)) n := fun _ hz h₀ =>
  exists_cone_lev (T := Set.univ) (X := Set.univ) (e := Nonempty.some inferInstance) (fun _ _ => trivial) hz h₀

/-- The map given by a cocycle on all lists of elements of a nonempty `G`-set. -/
def fullMap {V : Type u} [MulAction G V] [Nonempty V] {n : ℕ} {ψ : List V → M} (h : IsCocycle k G Set.univ n ψ) :
    groupHomology (Rep.trivial k G k) n →ₗ[k] M :=
  classMap univ_sublistClosed (fun _ _ _ => trivial) h (fun i _ => acyc_univ i) trivial

theorem fullMap_congr {V : Type u} [MulAction G V] [Nonempty V] {n : ℕ} {ψ ψ' : List V → M} (e : ψ = ψ')
    (h : IsCocycle k G Set.univ n ψ) (h' : IsCocycle k G Set.univ n ψ') (x) : fullMap h x = fullMap h' x := by
  subst e
  rfl

/-- The boundary of a list, on the values of a function. -/
theorem value_bdryList_ofFn {V : Type*} {N : Type*} [AddCommGroup N] [Module k N] (ψ : List V → N) {n : ℕ}
    (p : Fin (n + 1) → V) : linearCombination k ψ (bdryList k (List.ofFn p)) =
      ∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) • ψ (List.ofFn (i.removeNth p)) := by
  rw [bdryList_eq_sum, map_sum, List.length_ofFn, Finset.sum_range]
  refine Finset.sum_congr rfl fun i _ => ?_
  have e : (List.ofFn p).eraseIdx i = List.ofFn (i.removeNth p) := by
    refine List.ext_get (by simp [List.length_eraseIdx, Nat.le_of_lt_succ i.2]) fun j h₁ h₂ => ?_
    simp only [List.get_eq_getElem, List.getElem_eraseIdx, List.getElem_ofFn, Fin.removeNth]
    split_ifs with h
    · exact congrArg p (Fin.ext (by simp [Fin.succAbove, Fin.lt_def, h]))
    · exact congrArg p (Fin.ext (by simp [Fin.succAbove, Fin.lt_def, h]))
  rw [map_smul, linearCombination_single, one_smul, e]
  rcases Nat.even_or_odd (i : ℕ) with h | h
  · rw [h.neg_one_pow, h.neg_one_pow, one_smul, one_smul]
  · rw [h.neg_one_pow, h.neg_one_pow, neg_smul, neg_smul, one_smul, one_smul]

/-- **A cocycle on the lists of elements of `G` that gives the zero map is the coboundary of an invariant function.** -/
theorem exists_coboundary [DecidableEq G] [Module.Injective k M] {n : ℕ} {ψ : List G → M}
    (h : IsCocycle k G Set.univ (n + 1) ψ) (h0 : fullMap h = 0) :
    ∃ b : List G → M, (∀ (g : G) l, l.length = n + 1 → b (l.map (g * ·)) = b l) ∧
      ∀ l, l.length = n + 2 → ψ l = value k b (bdryList k l) := by
  have h' : IsCocycle k G (CentralKill.T (MonoidHom.id G)) (n + 1) fun l => ψ (l.map fun x => x) :=
    h.comp (G := G) (V := CentralKill.Via (MonoidHom.id G)) (T := CentralKill.T _) (T' := Set.univ) (MonoidHom.id G)
      (fun x => x) (fun _ _ => rfl) (fun _ _ => trivial)
  have e : (fun l : List (CentralKill.Via (MonoidHom.id G)) => ψ (l.map fun x => x)) = ψ :=
    funext fun l => congrArg ψ (List.map_id l)
  refine exists_coboundary' (ψ := ψ) (e ▸ h') (LinearMap.ext fun x => ?_)
  have h₁ := classMap_map (k := k) (V := CentralKill.Via (MonoidHom.id G)) (CentralKill.hT _) (CentralKill.hG _)
    univ_sublistClosed (fun _ _ _ => trivial) (MonoidHom.id G) (fun x => x) (fun _ _ => rfl) (fun _ _ => trivial) h
    (fun i _ => CentralKill.acyc k _ i) (fun i _ => acyc_univ (V := G) i) trivial trivial x
  have h₂ := (LinearMap.congr_fun h0 _).symm.trans h₁
  refine Eq.trans ?_ h₂.symm
  congr 2
  exact e.symm

end Coboundary

end

end OrderedClique
