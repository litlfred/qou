import QOU.MathlibExt.CurveRH.RationalPlace
import QOU.Transcendental.CurveRH.LocalZeta
import QOU.MathlibExt.FunctionFieldGenus.Rational

/-!
# The Riemann hypothesis for every function field over a finite field

`curveRH_of_oneField`: the lower bound over one finite field, for Galois towers with full field of
constants (`OneFieldLowerBound`), gives the Riemann hypothesis for every finite separable
extension of `k(x)`, `k` finite. The normal closure `E` of `F / k(x)` is Galois over `K₁(x)`,
where `K₁` is its field of constants, and contains `K₁ ⊗ F`.

`isWeilZeta_of_oneField`: hence the Weil datum in genus 4.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial TensorProduct

universe u v

namespace RiemannRoch

/-- A finite separable extension lies in a finite Galois extension. -/
theorem exists_galois_closure (K₀ : Type*) [Field K₀] (F : Type u) [Field F] [Algebra K₀ F]
    [FiniteDimensional K₀ F] [Algebra.IsSeparable K₀ F] :
    ∃ (E : Type u) (_ : Field E) (_ : Algebra K₀ E) (_ : Algebra F E) (_ : IsScalarTower K₀ F E)
      (_ : FiniteDimensional K₀ E), IsGalois K₀ E := by
  haveI : Algebra.IsSeparable K₀ (SeparableClosure F) := Algebra.IsSeparable.trans K₀ F _
  haveI : IsSepClosure K₀ (SeparableClosure F) := ⟨inferInstance, inferInstance⟩
  haveI : IsGalois K₀ (SeparableClosure F) := IsSepClosure.isGalois
  exact ⟨IntermediateField.normalClosure K₀ F (SeparableClosure F), inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, inferInstance⟩

variable {k : Type v} [Field k] [Finite k]
  {F : Type u} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- The case of a Galois extension `E` of `k(x)` containing `F`, with field of constants `K`. -/
theorem curveRH_of_galois_constants (H : OneFieldLowerBound.{u})
    (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    {E : Type u} [Field E] [Algebra k E] [Algebra k[X] E]
    [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
    [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
    [Algebra.IsSeparable (RatFunc k) E] [Algebra F E] [IsScalarTower (RatFunc k) F E]
    [hG : IsGalois (RatFunc k) E]
    {K : Type u} [Field K] [Algebra k K] [FiniteDimensional k K] [Algebra K E]
    [IsScalarTower k K E] (hK : ∀ f : E, IsAlgebraic K f → f ∈ Set.range (algebraMap K E)) :
    CurveRH k F := by
  haveI : Finite K := Module.finite_of_finite k
  haveI : IsScalarTower k F E := IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply k (RatFunc k) F,
      ← IsScalarTower.algebraMap_apply (RatFunc k) F E, ← IsScalarTower.algebraMap_apply]
  obtain ⟨_, _, _, _, _, _, _, hXE, hGE⟩ := exists_subconstants k E K
  haveI : IsGalois (RatFunc K) E := hGE hG
  letI : Algebra F (K ⊗[k] F) := Algebra.TensorProduct.rightAlgebra
  letI : Field (K ⊗[k] F) := (ConstExt.isField_tensor K hk).toField
  obtain ⟨_, _, _, _, _, _, _, hXF, -, -⟩ := ConstExt.exists_functionField k F K (K ⊗[k] F)
  let φ : K ⊗[k] F →ₐ[K] E := Algebra.TensorProduct.lift (Algebra.ofId K E)
    (IsScalarTower.toAlgHom k F E) fun _ _ => Commute.all _ _
  letI : Algebra (K ⊗[k] F) E := φ.toRingHom.toAlgebra
  haveI : IsScalarTower K (K ⊗[k] F) E :=
    IsScalarTower.of_algebraMap_eq fun c => (φ.commutes c).symm
  haveI : IsScalarTower (RatFunc K) (K ⊗[k] F) E := by
    refine ConstExt.tower_of_isLocalization (nonZeroDivisors K[X]) ?_
    have hX : algebraMap k[X] E X = algebraMap F E (algebraMap k[X] F X) := by
      rw [IsScalarTower.algebraMap_apply k[X] (RatFunc k) E,
        IsScalarTower.algebraMap_apply (RatFunc k) F E,
        ← IsScalarTower.algebraMap_apply k[X] (RatFunc k) F]
    rw [hXF, hXE, hX]
    change φ (1 ⊗ₜ algebraMap k[X] F X) = algebraMap F E (algebraMap k[X] F X)
    simp [φ]
  exact curveRH_of_constExt hXF hk (curveRH_of_galois H (E := E) hK)

/-- `k` algebraically closed in `F`. -/
theorem curveRH_of_oneField_closed (H : OneFieldLowerBound.{u})
    (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) : CurveRH k F := by
  obtain ⟨E, _, _, _, _, _, _⟩ := exists_galois_closure (RatFunc k) F
  letI : Algebra k E := ((algebraMap (RatFunc k) E).comp (algebraMap k (RatFunc k))).toAlgebra
  letI : Algebra k[X] E :=
    ((algebraMap (RatFunc k) E).comp (algebraMap k[X] (RatFunc k))).toAlgebra
  haveI : IsScalarTower k (RatFunc k) E := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : IsScalarTower k[X] (RatFunc k) E := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : IsScalarTower k k[X] E := IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply k[X] (RatFunc k) E,
      ← IsScalarTower.algebraMap_apply k k[X] (RatFunc k)]; rfl
  haveI := finiteDimensional_L_zero k E
  haveI : FiniteDimensional k (algebraicClosure k E) := (constEquiv k E).symm.finiteDimensional
  exact curveRH_of_galois_constants H hk (E := E) (K := algebraicClosure k E) fun f hf =>
    ⟨⟨f, mem_algebraicClosure_iff.2 (hf.restrictScalars k)⟩, rfl⟩

/-- `K` is the field of constants of `F`. -/
theorem curveRH_of_oneField_constants (H : OneFieldLowerBound.{u}) {K : Type*} [Field K]
    [Algebra k K] [FiniteDimensional k K] [Algebra K F] [IsScalarTower k K F]
    (hK : ∀ f : F, IsAlgebraic K f → f ∈ Set.range (algebraMap K F)) : CurveRH k F := by
  haveI : Finite K := Module.finite_of_finite k
  obtain ⟨_, _, _, _, _, _, _, hX, -⟩ := exists_subconstants k F K
  exact curveRH_of_subconstants hX hK (curveRH_of_oneField_closed H hK)

/-- **The Riemann hypothesis for every function field over a finite field**, from the lower bound
over one field. -/
theorem curveRH_of_oneField (H : OneFieldLowerBound.{u}) : CurveRH k F := by
  haveI := finiteDimensional_L_zero k F
  haveI : FiniteDimensional k (algebraicClosure k F) := (constEquiv k F).symm.finiteDimensional
  exact curveRH_of_oneField_constants H (K := algebraicClosure k F) fun f hf =>
    ⟨⟨f, mem_algebraicClosure_iff.2 (hf.restrictScalars k)⟩, rfl⟩

/-- **The Weil datum in genus 4**, from the lower bound over one field. -/
theorem isWeilZeta_of_oneField (H : OneFieldLowerBound.{u})
    {Z : QOU.AlgebraicSubstrate.LocalQZetaFunction} (hZ : IsZetaOf k F Z) :
    QOU.AlgebraicSubstrate.IsWeilZeta Z :=
  hZ.isWeilZeta (curveRH_of_oneField H)

end RiemannRoch
