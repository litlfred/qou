import Mathlib.Algebra.Group.Submonoid.Units
import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
import Mathlib.LinearAlgebra.StdBasis

/-!
# Endomorphisms of `K ^ κ` that preserve `R ^ κ`

Let `R → K` be an injective homomorphism of commutative rings. The `K`-linear endomorphisms of
`K ^ κ` that map vectors with coordinates in `R` to such vectors are the endomorphisms of `R ^ κ`
(`IntegralEnd.mulEquiv`), and the units of this monoid are the group `GL(R ^ κ)`
(`IntegralEnd.unitsEquiv`).
-/

namespace IntegralEnd

variable (R K κ : Type*) [CommRing R] [CommRing K] [Algebra R K]

/-- The inclusion of `R ^ κ` in `K ^ κ`. -/
def incl : (κ → R) →ₗ[R] κ → K := (Algebra.linearMap R K).compLeft κ

/-- The endomorphisms of `K ^ κ` that preserve the vectors with coordinates in `R`. -/
def integral : Submonoid ((κ → K) →ₗ[K] κ → K) where
  carrier := {x | ∀ v : κ → R, ∃ w : κ → R, x (incl R K κ v) = incl R K κ w}
  one_mem' v := ⟨v, rfl⟩
  mul_mem' {x y} hx hy v := by
    obtain ⟨w, hw⟩ := hy v
    obtain ⟨u, hu⟩ := hx w
    exact ⟨u, by rw [Module.End.mul_apply, hw, hu]⟩

variable {R K κ}
variable (h : Function.Injective (algebraMap R K))

include h in
theorem incl_injective : Function.Injective (incl R K κ) := fun _ _ hv =>
  funext fun i => h (congrFun hv i)

/-- The endomorphism of `R ^ κ` given by an endomorphism of `K ^ κ` that preserves it. -/
noncomputable def restrict : integral R K κ →* Module.End R (κ → R) where
  toFun x := (LinearEquiv.ofInjective _ (incl_injective h)).symm.toLinearMap ∘ₗ
    LinearMap.codRestrict (LinearMap.range (incl R K κ)) (x.1.restrictScalars R ∘ₗ incl R K κ)
      fun v => (x.2 v).imp fun _ hw => hw.symm
  map_one' := LinearMap.ext fun v => (LinearEquiv.symm_apply_eq _).2 (Subtype.ext rfl)
  map_mul' x y := LinearMap.ext fun v => (LinearEquiv.symm_apply_eq _).2 <| Subtype.ext <| by
    have key (x : integral R K κ) (v : κ → R) : incl R K κ
        ((LinearEquiv.ofInjective _ (incl_injective h)).symm
          ⟨x.1 (incl R K κ v), (x.2 v).imp fun _ hw => hw.symm⟩) = x.1 (incl R K κ v) :=
      congrArg Subtype.val ((LinearEquiv.ofInjective _ (incl_injective h)).apply_symm_apply _)
    exact ((key x _).trans (congrArg x.1 (key y v))).symm

theorem incl_restrict (x : integral R K κ) (v : κ → R) :
    incl R K κ (restrict h x v) = x.1 (incl R K κ v) :=
  congrArg Subtype.val ((LinearEquiv.ofInjective _ (incl_injective h)).apply_symm_apply _)

variable [Fintype κ] [DecidableEq κ]

theorem incl_basis (i : κ) : incl R K κ (Pi.basisFun R κ i) = Pi.basisFun K κ i := by
  rw [Pi.basisFun_apply, Pi.basisFun_apply]
  refine funext fun j => ?_
  rcases eq_or_ne j i with rfl | hj
  · simp [incl]
  · simp [incl, hj]

theorem restrict_bijective : Function.Bijective (restrict (κ := κ) h) := by
  refine ⟨fun x y hxy => Subtype.ext ((Pi.basisFun K κ).ext fun i => ?_), fun f => ?_⟩
  · rw [← incl_basis (R := R), ← incl_restrict h, hxy, incl_restrict h]
  · let x : (κ → K) →ₗ[K] κ → K :=
      (Pi.basisFun K κ).constr K fun i => incl R K κ (f (Pi.basisFun R κ i))
    have hx : x.restrictScalars R ∘ₗ incl R K κ = incl R K κ ∘ₗ f :=
      (Pi.basisFun R κ).ext fun i => by
        change x (incl R K κ (Pi.basisFun R κ i)) = _
        rw [incl_basis]
        exact (Pi.basisFun K κ).constr_basis K _ i
    refine ⟨⟨x, fun v => ⟨f v, LinearMap.congr_fun hx v⟩⟩, LinearMap.ext fun v => ?_⟩
    exact incl_injective h ((incl_restrict h _ v).trans (LinearMap.congr_fun hx v))

/-- The endomorphisms of `K ^ κ` that preserve `R ^ κ` are the endomorphisms of `R ^ κ`. -/
noncomputable def mulEquiv : integral R K κ ≃* Module.End R (κ → R) :=
  MulEquiv.ofBijective (restrict h) (restrict_bijective h)

/-- The automorphisms of `K ^ κ` that preserve `R ^ κ`, with their inverses, are those of
`R ^ κ`. -/
noncomputable def unitsEquiv :
    (integral R K κ).units ≃* LinearMap.GeneralLinearGroup R (κ → R) :=
  (integral R K κ).unitsEquivUnitsType.trans (Units.mapEquiv (mulEquiv h))

end IntegralEnd
