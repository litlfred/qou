import MathlibExt.MayerVietorisChains
import Mathlib.Algebra.Homology.HomologySequenceLemmas

/-!
# Relative chains and excision

For subcomplexes `P ≤ Q` of the chains of an affine simplicial set `Y` (over any commutative ring
`k`), the relative complex `Q / P` (`relCpx`) sits in a short exact sequence
`0 → P → Q → Q / P → 0` (`relSC_shortExact`); Mathlib's homology sequence of a short exact sequence
is then the long exact sequence of the pair. A pair of inclusions `P ≤ P'`, `Q ≤ Q'` induces a map
of relative complexes (`relMap`) and of pair sequences (`relSCMap`).

**Excision** (`excision`). Let `A`, `B` be sieves such that every simplex satisfies the Lebesgue
condition for `A ∪ B`. Then `C^B / C^{A ∩ B} → C / C^A` is a quasi-isomorphism.

**Why.** It factors as `C^B / C^{A ∩ B} → C^{A ∪ B} / C^A → C / C^A`. The first map is bijective in
each degree: a chain on `A ∪ B` is `a + b` with `a` on `A`, and a chain on `B` that lies on `A`
lies on `A ∩ B` (the second isomorphism theorem). The second is the third map of a morphism of
short exact sequences whose first map is the identity of `C^A` and whose second is the inclusion
`C^{A ∪ B} → C`, a homotopy equivalence by the small-chains retraction
(`MathlibExt.MayerVietorisChains.smallHomotopyEquiv`); the five lemma in the form
`HomologicalComplex.HomologySequence.quasiIso_τ₃` gives the claim.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.RelativeChains

open CategoryTheory MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains

universe u
variable {k : Type u} [CommRing k] {Y : AffineSimplicial.{u}}

/-- The additive group of a submodule of a free module. It is the one Mathlib gives; stating it for
`α →₀ k` lets instance search find it. -/
instance (priority := high) instAddCommGroupSubFree {R α : Type*} [Ring R]
    (S : Submodule R (α →₀ R)) : AddCommGroup S :=
  { S.addCommMonoid, Submodule.addCommGroup S with }

/-- `P ≤ Q` degreewise. -/
def Le (P Q : SubCpx k Y) : Prop := ∀ n, P.N n ≤ Q.N n

/-- The submodule of `Q`-chains that lie in `P`. -/
abbrev relN (P Q : SubCpx k Y) (n : ℕ) : Submodule k (Q.N n) := (P.N n).comap (Q.N n).subtype

/-- The boundary restricted to `Q`. -/
def restr (Q : SubCpx k Y) (n : ℕ) : Q.N (n + 1) →ₗ[k] Q.N n := (sbd n).restrict (Q.bd_mem n)

theorem relN_le (P Q : SubCpx k Y) (n : ℕ) :
    relN P Q (n + 1) ≤ (relN P Q n).comap (restr Q n) := fun x hx => P.bd_mem n x.1 hx

/-- The relative boundary on `Q / P`. -/
def relD (P Q : SubCpx k Y) (n : ℕ) :
    (Q.N (n + 1) ⧸ relN P Q (n + 1)) →ₗ[k] (Q.N n ⧸ relN P Q n) :=
  Submodule.mapQ _ _ (restr Q n) (relN_le P Q n)

theorem relD_relD (P Q : SubCpx k Y) (n : ℕ) (y : Q.N (n + 2) ⧸ relN P Q (n + 2)) :
    relD P Q n (relD P Q (n + 1) y) = 0 := by
  induction y using Submodule.Quotient.induction_on with
  | H x =>
    simp only [relD, Submodule.mapQ_apply]
    rw [Submodule.Quotient.mk_eq_zero]
    have : restr Q n (restr Q (n + 1) x) = 0 := Subtype.ext (sbd_sbd n x.1)
    rw [this]; exact Submodule.zero_mem _

/-- **The relative chain complex** `Q / P`. -/
def relCpx (P Q : SubCpx k Y) : ChainComplex (ModuleCat.{u} k) ℕ :=
  ChainComplex.of (fun n => ModuleCat.of k (Q.N n ⧸ relN P Q n))
    (fun n => ModuleCat.ofHom (relD P Q n))
    (fun n => ModuleCat.hom_ext (LinearMap.ext fun y => relD_relD P Q n y))

theorem relCpx_d (P Q : SubCpx k Y) (n : ℕ) :
    (relCpx P Q).d (n + 1) n = ModuleCat.ofHom (relD P Q n) :=
  ChainComplex.of_d (fun n => ModuleCat.of k (Q.N n ⧸ relN P Q n))
    (fun n => ModuleCat.ofHom (relD P Q n)) n

/-- The inclusion of `P` in `Q` as a map of complexes. -/
def inclLe {P Q : SubCpx k Y} (h : Le P Q) : P.cpx ⟶ Q.cpx :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (Submodule.inclusion (h n)))
    (fun _ => by
      rw [SubCpx.cpx_d, SubCpx.cpx_d]
      exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl))

