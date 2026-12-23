import MathlibExt.ExcisionGluing
import Mathlib.Algebra.Homology.HomologySequenceLemmas
import Mathlib.Algebra.Homology.QuasiIso

/-!
# Relative chains and excision

* `ChainComplex.RelIso`: a commutative square of complexes with injective vertical maps induces an
  isomorphism on the homology of the quotients.
* `ChainComplex.RelIso.of_quasiIso`, `ChainComplex.RelIso.quasiIso`: the two uses of the five lemma.
* `SSet.relIso_of_bijective`: a map of pairs of simplicial sets that is a bijection on the simplices
  outside the subcomplexes.
* `TopCat.relIso_excision`: excision for two sets whose interiors cover the space.
-/

open CategoryTheory Opposite Simplicial Limits

universe u

namespace ChainComplex

variable {k : Type u} [Ring k] {A B X Y Z E : ChainComplex (ModuleCat.{u} k) ℕ}

theorem quasiIso_iff_coneAcyclic (φ : X ⟶ Y) : QuasiIso φ ↔ ConeAcyclic φ := by
  rw [coneAcyclic_iff, quasiIso_iff]
  exact forall_congr' fun i => quasiIsoAt_iff_isIso_homologyMap φ i

/-- A map of pairs is an isomorphism on relative homology. -/
def RelIso (i : A ⟶ X) (j : B ⟶ Y) (p : A ⟶ B) (q : X ⟶ Y) (w : i ≫ q = p ≫ j) : Prop :=
  QuasiIso (cokernel.map i j p q w)

theorem shortExact_cokernel (i : A ⟶ X) [Mono i] :
    (ShortComplex.mk i (cokernel.π i) (cokernel.condition i)).ShortExact :=
  { exact := ShortComplex.exact_cokernel i }

theorem cokernel_surjective (i : A ⟶ X) (n : ℕ) : Function.Surjective ((cokernel.π i).f n) :=
  (ModuleCat.epi_iff_surjective _).mp inferInstance

theorem cokernel_eq_zero_iff (i : A ⟶ X) [Mono i] (n : ℕ) (x : X.X n) :
    (cokernel.π i).f n x = 0 ↔ ∃ a, i.f n a = x := by
  constructor
  · exact fun h => (ShortComplex.moduleCat_exact_iff _).mp
      ((shortExact_cokernel i).map_of_exact (HomologicalComplex.eval _ _ n)).exact x h
  · rintro ⟨a, rfl⟩
    exact ConcreteCategory.congr_hom (HomologicalComplex.congr_hom (cokernel.condition i) n) a

theorem RelIso.of_quasiIso {i : A ⟶ X} {j : B ⟶ Y} [Mono i] [Mono j] {p : A ⟶ B} {q : X ⟶ Y}
    (w : i ≫ q = p ≫ j) (hp : QuasiIso p) (hq : QuasiIso q) : RelIso i j p q w := by
  let φ : ShortComplex.mk i (cokernel.π i) (cokernel.condition i) ⟶
      ShortComplex.mk j (cokernel.π j) (cokernel.condition j) :=
    { τ₁ := p, τ₂ := q, τ₃ := cokernel.map i j p q w, comm₁₂ := w.symm, comm₂₃ := by simp }
  exact HomologicalComplex.HomologySequence.quasiIso_τ₃ φ (shortExact_cokernel i)
    (shortExact_cokernel j) hp hq

theorem injective_of_mono (i : A ⟶ X) [Mono i] (n : ℕ) : Function.Injective (i.f n) :=
  (ModuleCat.mono_iff_injective _).mp inferInstance

