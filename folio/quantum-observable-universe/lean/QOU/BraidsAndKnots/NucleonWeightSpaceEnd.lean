import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic

/-!
# The nucleon weight-space braid generators as endomorphisms of `K³`

Level-2 Jimbo braiding on `(C²)^{⊗3}`, `h = q − q⁻¹`. The weight spaces `(2,1)` (basis
`e₁e₁e₂, e₁e₂e₁, e₂e₁e₁`) and `(1,2)` (basis `e₁e₂e₂, e₂e₁e₂, e₂e₂e₁`) are preserved by
`σ₁ = Ř ⊗ 1` and `σ₂ = 1 ⊗ Ř`. On `K³ = Fin 3 → K` two operators occur:

* `R₁ v = (q v₀, v₂, v₁ + h v₂)`, the crossing that fixes the first basis vector up to `q`;
* `R₂ v = (v₁, v₀ + h v₁, q v₂)`, the crossing that fixes the last one.

On `(2,1)`, `σ₁ ↦ R₁` and `σ₂ ↦ R₂`; on `(1,2)` the roles swap, `σ₁ ↦ R₂` and `σ₂ ↦ R₁`.
`R₁Inv`, `R₂Inv` are the two-sided inverses. The coordinate arrays `A₁, A₂, B₁, B₂` of
`NucleonWeightSpaceTraces` and their inverses in `NucleonWeightSpaceTwoTerm` are these
operators in the standard basis (`NucleonWeightSpaceTwoTerm.toLin'_A₁` and its siblings).

Ring-first: `K` any commutative ring, `q : Kˣ`. No measured value.
-/

namespace QOU.BraidsAndKnots.NucleonWeightSpaceEnd

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "π" => LinearMap.proj (R := K) (φ := fun _ : Fin 3 => K)

/-- `R₁ v = (q v₀, v₂, v₁ + (q − q⁻¹) v₂)`. -/
def R₁ : Module.End K (Fin 3 → K) :=
  LinearMap.pi ![(q : K) • π 0, π 2, π 1 + ((q : K) - ↑q⁻¹) • π 2]
/-- `R₂ v = (v₁, v₀ + (q − q⁻¹) v₁, q v₂)`. -/
def R₂ : Module.End K (Fin 3 → K) :=
  LinearMap.pi ![π 1, π 0 + ((q : K) - ↑q⁻¹) • π 1, (q : K) • π 2]
/-- `R₁⁻¹ v = (q⁻¹ v₀, v₂ − (q − q⁻¹) v₁, v₁)`. -/
def R₁Inv : Module.End K (Fin 3 → K) :=
  LinearMap.pi ![(↑q⁻¹ : K) • π 0, π 2 - ((q : K) - ↑q⁻¹) • π 1, π 1]
/-- `R₂⁻¹ v = (v₁ − (q − q⁻¹) v₀, v₀, q⁻¹ v₂)`. -/
def R₂Inv : Module.End K (Fin 3 → K) :=
  LinearMap.pi ![π 1 - ((q : K) - ↑q⁻¹) • π 0, π 0, (↑q⁻¹ : K) • π 2]

/-- Coordinate evaluation of an endomorphism identity on `Fin 3 → K`. -/
macro "end_eval" : tactic => `(tactic|
  (refine LinearMap.ext fun v => funext fun a => ?_; fin_cases a))

theorem R₁_mul_R₁Inv : R₁ q * R₁Inv q = 1 := by
  have h := q.mul_inv
  end_eval <;> simp [R₁, R₁Inv] <;> grind

theorem R₁Inv_mul_R₁ : R₁Inv q * R₁ q = 1 := by
  have h := q.mul_inv
  end_eval <;> simp [R₁, R₁Inv] <;> grind

theorem R₂_mul_R₂Inv : R₂ q * R₂Inv q = 1 := by
  have h := q.mul_inv
  end_eval <;> simp [R₂, R₂Inv] <;> grind

theorem R₂Inv_mul_R₂ : R₂Inv q * R₂ q = 1 := by
  have h := q.mul_inv
  end_eval <;> simp [R₂, R₂Inv] <;> grind

/-- The braid relation `R₁ R₂ R₁ = R₂ R₁ R₂`. -/
theorem braid : R₁ q * R₂ q * R₁ q = R₂ q * R₁ q * R₂ q := by
  have h := q.mul_inv
  end_eval <;> simp [R₁, R₂] <;> grind

/-- The Hecke relation `(R₁ − q)(R₁ + q⁻¹) = 0`. -/
theorem hecke₁ : (R₁ q - (q : K) • 1) * (R₁ q + (↑q⁻¹ : K) • 1) = 0 := by
  have h := q.mul_inv
  end_eval <;> simp [R₁] <;> grind

theorem hecke₂ : (R₂ q - (q : K) • 1) * (R₂ q + (↑q⁻¹ : K) • 1) = 0 := by
  have h := q.mul_inv
  end_eval <;> simp [R₂] <;> grind

/-- The Borromean operator `(σ₁ σ₂⁻¹)³` on the proton `(2,1)` weight space. -/
def borromeanP : Module.End K (Fin 3 → K) :=
  R₁ q * R₂Inv q * (R₁ q * R₂Inv q) * (R₁ q * R₂Inv q)
/-- The Borromean operator `(σ₁ σ₂⁻¹)³` on the neutron `(1,2)` weight space. -/
def borromeanN : Module.End K (Fin 3 → K) :=
  R₂ q * R₁Inv q * (R₂ q * R₁Inv q) * (R₂ q * R₁Inv q)

end QOU.BraidsAndKnots.NucleonWeightSpaceEnd