/-- The projection of `Q` onto `Q / P`. -/
def proj (P Q : SubCpx k Y) : Q.cpx ⟶ relCpx P Q :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (relN P Q n).mkQ)
    (fun _ => by
      rw [SubCpx.cpx_d, relCpx_d]
      exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl))

/-- The short complex `P → Q → Q / P`. -/
def relSC {P Q : SubCpx k Y} (h : Le P Q) : ShortComplex (ChainComplex (ModuleCat.{u} k) ℕ) :=
  ShortComplex.mk (inclLe h) (proj P Q) (by
    ext n : 1
    refine ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
    show (relN P Q n).mkQ (Submodule.inclusion (h n) x) = 0
    rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    exact x.2)

/-- **The pair sequence is short exact**; its homology sequence is the long exact sequence of the
pair. -/
theorem relSC_shortExact {P Q : SubCpx k Y} (h : Le P Q) : (relSC h).ShortExact := by
  refine HomologicalComplex.shortExact_of_degreewise_shortExact _ fun n => ?_
  refine ShortComplex.ShortExact.mk' ?_ ?_ ?_
  · rw [ShortComplex.moduleCat_exact_iff]
    intro y hy
    have hy' : y ∈ relN P Q n := (Submodule.Quotient.mk_eq_zero _).1 hy
    exact ⟨⟨y.1, hy'⟩, rfl⟩
  · exact (ModuleCat.mono_iff_injective _).2 fun x y hxy => Subtype.ext
      (congrArg Subtype.val hxy : _)
  · exact (ModuleCat.epi_iff_surjective _).2 (Submodule.mkQ_surjective _)


section maps

variable {P Q P' Q' : SubCpx k Y}

theorem relN_comap (hP : Le P P') (hQ : Le Q Q') (n : ℕ) :
    relN P Q n ≤ (relN P' Q' n).comap (Submodule.inclusion (hQ n)) := fun _ hx => hP n hx

/-- The map of relative complexes induced by `P ≤ P'`, `Q ≤ Q'`. -/
def relMap (hP : Le P P') (hQ : Le Q Q') : relCpx P Q ⟶ relCpx P' Q' :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (Submodule.mapQ _ _ (Submodule.inclusion (hQ n)) (relN_comap hP hQ n)))
    (fun n => by
      rw [relCpx_d, relCpx_d]
      refine ModuleCat.hom_ext (LinearMap.ext fun y => ?_)
      induction y using Submodule.Quotient.induction_on with
      | H x => rfl)

theorem relMap_comp {P'' Q'' : SubCpx k Y} (hP : Le P P') (hQ : Le Q Q') (hP' : Le P' P'')
    (hQ' : Le Q' Q'') :
    relMap hP hQ ≫ relMap hP' hQ' = relMap (fun n => (hP n).trans (hP' n))
      (fun n => (hQ n).trans (hQ' n)) := by
  ext n : 1
  refine ModuleCat.hom_ext (LinearMap.ext fun y => ?_)
  induction y using Submodule.Quotient.induction_on with
  | H x => rfl

/-- The map of pair sequences. -/
def relSCMap (hPQ : Le P Q) (hPQ' : Le P' Q') (hP : Le P P') (hQ : Le Q Q') :
    relSC hPQ ⟶ relSC hPQ' where
  τ₁ := inclLe hP
  τ₂ := inclLe hQ
  τ₃ := relMap hP hQ
  comm₁₂ := by
    ext n : 1
    exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl)
  comm₂₃ := by
    ext n : 1
    exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl)

/-- A relative map that is bijective in every degree is an isomorphism, hence a quasi-isomorphism. -/
theorem relMap_quasiIso_of_bijective (hP : Le P P') (hQ : Le Q Q')
    (h : ∀ n, Function.Bijective
      (Submodule.mapQ _ _ (Submodule.inclusion (hQ n)) (relN_comap hP hQ n))) :
    QuasiIso (relMap hP hQ) := by
  have : ∀ n, IsIso ((relMap hP hQ).f n) := fun n => by
    exact (LinearEquiv.ofBijective _ (h n)).toModuleIso.isIso_hom
  have := HomologicalComplex.Hom.isIso_of_components (relMap hP hQ)
  infer_instance

end maps

section excision

variable (k Y) in
/-- All chains, as a subcomplex. -/
def topCpx : SubCpx k Y := ⟨fun _ => ⊤, fun _ _ _ => Submodule.mem_top⟩

variable (k Y) in
/-- `topCpx` is the full chain complex. -/
def topIso : (topCpx k Y).cpx ≅ fullCpx k Y :=
  HomologicalComplex.Hom.isoOfComponents (fun n => (Submodule.topEquiv).toModuleIso)
    (fun i j hij => by
      obtain rfl : i = j + 1 := hij.symm
      rw [SubCpx.cpx_d, fullCpx_d]
      exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl))

theorem inclLe_refl (P : SubCpx k Y) : inclLe (fun n => le_refl (P.N n)) = 𝟙 P.cpx := by
  ext n : 1
  exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl)

theorem onSet_le_top (A : Sieve Y) : Le (onSetCpx k A) (topCpx k Y) := fun _ => le_top

variable {U : Sieve Y}

/-- If every simplex is Lebesgue for `U`, the `U`-small chains include quasi-isomorphically into
all chains. -/
theorem quasiIso_inclLe_top (hU : ∀ {n : ℕ} (σ : Y.S n), ∃ r, Leb U σ r) :
    QuasiIso (inclLe (onSet_le_top (k := k) U)) := by
  rw [← quasiIso_iff_comp_right _ (topIso k Y).hom]
  have : inclLe (onSet_le_top (k := k) U) ≫ (topIso k Y).hom = (smallHomotopyEquiv hU).hom := by
    ext n : 1
    exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl)
  rw [this]
  exact (smallHomotopyEquiv hU).quasiIso_hom