/-- If a map of pairs is an isomorphism on relative homology and on the homology of the
subcomplexes, it is one on the homology of the whole. -/
theorem RelIso.quasiIso {i : A ⟶ X} {j : B ⟶ Y} [Mono i] [Mono j] {p : A ⟶ B} {q : X ⟶ Y}
    {w : i ≫ q = p ≫ j} (h : RelIso i j p q w) (hp : QuasiIso p) : QuasiIso q := by
  rw [RelIso, quasiIso_iff_coneAcyclic] at h
  rw [quasiIso_iff_coneAcyclic] at hp ⊢
  have W (n) (a) : q.f n (i.f n a) = j.f n (p.f n a) :=
    ConcreteCategory.congr_hom (HomologicalComplex.congr_hom w n) a
  have R (n) (x) : (cokernel.map i j p q w).f n ((cokernel.π i).f n x) =
      (cokernel.π j).f n (q.f n x) :=
    ConcreteCategory.congr_hom (HomologicalComplex.congr_hom
      (show cokernel.π i ≫ cokernel.map i j p q w = q ≫ cokernel.π j by simp) n) x
  refine ⟨fun d => ?_, fun n c d hc e => ?_⟩
  · obtain ⟨c', w', e'⟩ := h.zero ((cokernel.π j).f 0 d)
    obtain ⟨c', rfl⟩ := cokernel_surjective i 0 c'
    obtain ⟨w', rfl⟩ := cokernel_surjective j 1 w'
    rw [R, comm_apply, ← map_add, ← sub_eq_zero, ← map_sub, cokernel_eq_zero_iff] at e'
    obtain ⟨b, hb⟩ := e'
    obtain ⟨a', v, rfl⟩ := hp.zero b
    refine ⟨c' + i.f 0 a', w' + j.f 1 v, ?_⟩
    rw [map_add, ← W] at hb
    rw [map_add, map_add, comm_apply, eq_add_of_sub_eq hb.symm]
    abel
  · obtain ⟨c', w', e₁, e₂⟩ := h.succ n ((cokernel.π i).f n c) ((cokernel.π j).f (n + 1) d)
      (fun m => by rw [comm_apply, hc, map_zero]) (by rw [R, e, comm_apply])
    obtain ⟨c', rfl⟩ := cokernel_surjective i (n + 1) c'
    obtain ⟨w', rfl⟩ := cokernel_surjective j (n + 2) w'
    rw [R, comm_apply, ← map_add, ← sub_eq_zero, ← map_sub, cokernel_eq_zero_iff] at e₂
    rw [comm_apply, eq_comm, ← sub_eq_zero, ← map_sub, cokernel_eq_zero_iff] at e₁
    obtain ⟨a, ha⟩ := e₁
    obtain ⟨b, hb⟩ := e₂
    obtain ⟨a', v, e₃, rfl⟩ := hp.succ n a b (fun m => injective_of_mono i m (by
        rw [← comm_apply, ha, map_sub, hc, d_d_apply, sub_zero, map_zero]))
      (injective_of_mono j n (by
        rw [← W, ha, ← comm_apply, hb, map_sub, map_sub, map_add, e, d_d_apply, comm_apply,
          add_zero]))
    refine ⟨c' + i.f _ a', w' + j.f _ v, ?_, ?_⟩
    · rw [map_add, comm_apply, e₃, ha]; abel
    · rw [map_add, ← W] at hb
      rw [map_add, map_add, comm_apply, eq_add_of_sub_eq hb.symm]
      abel

