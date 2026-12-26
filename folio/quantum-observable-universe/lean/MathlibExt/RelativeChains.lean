import MathlibExt.ConeAcyclic
import MathlibExt.SimplicialChains
import Mathlib.Algebra.Homology.HomologicalComplexAbelian
import Mathlib.Algebra.Homology.HomologySequence
import Mathlib.Algebra.Homology.HomologySequenceLemmas
import Mathlib.Algebra.Homology.QuasiIso

/-!
# Relative chains

* `ChainComplex.isIso_homologyMap_of_mono`: an injective chain map whose cokernel is exact is an
  isomorphism on homology, with the condition stated on elements.
* `ChainComplex.RelIso`: a commutative square of complexes with injective vertical maps induces an
  isomorphism on the homology of the quotients.
* `ChainComplex.RelIso.of_quasiIso`, `ChainComplex.RelIso.quasiIso`,
  `ChainComplex.quasiIso_of_relIso`: the uses of the five lemma.
* `SSet.isGluing_chains`: the chains of the union of two subcomplexes.
* `SSet.relIso_of_bijective`: a map of pairs of simplicial sets that is a bijection on the simplices
  outside the subcomplexes.
-/

open CategoryTheory Opposite Simplicial Limits

universe u

namespace ChainComplex

variable {k : Type u} [Ring k] {C D : ChainComplex (ModuleCat.{u} k) ℕ}

