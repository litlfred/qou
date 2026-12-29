import MathlibExt.Cellular.Datum
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.RingTheory.Ideal.Operations

/-!
# Splitting of an algebra, and the forms of a cellular algebra

An algebra over a commutative ring `K` splits when it is a product of finitely many endomorphism
algebras of free modules of finite rank.

* `exists_regular`: in a split algebra, for every maximal ideal `𝔪` of `K` and every `z` there is `X`
  with `z ≡ z X z` modulo `𝔪`. Over a field this is von Neumann regularity.
* `CellDatum.injective_formL_of_split`: over a field, a cellular algebra that splits has forms without
  radical.
* `CellDatum.form_map`: the form of a cell module is compatible with a change of base ring.
* `CellDatum.bijective_formL_of_residue`: a form that is nondegenerate over an extension of every
  residue field of `K` is a perfect pairing.

-- Ref: [mathas1999] Mathas, Iwahori–Hecke algebras and Schur algebras, Section 2.1.
-/

set_option autoImplicit false

open Finset

/-! ### Regularity modulo a maximal ideal -/

/-- Over a field, every endomorphism `f` has `g` with `f g f = f`. -/
theorem exists_mul_mul_eq {K : Type*} [CommRing K] (hK : IsField K) {V : Type*} [AddCommGroup V]
    [Module K V] (f : Module.End K V) : ∃ g : Module.End K V, f * g * f = f := by
  letI := hK.toField
  obtain ⟨r, hr⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  obtain ⟨g, hg⟩ := r.exists_extend
  refine ⟨g, LinearMap.ext fun x => ?_⟩
  have h1 : g (f x) = r ⟨f x, x, rfl⟩ := LinearMap.congr_fun hg ⟨f x, x, rfl⟩
  have h2 := congrArg Subtype.val (LinearMap.congr_fun hr ⟨f x, x, rfl⟩)
  show f (g (f x)) = f x
  rw [h1]
  exact h2

/-- An endomorphism of `K^T` whose entries lie in `I` lies in `I • ⊤`. -/
theorem mem_smul_top_of_entries {K : Type*} [CommRing K] (I : Ideal K) {T : Type*} [Fintype T]
    [DecidableEq T] (f : Module.End K (T → K)) (h : ∀ s t, f (Pi.single s 1) t ∈ I) :
    f ∈ I • (⊤ : Submodule K (Module.End K (T → K))) := by
  have e : f = ∑ s, ∑ t, f (Pi.single s 1) t •
      ((LinearMap.proj s : (T → K) →ₗ[K] K).smulRight (Pi.single t (1 : K) : T → K)) := by
    refine LinearMap.pi_ext' fun s => LinearMap.ext_ring (funext fun u => ?_)
    simp only [LinearMap.comp_apply, LinearMap.sum_apply, LinearMap.smul_apply,
      LinearMap.smulRight_apply, LinearMap.proj_apply, LinearMap.single_apply, Finset.sum_apply,
      Pi.smul_apply, smul_eq_mul]
    rw [sum_eq_single s, sum_eq_single u]
    · simp
    · intro t _ ht; rw [Pi.single_eq_of_ne ht.symm, mul_zero, mul_zero]
    · exact fun h => absurd (mem_univ _) h
    · intro x _ hx
      exact sum_eq_zero fun t _ => by rw [Pi.single_eq_of_ne hx, zero_mul, mul_zero]
    · exact fun h => absurd (mem_univ _) h
  rw [e]
  exact sum_mem fun s _ => sum_mem fun t _ => Submodule.smul_mem_smul (h s t) trivial