theorem RelIso.comp {i : A ⟶ X} {j : B ⟶ Y} {l : E ⟶ Z} {p : A ⟶ B} {q : X ⟶ Y} {w : i ≫ q = p ≫ j}
    {p' : B ⟶ E} {q' : Y ⟶ Z} {w' : j ≫ q' = p' ≫ l} (h : RelIso i j p q w)
    (h' : RelIso j l p' q' w') :
    RelIso i l (p ≫ p') (q ≫ q') (by rw [reassoc_of% w, w', Category.assoc]) := by
  have : cokernel.map i l (p ≫ p') (q ≫ q') (by rw [reassoc_of% w, w', Category.assoc]) =
      cokernel.map i j p q w ≫ cokernel.map j l p' q' w' := by
    apply coequalizer.hom_ext; simp
  rw [RelIso, this]
  rw [RelIso] at h h'
  infer_instance

theorem RelIso.of_comp_left {i : A ⟶ X} {j : B ⟶ Y} {l : E ⟶ Z} {p : A ⟶ B} {q : X ⟶ Y}
    {w : i ≫ q = p ≫ j} {p' : B ⟶ E} {q' : Y ⟶ Z} {w' : j ≫ q' = p' ≫ l} {p'' : A ⟶ E} {q'' : X ⟶ Z}
    {w'' : i ≫ q'' = p'' ≫ l} (h : RelIso i j p q w) (h' : RelIso i l p'' q'' w'')
    (e : q'' = q ≫ q') : RelIso j l p' q' w' := by
  have : cokernel.map i l p'' q'' w'' = cokernel.map i j p q w ≫ cokernel.map j l p' q' w' := by
    subst e; apply coequalizer.hom_ext; simp
  rw [RelIso, this] at h'
  rw [RelIso] at h ⊢
  exact quasiIso_of_comp_left (cokernel.map i j p q w) _

theorem RelIso.of_comp_right {i : A ⟶ X} {j : B ⟶ Y} {l : E ⟶ Z} {p : A ⟶ B} {q : X ⟶ Y}
    {w : i ≫ q = p ≫ j} {p' : B ⟶ E} {q' : Y ⟶ Z} {w' : j ≫ q' = p' ≫ l} {p'' : A ⟶ E} {q'' : X ⟶ Z}
    {w'' : i ≫ q'' = p'' ≫ l} (h : RelIso j l p' q' w') (h' : RelIso i l p'' q'' w'')
    (e : q'' = q ≫ q') : RelIso i j p q w := by
  have : cokernel.map i l p'' q'' w'' = cokernel.map i j p q w ≫ cokernel.map j l p' q' w' := by
    subst e; apply coequalizer.hom_ext; simp
  rw [RelIso, this] at h'
  rw [RelIso] at h ⊢
  exact quasiIso_of_comp_right _ (cokernel.map j l p' q' w')

end ChainComplex

open ChainComplex

namespace SSet

variable {k : Type u} [Ring k] {A X B Y : SSet.{u}}

theorem mono_chains_map (i : A ⟶ X) (h : ∀ n, Function.Injective (i.app (op ⦋n⦌))) :
    Mono ((chains k).map i) :=
  HomologicalComplex.mono_of_mono_f _ fun n =>
    (ModuleCat.mono_iff_injective _).mpr (chains_map_injective i n (h n))

/-- A map of pairs that is a bijection outside the subcomplexes is an isomorphism on relative
chains. -/
theorem relIso_of_bijective (i : A ⟶ X) (j : B ⟶ Y) (p : A ⟶ B) (q : X ⟶ Y) (w : i ≫ q = p ≫ j)
    (hi : ∀ n, Function.Injective (i.app (op ⦋n⦌))) (hj : ∀ n, Function.Injective (j.app (op ⦋n⦌)))
    (sur : ∀ n (y : Y _⦋n⦌), (∃ b, j.app _ b = y) ∨ ∃ x, q.app _ x = y)
    (inj : ∀ n (x x' : X _⦋n⦌), q.app _ x = q.app _ x' → x = x' ∨ ∃ a, i.app _ a = x)
    (pre : ∀ n (x : X _⦋n⦌) b, q.app _ x = j.app _ b → ∃ a, i.app _ a = x) :
    RelIso ((chains k).map i) ((chains k).map j) ((chains k).map p) ((chains k).map q)
      (by rw [← Functor.map_comp, w, Functor.map_comp]) := by
  have := mono_chains_map (k := k) i hi
  have := mono_chains_map (k := k) j hj
  have w' : (chains k).map i ≫ (chains k).map q = (chains k).map p ≫ (chains k).map j := by
    rw [← Functor.map_comp, w, Functor.map_comp]
  have R (n) (x) : (cokernel.map _ _ _ _ w').f n ((cokernel.π ((chains k).map i)).f n x) =
      (cokernel.π ((chains k).map j)).f n (((chains k).map q).f n x) :=
    ConcreteCategory.congr_hom (HomologicalComplex.congr_hom
      (show cokernel.π _ ≫ cokernel.map _ _ _ _ w' = _ ≫ cokernel.π _ by simp) n) x
  have bij (n : ℕ) : IsIso ((cokernel.map _ _ _ _ w').f n) := by
    rw [ConcreteCategory.isIso_iff_bijective]
    constructor
    · refine (injective_iff_map_eq_zero ((cokernel.map _ _ _ _ w').f n).hom).mpr fun x hx => ?_
      obtain ⟨x, rfl⟩ := cokernel_surjective _ n x
      replace hx := (R n x).symm.trans hx
      rw [cokernel_eq_zero_iff] at hx ⊢
      obtain ⟨b, hb⟩ := hx
      classical
      change (X _⦋n⦌) →₀ k at x
      change (B _⦋n⦌) →₀ k at b
      replace hb : Finsupp.mapDomain (j.app _) b = Finsupp.mapDomain (q.app _) x := hb
      have supp (z : X _⦋n⦌) (hz : x z ≠ 0) : z ∈ Set.range (i.app (op ⦋n⦌)) := by
        by_contra hA
        have e : Finsupp.mapDomain (q.app _) x (q.app _ z) = x z := by
          rw [Finsupp.mapDomain, Finsupp.sum_apply, Finsupp.sum, Finset.sum_eq_single z]
          · exact Finsupp.single_eq_same
          · intro z' _ hne
            refine Finsupp.single_eq_of_ne fun h => ?_
            rcases inj n z z' h with h | h
            · exact hne h.symm
            · exact hA h
          · intro h; rw [Finsupp.notMem_support_iff.mp h, Finsupp.single_zero]; rfl
        rw [← hb] at e
        have : q.app _ z ∈ (Finsupp.mapDomain (j.app _) b).support := by
          rw [Finsupp.mem_support_iff, e]; exact hz
        obtain ⟨y, _, hy⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support this)
        exact hA (pre n z y hy.symm)
      exact ⟨Finsupp.comapDomain (i.app _) x (hi n).injOn,
        Finsupp.mapDomain_comapDomain _ (hi n) x fun z hz => supp z (by simpa using hz)⟩
    · intro y
      obtain ⟨y, rfl⟩ := cokernel_surjective _ n y
      refine mem_of_single (Submodule.comap ((cokernel.π ((chains k).map j)).f n).hom
        (LinearMap.range ((cokernel.map _ _ _ _ w').f n).hom)) (fun s => ?_) y
      rcases sur n s with ⟨b, rfl⟩ | ⟨x, rfl⟩
      · refine ⟨0, (map_zero _).trans ?_⟩
        exact ((cokernel_eq_zero_iff _ n _).mpr ⟨single b, chains_map_single j b⟩).symm
      · exact ⟨(cokernel.π ((chains k).map i)).f n (single x), (R n _).trans
          (congrArg _ (chains_map_single q x))⟩
  have : IsIso (cokernel.map _ _ _ _ w') := HomologicalComplex.Hom.isIso_of_components _
  exact inferInstanceAs (QuasiIso (cokernel.map _ _ _ _ w'))

end SSet

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}}

theorem mono_chains (f : X ⟶ Y) (hf : Function.Injective f) : Mono ((chains k).map f) :=
  SSet.mono_chains_map (k := k) (toSSet.map f) fun _ => toSing_injective hf

/-- **Excision.** If the interiors of `V₁` and `V₂` cover `Y`, the pair `(V₂, V₁ ∩ V₂)` has the
relative homology of `(Y, V₁)`. -/
theorem relIso_excision (V₁ V₂ : Set Y) (hc : interior V₁ ∪ interior V₂ = Set.univ) :
    RelIso ((chains k).map (subMap (Set.inter_subset_right : V₁ ∩ V₂ ⊆ V₂)))
      ((chains k).map (subι V₁)) ((chains k).map (subMap (Set.inter_subset_left : V₁ ∩ V₂ ⊆ V₁)))
      ((chains k).map (subι V₂)) (by rw [← Functor.map_comp, ← Functor.map_comp]; rfl) := by
  have cov : ∀ y, ∃ V ∈ ({V₁, V₂} : Set (Set Y)), y ∈ interior V := fun y => by
    rcases hc.symm ▸ Set.mem_univ y with h | h
    · exact ⟨V₁, Or.inl rfl, h⟩
    · exact ⟨V₂, Or.inr rfl, h⟩
  have h₁ : V₁ ∈ ({V₁, V₂} : Set (Set Y)) := Or.inl rfl
  have h₂ : V₂ ∈ ({V₁, V₂} : Set (Set Y)) := Or.inr rfl
  have inj {W : Set Y} (hW : W ∈ ({V₁, V₂} : Set (Set Y))) (n : ℕ) :
      Function.Injective ((toSmall hW).app (op ⦋n⦌)) := fun a b h =>
    toSing_injective (f := subι W) Subtype.val_injective (congrArg Subtype.val h)
  have step := SSet.relIso_of_bijective (k := k)
    (toSSet.map (subMap (Set.inter_subset_right : V₁ ∩ V₂ ⊆ V₂))) (toSmall h₁)
    (toSSet.map (subMap (Set.inter_subset_left : V₁ ∩ V₂ ⊆ V₁))) (toSmall h₂) rfl
    (fun n => toSing_injective (Set.inclusion_injective Set.inter_subset_right)) (inj h₁) (by
      rintro n ⟨⟨f⟩, W, hW, h⟩
      change simplex n ⟶ Y at f
      obtain ⟨g, hg⟩ := exists_lift f fun t => h ⟨t.down, rfl⟩
      rcases hW with rfl | rfl
      · exact Or.inl ⟨toSing g, Subtype.ext (congrArg toSing hg)⟩
      · exact Or.inr ⟨toSing g, Subtype.ext (congrArg toSing hg)⟩)
    (fun n x x' h => Or.inl (inj h₂ n h)) (by
      rintro n ⟨a⟩ ⟨b⟩ h
      change simplex n ⟶ of V₂ at a
      change simplex n ⟶ of V₁ at b
      have h' (t) : (a t : Y) = b t :=
        ConcreteCategory.congr_hom (congrArg ULift.down (congrArg Subtype.val h)) t
      exact ⟨toSing (ofHom ⟨fun t => ⟨a t, h' t ▸ (b t).2, (a t).2⟩,
        (continuous_subtype_val.comp a.hom.continuous).subtype_mk _⟩), rfl⟩)
  have q : QuasiIso (smallι k ({V₁, V₂} : Set (Set Y))) := by
    rw [quasiIso_iff_coneAcyclic, coneAcyclic_iff]
    exact isIso_homologyMap_small _ cov
  have m₁ := SSet.mono_chains_map (k := k) (toSmall h₁) (inj h₁)
  have m₂ := mono_chains (k := k) (subι V₁) Subtype.val_injective
  have step' := RelIso.of_quasiIso (i := (SSet.chains k).map (toSmall h₁))
    (j := (chains k).map (subι V₁)) (p := 𝟙 _) (q := smallι k {V₁, V₂})
    ((((SSet.chains k).map_comp _ _).symm.trans rfl).trans (Category.id_comp _).symm)
    inferInstance q
  have c := step.comp step'
  have e : (SSet.chains k).map (toSmall h₂) ≫ smallι k {V₁, V₂} = (chains k).map (subι V₂) :=
    ((SSet.chains k).map_comp _ _).symm
  simp only [e, Category.comp_id] at c
  exact c

end TopCat