/-- Let `i : C ⟶ D` be injective in each degree. If every `z` whose boundary comes from `C` is the sum
of a boundary and an element that comes from `C`, then `i` is an isomorphism on homology. -/
theorem isIso_homologyMap_of_mono (i : C ⟶ D) [Mono i]
    (h : ∀ n (z : D.X n), (∀ m, ∃ y, i.f m y = D.d n m z) →
      ∃ w y, z = D.d (n + 1) n w + i.f n y) (n : ℕ) :
    IsIso (HomologicalComplex.homologyMap i n) := by
  let S := ShortComplex.mk i (cokernel.π i) (cokernel.condition i)
  have hS : S.ShortExact := { exact := ShortComplex.exact_cokernel i }
  have hz (n : ℕ) : IsZero ((cokernel i).homology n) := by
    have ex (m : ℕ) : (S.map (HomologicalComplex.eval _ _ m)).ShortExact :=
      hS.map_of_exact (HomologicalComplex.eval _ _ m)
    have sur (m : ℕ) : Function.Surjective ((cokernel.π i).f m) :=
      (ModuleCat.epi_iff_surjective _).mp (ex m).epi_g
    have ker (m : ℕ) (x : D.X m) (hx : (cokernel.π i).f m x = 0) : ∃ y, i.f m y = x :=
      (ShortComplex.moduleCat_exact_iff _).mp (ex m).exact x hx
    have key (z' : (cokernel i).X n) (hz' : ∀ m, (cokernel i).d n m z' = 0) :
        ∃ w, (cokernel i).d (n + 1) n w = z' := by
      obtain ⟨z, rfl⟩ := sur n z'
      obtain ⟨w, y, e⟩ := h n z fun m => ker m _
        ((ConcreteCategory.congr_hom ((cokernel.π i).comm n m) z).symm.trans (hz' m))
      refine ⟨(cokernel.π i).f (n + 1) w, ?_⟩
      have hy : (cokernel.π i).f n (i.f n y) = 0 :=
        ConcreteCategory.congr_hom (HomologicalComplex.congr_hom (cokernel.condition i) n) y
      rw [e, map_add, hy, add_zero]
      exact ConcreteCategory.congr_hom ((cokernel.π i).comm (n + 1) n) w
    rw [← HomologicalComplex.exactAt_iff_isZero_homology]
    cases n with
    | zero =>
      rw [HomologicalComplex.exactAt_iff' _ 1 0 0 (by simp) (by simp),
        ShortComplex.moduleCat_exact_iff]
      exact fun z _ => key z fun m => by rw [(cokernel i).shape 0 m (by simp)]; rfl
    | succ n =>
      rw [HomologicalComplex.exactAt_iff' _ (n + 2) (n + 1) n (by simp) (by simp),
        ShortComplex.moduleCat_exact_iff]
      refine fun z hz => key z fun m => ?_
      by_cases hm : m = n
      · subst hm; exact hz
      · rw [(cokernel i).shape _ _ (by simpa using fun h => hm h)]; rfl
  have : Mono (HomologicalComplex.homologyMap i n) :=
    (hS.homology_exact₁ (n + 1) n rfl).mono_g ((hz (n + 1)).eq_of_src _ _)
  have : Epi (HomologicalComplex.homologyMap i n) :=
    (hS.homology_exact₂ n).epi_f ((hz n).eq_of_tgt _ _)
  exact isIso_of_mono_of_epi _

end ChainComplex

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

namespace ChainComplex

variable {k : Type u} [Ring k] {A B X Y : ChainComplex (ModuleCat.{u} k) ℕ}

theorem relIso_id (p : A ⟶ B) : RelIso (𝟙 A) (𝟙 B) p p (by simp) := by
  have a : IsZero (cokernel (𝟙 A)) := isZero_cokernel_of_epi _
  have b : IsZero (cokernel (𝟙 B)) := isZero_cokernel_of_epi _
  have : IsIso (cokernel.map (𝟙 A) (𝟙 B) p p (by simp)) := ⟨0, a.eq_of_src _ _, b.eq_of_src _ _⟩
  exact inferInstanceAs (QuasiIso (cokernel.map (𝟙 A) (𝟙 B) p p (by simp)))

/-- If a map of pairs is an isomorphism on relative homology, and the first inclusion is a
quasi-isomorphism, so is the second. -/
theorem quasiIso_of_relIso {i : A ⟶ X} {j : B ⟶ Y} [Mono i] [Mono j] {p : A ⟶ B} {q : X ⟶ Y}
    {w : i ≫ q = p ≫ j} (h : RelIso i j p q w) (hi : QuasiIso i) : QuasiIso j := by
  have a : RelIso (𝟙 A) i (𝟙 A) i (by simp) := RelIso.of_quasiIso _ inferInstance hi
  have b := (relIso_id p).of_comp_left (w' := show 𝟙 B ≫ j = 𝟙 B ≫ j from rfl) (a.comp h)
    (by rw [w])
  exact b.quasiIso inferInstance

end ChainComplex

open ChainComplex

namespace SSet

variable {k : Type u} [Ring k] {K₀ K₁ K₂ K : SSet.{u}}

theorem chains_map_injective {K L : SSet.{u}} (f : K ⟶ L) (n : ℕ)
    (h : Function.Injective (f.app (op ⦋n⦌))) : Function.Injective (((chains k).map f).f n) :=
  Finsupp.mapDomain_injective h

/-- The chains of a simplicial set that is the union of two parts. -/
theorem isGluing_chains (p₁ : K₀ ⟶ K₁) (p₂ : K₀ ⟶ K₂) (i₁ : K₁ ⟶ K) (i₂ : K₂ ⟶ K)
    (comm : p₁ ≫ i₁ = p₂ ≫ i₂) (h₁ : ∀ n, Function.Injective (i₁.app (op ⦋n⦌)))
    (h₂ : ∀ n, Function.Injective (i₂.app (op ⦋n⦌)))
    (h₀ : ∀ n, Function.Injective (p₁.app (op ⦋n⦌)))
    (cover : ∀ n (x : K _⦋n⦌), (∃ a, i₁.app _ a = x) ∨ ∃ b, i₂.app _ b = x)
    (inter : ∀ n (a : K₁ _⦋n⦌) (b : K₂ _⦋n⦌), i₁.app _ a = i₂.app _ b →
      ∃ x, p₁.app _ x = a ∧ p₂.app _ x = b) :
    IsGluing ((chains k).map p₁) ((chains k).map p₂) ((chains k).map i₁) ((chains k).map i₂) where
  comm n x := by
    have := ConcreteCategory.congr_hom
      (congrArg (fun f => ((chains k).map f).f n) comm) x
    simp only [Functor.map_comp, HomologicalComplex.comp_f] at this
    exact this
  inj₁ n := chains_map_injective _ n (h₁ n)
  inj₂ n := chains_map_injective _ n (h₂ n)
  inj n := chains_map_injective _ n (h₀ n)
  split n z := by
    let S : Submodule k (((chains k).obj K).X n) :=
      LinearMap.range (((chains k).map i₁).f n).hom ⊔ LinearMap.range (((chains k).map i₂).f n).hom
    have : z ∈ S := mem_of_single S (fun x => by
      rcases cover n x with ⟨a, rfl⟩ | ⟨b, rfl⟩
      · exact Submodule.mem_sup_left ⟨single a, chains_map_single _ _⟩
      · exact Submodule.mem_sup_right ⟨single b, chains_map_single _ _⟩) z
    obtain ⟨_, ⟨a, rfl⟩, _, ⟨b, rfl⟩, h⟩ := Submodule.mem_sup.mp this
    exact ⟨a, b, h.symm⟩
  inter n a b h := by
    change (K₁ _⦋n⦌) →₀ k at a
    change (K₂ _⦋n⦌) →₀ k at b
    replace h : Finsupp.mapDomain (i₁.app _) a = Finsupp.mapDomain (i₂.app _) b := h
    have supp (x : K₁ _⦋n⦌) (hx : a x ≠ 0) : x ∈ Set.range (p₁.app (op ⦋n⦌)) := by
      have e := Finsupp.mapDomain_apply_of_injective (h₁ n) a x
      rw [h] at e
      obtain ⟨y, hy⟩ : i₁.app _ x ∈ Set.range (i₂.app (op ⦋n⦌)) := by
        by_contra hn
        exact hx (e.symm.trans (Finsupp.mapDomain_notin_range _ _ hn))
      obtain ⟨z, hz, _⟩ := inter n x y hy.symm
      exact ⟨z, hz⟩
    refine ⟨Finsupp.comapDomain (p₁.app _) a (h₀ n).injOn, ?_, ?_⟩
    · exact Finsupp.mapDomain_comapDomain _ (h₀ n) a fun x hx => supp x (by simpa using hx)
    · refine Finsupp.mapDomain_injective (h₂ n) ?_
      refine Eq.trans ?_ h
      change Finsupp.mapDomain _ (Finsupp.mapDomain _ _) = _
      have c : i₂.app (op ⦋n⦌) ∘ p₂.app _ = i₁.app _ ∘ p₁.app _ :=
        by funext x; exact (ConcreteCategory.congr_hom (congrArg (fun f => NatTrans.app f (op ⦋n⦌)) comm) x).symm
      rw [← Finsupp.mapDomain_comp, c, Finsupp.mapDomain_comp]
      exact congrArg _ (Finsupp.mapDomain_comapDomain _ (h₀ n) a
        fun x hx => supp x (by simpa using hx))

end SSet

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
        obtain ⟨y, hy⟩ : q.app _ z ∈ Set.range (j.app (op ⦋n⦌)) := by
          by_contra hn
          exact hz (e.symm.trans (Finsupp.mapDomain_notin_range _ _ hn))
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
