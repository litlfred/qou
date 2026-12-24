import QOU.MathlibExt.ConstantField.Genus
import QOU.MathlibExt.ConstantField.Places

/-!
# Constant field extensions of a function field

`F` is a finite separable extension of `k(x)`, `K / k` is separable algebraic, `F' = K ⊗ F`.

* `isField_tensor`: `K ⊗ F` is a field when `k` is algebraically closed in `F`.
* `exists_functionField`: `F'` is a finite separable extension of `K(x)`, of the same genus as
  `F`, and `K` is algebraically closed in it when `k` is algebraically closed in `F`.
* `tensor_functionField`: the same for `K ⊗ F` itself, with nothing else assumed.
* `ncard_places₁`, `ncard_places₂`, `primeDeg_place₁`, `primeDeg_place₂`: for `k` finite and
  `[K : k] = r`, a place of degree `d` of either chart splits into `gcd(d, r)` places, each of
  degree `d / gcd(d, r)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial RiemannRoch IsDedekindDomain TensorProduct

namespace ConstExt

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F]
variable {K : Type*} [Field K] [Algebra k K]

section tensor

attribute [local instance] Algebra.TensorProduct.rightAlgebra

omit [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F]
  [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F] in
variable (K) in
/-- `K ⊗ F` is a field when `k` is algebraically closed in `F`. -/
theorem isField_tensor [Algebra.IsSeparable k K]
    (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) : IsField (K ⊗[k] F) :=
  isField K (K ⊗[k] F) hk

end tensor

variable [Algebra.IsSeparable k K]
variable {F' : Type*} [Field F'] [Algebra k F'] [Algebra F F'] [Algebra K F']
  [IsScalarTower k F F'] [IsScalarTower k K F'] [Algebra.IsPushout k K F F']

variable (k F K F') in
/-- **A constant field extension of a function field is a function field of the same genus**, and
its full constant field is the new one when the old one was full. -/
theorem exists_functionField [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F] :
    ∃ (_ : Algebra K[X] F') (_ : Algebra (RatFunc K) F') (_ : IsScalarTower K[X] (RatFunc K) F')
      (_ : IsScalarTower K K[X] F') (_ : IsScalarTower K (RatFunc K) F')
      (_ : FiniteDimensional (RatFunc K) F') (_ : Algebra.IsSeparable (RatFunc K) F'),
      algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X) ∧
      genus K F' = genus k F ∧
      ((∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) →
        ∀ f : F', IsAlgebraic K f → f ∈ Set.range (algebraMap K F')) := by
  letI i1 : Algebra K[X] F' := (aeval (algebraMap F F' (algebraMap k[X] F X))).toAlgebra
  haveI : FaithfulSMul K[X] F' := (faithfulSMul_iff_algebraMap_injective _ _).2
    (transcendental_iff_injective.1 (transcendental_x k F K F'))
  letI i2 : Algebra (RatFunc K) F' := RatFunc.liftAlgebra K F'
  haveI i3 : IsScalarTower K[X] (RatFunc K) F' := RatFunc.isScalarTower_liftAlgebra K F'
  haveI i4 : IsScalarTower K K[X] F' := IsScalarTower.of_algebraMap_eq fun c =>
    ((aeval (algebraMap F F' (algebraMap k[X] F X))).commutes c).symm
  haveI i5 : IsScalarTower K (RatFunc K) F' := IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply K K[X] F', IsScalarTower.algebraMap_apply K[X] (RatFunc K) F',
      ← IsScalarTower.algebraMap_apply K K[X] (RatFunc K)]
  have hX : algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X) := aeval_X _
  haveI i6 : FiniteDimensional (RatFunc K) F' := finiteDimensional hX
  haveI i7 : Algebra.IsSeparable (RatFunc K) F' := isSeparable hX
  exact ⟨i1, i2, i3, i4, i5, i6, i7, hX, genus_eq hX, fun hk => constants_closed K F' hk⟩

section tensorModel

attribute [local instance] Algebra.TensorProduct.rightAlgebra

variable (k F K) in
/-- **The tensor product itself**: if `k` is algebraically closed in the function field `F`, then
`K ⊗ F` is a field, finite and separable over `K(x)`, with `K` algebraically closed in it and with
the genus of `F`. -/
theorem tensor_functionField [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F]
    (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) :
    letI : Field (K ⊗[k] F) := (isField_tensor K hk).toField
    ∃ (_ : Algebra K[X] (K ⊗[k] F)) (_ : Algebra (RatFunc K) (K ⊗[k] F))
      (_ : IsScalarTower K[X] (RatFunc K) (K ⊗[k] F)) (_ : IsScalarTower K K[X] (K ⊗[k] F))
      (_ : IsScalarTower K (RatFunc K) (K ⊗[k] F))
      (_ : FiniteDimensional (RatFunc K) (K ⊗[k] F))
      (_ : Algebra.IsSeparable (RatFunc K) (K ⊗[k] F)),
      algebraMap K[X] (K ⊗[k] F) X = 1 ⊗ₜ algebraMap k[X] F X ∧
      genus K (K ⊗[k] F) = genus k F ∧
      ∀ f : K ⊗[k] F, IsAlgebraic K f → f ∈ Set.range (algebraMap K (K ⊗[k] F)) := by
  letI : Field (K ⊗[k] F) := (isField_tensor K hk).toField
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, hX, hg, hc⟩ := exists_functionField k F K (K ⊗[k] F)
  exact ⟨i1, i2, i3, i4, i5, i6, i7, hX, hg, hc hk⟩

end tensorModel

section places

variable [Algebra K[X] F'] [Algebra (RatFunc K) F'] [IsScalarTower K[X] (RatFunc K) F']
  [IsScalarTower K K[X] F'] [IsScalarTower K (RatFunc K) F']
variable (hX : algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X))
variable [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F]
  [FiniteDimensional (RatFunc K) F'] [Algebra.IsSeparable (RatFunc K) F']

/-- The inclusion of the affine charts. -/
noncomputable def chartMap₁ : chart₁ k F →+* chart₁ K F' :=
  ((algebraMap F F').comp (algebraMap (chart₁ k F) F)).codRestrict (integralClosure K[X] F')
    fun y => (isIntegral_poly_iff hX _).2 (Submodule.subset_span ⟨y, y.2, rfl⟩)

/-- The inclusion of the charts at infinity. -/
noncomputable def chartMap₂ : chart₂ k F →+* chart₂ K F' :=
  ((algebraMap F F').comp (algebraMap (chart₂ k F) F)).codRestrict
    (integralClosure (RatFunc.inftyRing K) F')
    fun y => (isIntegral_infty_iff hX _).2 (Submodule.subset_span ⟨y, y.2, rfl⟩)

/-- The affine chart as an algebra over that of the smaller function field. -/
noncomputable abbrev chartAlgebra₁ : Algebra (chart₁ k F) (chart₁ K F') := (chartMap₁ hX).toAlgebra

/-- The chart at infinity as an algebra over that of the smaller function field. -/
noncomputable abbrev chartAlgebra₂ : Algebra (chart₂ k F) (chart₂ K F') := (chartMap₂ hX).toAlgebra

/-- `k` acts on the affine chart through `K`. -/
noncomputable abbrev constAlgebra₁ : Algebra k (chart₁ K F') :=
  ((algebraMap K (chart₁ K F')).comp (algebraMap k K)).toAlgebra

/-- `k` acts on the chart at infinity through `K`. -/
noncomputable abbrev constAlgebra₂ : Algebra k (chart₂ K F') :=
  ((algebraMap K (chart₂ K F')).comp (algebraMap k K)).toAlgebra

theorem tower₁ : letI := constAlgebra₁ (k := k) (K := K) (F' := F'); letI := chartAlgebra₁ hX
    IsScalarTower k (chart₁ k F) (chart₁ K F') := by
  letI := constAlgebra₁ (k := k) (K := K) (F' := F'); letI := chartAlgebra₁ hX
  refine IsScalarTower.of_algebraMap_eq fun c => Subtype.ext ?_
  change algebraMap K F' (algebraMap k K c) = algebraMap F F' (algebraMap k F c)
  rw [← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply]

theorem tower₂ : letI := constAlgebra₂ (k := k) (K := K) (F' := F'); letI := chartAlgebra₂ hX
    IsScalarTower k (chart₂ k F) (chart₂ K F') := by
  letI := constAlgebra₂ (k := k) (K := K) (F' := F'); letI := chartAlgebra₂ hX
  refine IsScalarTower.of_algebraMap_eq fun c => Subtype.ext ?_
  change algebraMap K F' (algebraMap k K c) = algebraMap F F' (algebraMap k F c)
  rw [← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply]

/-- **The affine chart of `K ⊗ F` is `K ⊗` the affine chart of `F`.** -/
theorem isPushout₁ : letI := constAlgebra₁ (k := k) (K := K) (F' := F'); letI := chartAlgebra₁ hX
    haveI := tower₁ hX
    haveI : IsScalarTower k K (chart₁ K F') := IsScalarTower.of_algebraMap_eq fun _ => rfl
    Algebra.IsPushout k K (chart₁ k F) (chart₁ K F') := by
  letI := constAlgebra₁ (k := k) (K := K) (F' := F'); letI := chartAlgebra₁ hX
  haveI := tower₁ hX
  haveI : IsScalarTower k K (chart₁ K F') := IsScalarTower.of_algebraMap_eq fun _ => rfl
  refine isPushout_of_span k K (chart₁ k F) (chart₁ K F') F F' Subtype.val_injective
    Subtype.val_injective (fun _ => rfl) fun y => ?_
  refine Submodule.span_mono (Set.image_mono ?_) ((isIntegral_poly_iff hX _).1 y.2)
  exact fun f hf => ⟨⟨f, hf⟩, rfl⟩

/-- **The chart at infinity of `K ⊗ F` is `K ⊗` the chart at infinity of `F`.** -/
theorem isPushout₂ : letI := constAlgebra₂ (k := k) (K := K) (F' := F'); letI := chartAlgebra₂ hX
    haveI := tower₂ hX
    haveI : IsScalarTower k K (chart₂ K F') := IsScalarTower.of_algebraMap_eq fun _ => rfl
    Algebra.IsPushout k K (chart₂ k F) (chart₂ K F') := by
  letI := constAlgebra₂ (k := k) (K := K) (F' := F'); letI := chartAlgebra₂ hX
  haveI := tower₂ hX
  haveI : IsScalarTower k K (chart₂ K F') := IsScalarTower.of_algebraMap_eq fun _ => rfl
  refine isPushout_of_span k K (chart₂ k F) (chart₂ K F') F F' Subtype.val_injective
    Subtype.val_injective (fun _ => rfl) fun y => ?_
  refine Submodule.span_mono (Set.image_mono ?_) ((isIntegral_infty_iff hX _).1 y.2)
  exact fun f hf => ⟨⟨f, hf⟩, rfl⟩

/-- Every affine place of `K ⊗ F` lies over exactly one affine place of `F`. -/
theorem existsUnique_below₁ (w : HeightOneSpectrum (chart₁ K F')) :
    ∃! v : HeightOneSpectrum (chart₁ k F), w.asIdeal.comap (chartMap₁ hX) = v.asIdeal := by
  letI := constAlgebra₁ (k := k) (K := K) (F' := F'); letI := chartAlgebra₁ hX
  haveI := tower₁ hX
  haveI : IsScalarTower k K (chart₁ K F') := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI := isPushout₁ hX
  obtain ⟨v, hv, hu⟩ := exists_place_below k K (R := chart₁ k F) (chart₁ K F') w
  exact ⟨v, hv.over.symm, fun v' h => hu v' ⟨h.symm⟩⟩

/-- Every place at infinity of `K ⊗ F` lies over exactly one place at infinity of `F`. -/
theorem existsUnique_below₂ (w : HeightOneSpectrum (chart₂ K F')) :
    ∃! v : HeightOneSpectrum (chart₂ k F), w.asIdeal.comap (chartMap₂ hX) = v.asIdeal := by
  letI := constAlgebra₂ (k := k) (K := K) (F' := F'); letI := chartAlgebra₂ hX
  haveI := tower₂ hX
  haveI : IsScalarTower k K (chart₂ K F') := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI := isPushout₂ hX
  obtain ⟨v, hv, hu⟩ := exists_place_below k K (R := chart₂ k F) (chart₂ K F') w
  exact ⟨v, hv.over.symm, fun v' h => hu v' ⟨h.symm⟩⟩

variable [Finite k] [FiniteDimensional k K]

/-- **An affine place of degree `d` splits into `gcd(d, r)` places.** -/
theorem ncard_places₁ (v : HeightOneSpectrum (chart₁ k F)) :
    {w : HeightOneSpectrum (chart₁ K F') | w.asIdeal.comap (chartMap₁ hX) = v.asIdeal}.ncard =
      (primeDeg k v).gcd (Module.finrank k K) := by
  letI := constAlgebra₁ (k := k) (K := K) (F' := F'); letI := chartAlgebra₁ hX
  haveI := tower₁ hX
  haveI : IsScalarTower k K (chart₁ K F') := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI := isPushout₁ hX
  rw [← ncard_places k K (chart₁ K F') v]
  congr 1; ext w; exact ⟨fun h => ⟨h.symm⟩, fun h => h.over.symm⟩

/-- **A place at infinity of degree `d` splits into `gcd(d, r)` places.** -/
theorem ncard_places₂ (v : HeightOneSpectrum (chart₂ k F)) :
    {w : HeightOneSpectrum (chart₂ K F') | w.asIdeal.comap (chartMap₂ hX) = v.asIdeal}.ncard =
      (primeDeg k v).gcd (Module.finrank k K) := by
  letI := constAlgebra₂ (k := k) (K := K) (F' := F'); letI := chartAlgebra₂ hX
  haveI := tower₂ hX
  haveI : IsScalarTower k K (chart₂ K F') := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI := isPushout₂ hX
  rw [← ncard_places k K (chart₂ K F') v]
  congr 1; ext w; exact ⟨fun h => ⟨h.symm⟩, fun h => h.over.symm⟩

/-- **The places over an affine place of degree `d` have degree `d / gcd(d, r)`.** -/
theorem primeDeg_place₁ {v : HeightOneSpectrum (chart₁ k F)} {w : HeightOneSpectrum (chart₁ K F')}
    (hw : w.asIdeal.comap (chartMap₁ hX) = v.asIdeal) :
    primeDeg K w = primeDeg k v / (primeDeg k v).gcd (Module.finrank k K) := by
  letI := constAlgebra₁ (k := k) (K := K) (F' := F'); letI := chartAlgebra₁ hX
  haveI := tower₁ hX
  haveI : IsScalarTower k K (chart₁ K F') := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI := isPushout₁ hX
  exact primeDeg_of_liesOver k K (chart₁ K F') v ⟨hw.symm⟩

/-- **The places over a place at infinity of degree `d` have degree `d / gcd(d, r)`.** -/
theorem primeDeg_place₂ {v : HeightOneSpectrum (chart₂ k F)} {w : HeightOneSpectrum (chart₂ K F')}
    (hw : w.asIdeal.comap (chartMap₂ hX) = v.asIdeal) :
    primeDeg K w = primeDeg k v / (primeDeg k v).gcd (Module.finrank k K) := by
  letI := constAlgebra₂ (k := k) (K := K) (F' := F'); letI := chartAlgebra₂ hX
  haveI := tower₂ hX
  haveI : IsScalarTower k K (chart₂ K F') := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI := isPushout₂ hX
  exact primeDeg_of_liesOver k K (chart₂ K F') v ⟨hw.symm⟩

end places

end ConstExt
