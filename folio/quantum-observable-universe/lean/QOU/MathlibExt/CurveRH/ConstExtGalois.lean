import QOU.MathlibExt.CurveRH.ConstantDescent
import Mathlib.FieldTheory.Galois.Basic

/-!
# A Galois tower after extending the constants

`F` is a function field over `k`, `K / k` is separable algebraic, and `F' = K ⊗ F` is a field.

* `ConstExt.span_basis_of_isPushout`, `ConstExt.finrank_le_of_isPushout`: for commutative rings,
  a basis of `F` over `A` spans `K ⊗ F` over `B`, so the degree does not go up.
* `ConstExt.tower_of_isLocalization`: for commutative rings, `B → F' → E'` is a tower over a
  localization `B` of `K[X]` as soon as the two maps agree on `K` and on `X`.
* `ConstExt.isGalois`: if `F / k(x)` is Galois, so is `F' / K(x)`.
* `ConstExt.finrank_le`: `[F' : K(x)] ≤ [F : k(x)]`.
* `exists_rational_place`: `F'` has a rational place once `[K : k]` is divisible by the degree of
  some place of `F`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial RiemannRoch

namespace ConstExt

section span

variable {F F' : Type*} [CommRing F] [CommRing F'] [Algebra F F']
variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A F] [Algebra B F']

/-- A basis of `F` over `A` spans `K ⊗ F` over `B`. -/
theorem span_basis_of_isPushout (k K : Type*) [CommRing k] [CommRing K] [Algebra k F]
    [Algebra k K] [Algebra k F'] [Algebra K F'] [IsScalarTower k F F'] [IsScalarTower k K F']
    [Algebra.IsPushout k K F F'] [Algebra K B] [IsScalarTower K B F'] (φ : A →+* B)
    (hφ : ∀ a, algebraMap B F' (φ a) = algebraMap F F' (algebraMap A F a))
    {ι : Type*} [Fintype ι] (b : Module.Basis ι A F) :
    Submodule.span B (Set.range fun i => algebraMap F F' (b i)) = ⊤ := by
  rw [eq_top_iff]
  rintro y -
  refine (‹Algebra.IsPushout k K F F'›.out).inductionOn y _ (zero_mem _) (fun f => ?_)
    (fun c y hy => ?_) fun _ _ h h' => add_mem h h'
  · change algebraMap F F' f ∈ _
    rw [← b.sum_repr f, map_sum]
    refine sum_mem fun i _ => ?_
    rw [Algebra.smul_def, map_mul, ← hφ, ← Algebra.smul_def]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  · rw [algebra_compatible_smul B c y]
    exact Submodule.smul_mem _ _ hy

/-- **Extending the constants does not raise the degree.** -/
theorem finrank_le_of_isPushout (k K : Type*) [CommRing k] [CommRing K] [Algebra k F]
    [Algebra k K] [Algebra k F'] [Algebra K F'] [IsScalarTower k F F'] [IsScalarTower k K F']
    [Algebra.IsPushout k K F F'] [Algebra K B] [IsScalarTower K B F'] (φ : A →+* B)
    (hφ : ∀ a, algebraMap B F' (φ a) = algebraMap F F' (algebraMap A F a))
    [Nontrivial A] [Nontrivial B] [Module.Free A F] [Module.Finite A F] :
    Module.finrank B F' ≤ Module.finrank A F := by
  have h := finrank_range_le_card (R := B)
    fun i => algebraMap F F' (Module.finBasis A F i)
  rwa [Set.finrank, span_basis_of_isPushout k K φ hφ, finrank_top, Fintype.card_fin] at h

end span

/-- The tower `B → F' → E'` over a localization `B` of `K[X]`. -/
theorem tower_of_isLocalization {K B F' E' : Type*} [CommRing K] [CommRing B] [CommRing F']
    [CommRing E'] [Algebra K[X] B] (M : Submonoid K[X]) [IsLocalization M B]
    [Algebra K F'] [Algebra K[X] F'] [Algebra B F'] [IsScalarTower K[X] B F']
    [IsScalarTower K K[X] F'] [Algebra K E'] [Algebra K[X] E'] [Algebra B E']
    [IsScalarTower K[X] B E'] [IsScalarTower K K[X] E'] [Algebra F' E'] [IsScalarTower K F' E']
    (hX : algebraMap F' E' (algebraMap K[X] F' X) = algebraMap K[X] E' X) :
    IsScalarTower B F' E' := by
  have h : (algebraMap F' E').comp (algebraMap B F') = algebraMap B E' := by
    refine IsLocalization.ringHom_ext M (ringHom_ext (fun a => ?_) ?_)
    · simp only [RingHom.comp_apply, ← IsScalarTower.algebraMap_apply K[X] B]
      rw [← algebraMap_eq, ← IsScalarTower.algebraMap_apply K K[X] F',
        ← IsScalarTower.algebraMap_apply K K[X] E', ← IsScalarTower.algebraMap_apply K F' E']
    · simpa only [RingHom.comp_apply, ← IsScalarTower.algebraMap_apply K[X] B] using hX
  exact IsScalarTower.of_algebraMap_eq fun c => (RingHom.congr_fun h c).symm

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F]
variable {K : Type*} [Field K] [Algebra k K]
variable {F' : Type*} [Field F'] [Algebra k F'] [Algebra F F'] [Algebra K F']
  [IsScalarTower k F F'] [IsScalarTower k K F'] [Algebra.IsPushout k K F F']
  [Algebra K[X] F'] [Algebra (RatFunc K) F'] [IsScalarTower K[X] (RatFunc K) F']
  [IsScalarTower K K[X] F'] [IsScalarTower K (RatFunc K) F']

section

variable (hX : algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X))
include hX

/-- **Extending the constants does not raise the degree over `k(x)`.** -/
theorem finrank_le [FiniteDimensional (RatFunc k) F] :
    Module.finrank (RatFunc K) F' ≤ Module.finrank (RatFunc k) F :=
  finrank_le_of_isPushout k K (mapConst k K) (algebraMap_mapConst hX)

/-- **Extending the constants of a Galois extension of `k(x)`** gives a Galois extension of
`K(x)`. -/
theorem isGalois [FiniteDimensional (RatFunc k) F] [IsGalois (RatFunc k) F] :
    IsGalois (RatFunc K) F' := by
  obtain ⟨p, hp, hs⟩ := IsGalois.is_separable_splitting_field (RatFunc k) F
  have hcomp : (algebraMap (RatFunc K) F').comp (mapConst k K) =
      (algebraMap F F').comp (algebraMap (RatFunc k) F) :=
    RingHom.ext fun c => algebraMap_mapConst hX c
  letI : Algebra (RatFunc k) F' := ((algebraMap F F').comp (algebraMap (RatFunc k) F)).toAlgebra
  haveI : IsScalarTower (RatFunc k) F F' := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : (p.map (mapConst k K)).IsSplittingField (RatFunc K) F' := by
    refine ⟨?_, ?_⟩
    · rw [splits_map_iff, hcomp]
      exact splits_comp_of_splits _ _ hs.splits'
    · set A := Algebra.adjoin (RatFunc K) ((p.map (mapConst k K)).rootSet F') with hA
      rw [eq_top_iff]
      -- the image of `F` lies in `A`
      let B : Subalgebra (RatFunc k) F :=
        { A.toSubsemiring.comap (algebraMap F F') with
          algebraMap_mem' := fun c => by
            change algebraMap F F' (algebraMap (RatFunc k) F c) ∈ A
            rw [← algebraMap_mapConst hX]
            exact A.algebraMap_mem _ }
      have hB : B = ⊤ := by
        rw [eq_top_iff, ← hs.adjoin_rootSet', Algebra.adjoin_le_iff]
        intro z hz
        change algebraMap F F' z ∈ A
        refine Algebra.subset_adjoin ?_
        have hp0 : p ≠ 0 := hp.ne_zero
        rw [mem_rootSet] at hz ⊢
        refine ⟨(Polynomial.map_ne_zero_iff (mapConst k K).injective).2 hp0, ?_⟩
        rw [aeval_def, eval₂_map, hcomp, ← hom_eval₂, ← aeval_def, hz.2, map_zero]
      rintro y -
      refine (‹Algebra.IsPushout k K F F'›.out).inductionOn y _ (zero_mem _) (fun f => ?_)
        (fun c y hy => ?_) fun _ _ h h' => add_mem h h'
      · have : f ∈ B := hB ▸ Algebra.mem_top
        exact this
      · rw [algebra_compatible_smul (RatFunc K) c y]
        exact A.smul_mem hy _
  exact IsGalois.of_separable_splitting_field (p := p.map (mapConst k K)) hp.map

end

end ConstExt

namespace RiemannRoch

variable {k : Type*} [Field k] [Finite k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable {K : Type*} [Field K] [Algebra k K] [FiniteDimensional k K]
variable {F' : Type*} [Field F'] [Algebra k F'] [Algebra F F'] [Algebra K F']
  [IsScalarTower k F F'] [IsScalarTower k K F'] [Algebra.IsPushout k K F F']
  [Algebra K[X] F'] [Algebra (RatFunc K) F'] [IsScalarTower K[X] (RatFunc K) F']
  [IsScalarTower K K[X] F'] [IsScalarTower K (RatFunc K) F']
  [FiniteDimensional (RatFunc K) F'] [Algebra.IsSeparable (RatFunc K) F']

/-- A place of degree `d ∣ [K : k]` splits completely in `K ⊗ F`. -/
theorem exists_rational_place
    (hX : algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X))
    (v : HeightOneSpectrum (chart₁ k F)) (hv : primeDeg k v ∣ Module.finrank k K) :
    ∃ w : HeightOneSpectrum (chart₁ K F'), primeDeg K w = 1 := by
  haveI : Algebra.IsSeparable k K := inferInstance
  have hpos : 0 < primeDeg k v := placeDeg_pos k (Sum.inl v : Place (chart₁ k F) (chart₂ k F))
  have h := ConstExt.ncard_places₁ hX v
  rw [Nat.gcd_eq_left hv] at h
  obtain ⟨w, hw⟩ := Set.nonempty_of_ncard_ne_zero (h.trans_ne hpos.ne')
  exact ⟨w, by rw [ConstExt.primeDeg_place₁ hX hw, Nat.gcd_eq_left hv, Nat.div_self hpos]⟩

end RiemannRoch