/-- **Regularity modulo a maximal ideal**, for the endomorphisms of a free module. -/
theorem exists_regular_end {K : Type*} [CommRing K] (I : Ideal K) (hI : I.IsMaximal) {T : Type*}
    [Fintype T] [DecidableEq T] (f : Module.End K (T → K)) :
    ∃ g : Module.End K (T → K), f * g * f - f ∈ I • (⊤ : Submodule K (Module.End K (T → K))) := by
  let π := Ideal.Quotient.mk I
  let red : Module.End K (T → K) →+* Module.End (K ⧸ I) (T → K ⧸ I) :=
    ((LinearMap.toMatrixAlgEquiv' (R := K ⧸ I) (n := T)).symm.toRingEquiv.toRingHom.comp
      π.mapMatrix).comp (LinearMap.toMatrixAlgEquiv' (R := K) (n := T)).toRingEquiv.toRingHom
  have hred : ∀ (f : Module.End K (T → K)) s t, red f (Pi.single s 1) t = π (f (Pi.single s 1) t) := by
    intro f s t
    have := congrFun (congrFun ((LinearMap.toMatrixAlgEquiv' (R := K ⧸ I) (n := T)).apply_symm_apply
      (π.mapMatrix (LinearMap.toMatrixAlgEquiv' f))) t) s
    exact this
  have hs : Function.Surjective red :=
    (LinearMap.toMatrixAlgEquiv' (R := K ⧸ I) (n := T)).symm.surjective.comp
      ((Function.Surjective.of_comp (g := fun x => x) (f := fun x => x)
        (fun x => ⟨x, rfl⟩) : Function.Surjective (fun x => x)).comp
        ((show Function.Surjective π.mapMatrix from fun M =>
          ⟨fun i j => (M i j).out, funext fun i => funext fun j => Ideal.Quotient.mk_out _⟩).comp
          (LinearMap.toMatrixAlgEquiv' (R := K) (n := T)).surjective))
  obtain ⟨g', hg'⟩ := exists_mul_mul_eq ((Ideal.Quotient.maximal_ideal_iff_isField_quotient I).1 hI)
    (red f)
  obtain ⟨g, rfl⟩ := hs g'
  refine ⟨g, mem_smul_top_of_entries I _ fun s t => ?_⟩
  rw [← Ideal.Quotient.eq_zero_iff_mem]
  show π _ = 0
  rw [← hred, map_sub, map_mul, map_mul, hg', sub_self]
  rfl

/-- `A` **splits**: it is a product of finitely many endomorphism algebras of free modules. -/
def IsSplit (K A : Type*) [CommRing K] [Ring A] [Algebra K A] : Prop :=
  ∃ (m : ℕ) (d : Fin m → ℕ), Nonempty (A ≃ₐ[K] ∀ i, Module.End K (Fin (d i) → K))

/-- **In a split algebra every `z` is `z X z` modulo a given maximal ideal of the base ring.** -/
theorem IsSplit.exists_regular {K A : Type*} [CommRing K] [Ring A] [Algebra K A] (h : IsSplit K A)
    (I : Ideal K) (hI : I.IsMaximal) (z : A) :
    ∃ X : A, z * X * z - z ∈ I • (⊤ : Submodule K A) := by
  obtain ⟨m, d, ⟨e⟩⟩ := h
  choose g hg using fun i => exists_regular_end I hI (e z i)
  refine ⟨e.symm g, ?_⟩
  have h1 : e z * g * e z - e z ∈ I • (⊤ : Submodule K (∀ i, Module.End K (Fin (d i) → K))) := by
    rw [← Finset.univ_sum_single (e z * g * e z - e z)]
    refine sum_mem fun i _ => ?_
    have h2 := Submodule.mem_map_of_mem (f := LinearMap.single K (fun i => Module.End K (Fin (d i) → K)) i) (hg i)
    rw [Submodule.map_smul''] at h2
    exact Submodule.smul_mono le_rfl le_top h2
  have h3 := Submodule.mem_map_of_mem (f := e.symm.toLinearMap) h1
  rw [Submodule.map_smul''] at h3
  have h4 := Submodule.smul_mono le_rfl le_top h3
  simpa using h4

/-- A product of endomorphism algebras of free modules on finite sets is split. -/
theorem IsSplit.of_equiv {K A : Type*} [CommRing K] [Ring A] [Algebra K A] {ι : Type*} [Fintype ι]
    {T : ι → Type*} [∀ i, Fintype (T i)] (e : A ≃ₐ[K] ∀ i, Module.End K (T i → K)) :
    IsSplit K A := by
  let f := Fintype.equivFin ι
  refine ⟨Fintype.card ι, fun i => Fintype.card (T (f.symm i)), ⟨e.trans
    ((AlgEquiv.piCongrLeft' K (fun i => Module.End K (T i → K)) f).trans
      (AlgEquiv.piCongrRight fun i =>
        (LinearEquiv.funCongrLeft K K (Fintype.equivFin (T (f.symm i))).symm).conjAlgEquiv K))⟩⟩

namespace CellDatum

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A] {L : Type*} [PartialOrder L]
  {T : L → Type*} [∀ l, Fintype (T l)] [∀ l, DecidableEq (T l)] (D : CellDatum K A L T)

/-- **Over a field, a cellular algebra that splits has forms without radical.** -/
theorem injective_formL_of_split (hK : IsField K) (h : IsSplit K A) (l : L) :
    Function.Injective (D.formL l) := by
  refine D.injective_formL l fun z hz => ?_
  letI := hK.toField
  obtain ⟨X, hX⟩ := h.exists_regular ⊥ Ideal.bot_isMaximal z
  rw [Submodule.bot_smul, Submodule.mem_bot, sub_eq_zero] at hX
  rw [← hX]
  exact hz X

/-- **The form of a cell module is compatible with a change of base ring.** -/
theorem form_map {K' A' : Type*} [CommRing K'] [Ring A'] [Algebra K' A'] (D' : CellDatum K' A' L T)
    (ι : K →+* K') (φ : A →+* A') (hφ : ∀ r x, φ (r • x) = ι r • φ x)
    (hm : ∀ x, φ (D.m x) = D'.m x) (l : L) (t s : T l) : D'.form l t s = ι (D.form l t s) := by
  have h : ∀ (x : A) i, D'.m.repr (φ x) i = ι (D.m.repr x i) := by
    intro x i
    induction D.m.mem_span x using Submodule.span_induction with
    | zero => simp
    | mem j hj =>
      obtain ⟨j, rfl⟩ := hj
      rw [hm, Module.Basis.repr_self, Module.Basis.repr_self]
      by_cases hij : i = j
      · subst hij; rw [Finsupp.single_eq_same, Finsupp.single_eq_same, map_one]
      · rw [Finsupp.single_eq_of_ne hij, Finsupp.single_eq_of_ne hij, map_zero]
    | add a b _ _ ha hb => simp [map_add, ha, hb]
    | smul r a _ ha => simp [hφ, ha]
  rw [form, form, ← hm, ← map_mul, h]

/-- **A form that is nondegenerate over an extension of every residue field is a perfect pairing.** -/
theorem bijective_formL_of_residue (l : L)
    (h : ∀ I : Ideal K, I.IsMaximal → ∃ (k : Type*) (_ : CommRing k) (_ : IsDomain k) (ι : K →+* k)
      (f : Module.End k (T l → k)), (∀ r ∈ I, ι r = 0) ∧ Function.Injective f ∧
        ∀ v t, f v t = ∑ s, ι (D.form l t s) * v s) :
    Function.Bijective (D.formL l) := by
  rw [← Module.End.isUnit_iff, LinearMap.isUnit_iff_isUnit_det]
  by_contra hd
  obtain ⟨I, hI, hdI⟩ := exists_max_ideal_of_mem_nonunits hd
  obtain ⟨k, _, _, ι, f, hι, hf, hfv⟩ := h I hI
  have h0 : LinearMap.det f = 0 := by
    have e : LinearMap.toMatrix' f = ι.mapMatrix (LinearMap.toMatrix' (D.formL l)) := by
      funext t s
      rw [RingHom.mapMatrix_apply]
      show LinearMap.toMatrix' f t s = ι (LinearMap.toMatrix' (D.formL l) t s)
      rw [LinearMap.toMatrix'_apply, LinearMap.toMatrix'_apply, hfv]
      simp [formL, Pi.single_apply, apply_ite ι]
    rw [← LinearMap.det_toMatrix', e, ← RingHom.map_det, LinearMap.det_toMatrix']
    exact hι _ hdI
  have h1 := LinearMap.bot_lt_ker_of_det_eq_zero h0
  rw [LinearMap.ker_eq_bot.2 hf] at h1
  exact lt_irrefl _ h1

end CellDatum