variable (A B : Sieve Y)

theorem le_inf_left : Le (onSetCpx k (A.inf B)) (onSetCpx k A) :=
  onSet_mono (fun _ => And.left)

theorem le_inf_right : Le (onSetCpx k (A.inf B)) (onSetCpx k B) :=
  onSet_mono (fun _ => And.right)

theorem le_sup_left' : Le (onSetCpx k A) (onSetCpx k (A.sup B)) := onSet_le_small_left A B

theorem le_sup_right' : Le (onSetCpx k B) (onSetCpx k (A.sup B)) := onSet_le_small_right A B

/-- **Algebraic excision, first half.** `C^B / C^{A ∩ B} → C^{A ∪ B} / C^A` is bijective in every
degree (the second isomorphism theorem). -/
theorem excision_bijective (n : ℕ) :
    Function.Bijective (Submodule.mapQ _ _ (Submodule.inclusion (le_sup_right' (k := k) A B n))
      (relN_comap (le_inf_left A B) (le_sup_right' A B) n)) := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro x hx
    induction x using Submodule.Quotient.induction_on with
    | H y =>
      rw [Submodule.mapQ_apply, Submodule.Quotient.mk_eq_zero] at hx
      rw [Submodule.Quotient.mk_eq_zero]
      show (y : SC Y k n) ∈ onSet (A.inf B) n
      rw [onSet_inter]
      exact ⟨hx, y.2⟩
  · intro z
    induction z using Submodule.Quotient.induction_on with
    | H y =>
      have hy : (y : SC Y k n) ∈ onSet (A.sup B) n := y.2
      rw [small_eq_sup] at hy
      obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.1 hy
      refine ⟨Submodule.Quotient.mk ⟨b, hb⟩, ?_⟩
      rw [Submodule.mapQ_apply]
      refine (Submodule.Quotient.eq _).2 ?_
      show b - (y : SC Y k n) ∈ onSet A n
      rw [← hab, sub_add_cancel_right]
      exact Submodule.neg_mem _ ha

/-- **Excision for chains.** If every simplex is Lebesgue for `A ∪ B` (for a space: the interiors
of `A` and `B` cover it), then `C^B / C^{A ∩ B} → C / C^A` is a quasi-isomorphism. -/
theorem excision (hU : ∀ {n : ℕ} (σ : Y.S n), ∃ r, Leb (A.sup B) σ r) :
    QuasiIso (relMap (le_inf_left (k := k) A B) (onSet_le_top B)) := by
  have hcomp := relMap_comp (le_inf_left (k := k) A B) (le_sup_right' A B)
    (fun n => le_refl ((onSetCpx k A).N n)) (onSet_le_top (A.sup B))
  rw [show (relMap (le_inf_left (k := k) A B) (onSet_le_top B)) =
    relMap (fun n => ((le_inf_left (k := k) A B) n).trans (le_refl _))
      (fun n => ((le_sup_right' (k := k) A B) n).trans (onSet_le_top (A.sup B) n)) from rfl,
    ← hcomp]
  have h1 := relMap_quasiIso_of_bijective (le_inf_left (k := k) A B) (le_sup_right' A B)
    (excision_bijective A B)
  have h2 : QuasiIso (relMap (fun n => le_refl ((onSetCpx k A).N n)) (onSet_le_top (A.sup B))) :=
    by
    have := HomologicalComplex.HomologySequence.quasiIso_τ₃
      (relSCMap (le_sup_left' (k := k) A B) (onSet_le_top A) (fun n => le_refl _)
        (onSet_le_top (A.sup B)))
      (relSC_shortExact _) (relSC_shortExact _)
      (by
        show QuasiIso (inclLe _)
        rw [inclLe_refl]
        infer_instance)
      (quasiIso_inclLe_top hU)
    exact this
  infer_instance

end excision

end MathlibExt.RelativeChains
