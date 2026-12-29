import QOU.Core.QFaithfulObservableUniverseWitness
import QOU.Core.FlavouredQuantumObservableUniverse

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# QOU.FlavouredWitness — an instance of the flavoured quantum observable universe

The colour fundamental `W` is built the way `V` is built in `QOU.QFaithfulWitness`: as a weight
object of the Cartan-torus ribbon category `CartanCat R u`, now on the colour plane of the weight
lattice `(ℤ × ℤ) × (ℤ × ℤ)` (the second plane carries the `A₂` Cartan form).

* `W` has weights `w₀ = (1, 0)`, `w₁ = (0, 1)`, `w₂ = (-1, -1)` on the colour plane: each has
  self-pairing `2`, distinct ones pair to `-1`, and they sum to zero.
* `Λ³W` is the unit object; `π₃ : (W ⊗ W) ⊗ W → 𝟙` is the cross product `W ⊗ W → W*`
  followed by the evaluation `W* ⊗ W → 𝟙` (the determinant of three colour vectors).
* `θ_W = q² • 𝟙`, each adjacent crossing acts on `Λ³W` by `c = -q⁻¹`, and `c² θ_W = 1`.
* `Hom(𝟙, W ⊗ W) = 0`: no two colour weights sum to zero.

So the flavoured axioms have a model in which `V`, `A` and `W` live in one category.
-/

universe w

namespace QOU.FlavouredWitness

open CategoryTheory MonoidalCategory
open QOU.QFaithfulWitness

/-! ### The instance -/

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst
  QuantumUniverse.braidedInst QuantumUniverse.balancedInst

/-- `1 + q⁻¹` is a unit when `q - q⁻¹` is: `q - q⁻¹ = (1 + q⁻¹)(q - 1)`. -/
lemma one_add_qinv_isUnit {R : Type w} [CommRing R] (q qinv : R) (hq : q * qinv = 1)
    (hcasimir : IsUnit (q - qinv)) : IsUnit (1 + qinv) := by
  have h : q - qinv = (1 + qinv) * (q - 1) := by linear_combination -hq
  rw [h] at hcasimir
  exact isUnit_of_mul_isUnit_left hcasimir

/-- **An instance of the flavoured quantum observable universe.**  The aether part is
`qFaithfulQOU`; the colour fundamental `W` sits on the `A₂` colour plane of the same
`CartanCat R u`, with `Λ³W = 𝟙`, `θ_W = q²`, crossing scalar `c = -q⁻¹`. -/
noncomputable def flavouredQOU (R : Type w) [CommRing R] [IsNoetherianRing R] (q qinv : R)
    (hq : q * qinv = 1) (hcasimir : IsUnit (q - qinv)) (hsix : IsUnit (6 : R))
    (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    QOU.FlavouredQuantumObservableUniverse.{w + 1, w} R :=
  let u : Rˣ := ⟨q, qinv, hq, mul_comm q qinv ▸ hq⟩
  { toQuantumObservableUniverse := qFaithfulQOU R q qinv hq hcasimir hsix hgeneric
    flavourObj := objW u
    exteriorCube := 𝟙_ (CartanCat R u)
    exteriorCubeProj := piC u
    exteriorCube_epi := piC_epi u
    flavourVolumeIso := Iso.refl _
    flavour_not_selfDual := unit_to_WW_subsingleton u
    flavourTwistScalar := q ^ 2
    twist_flavour := by
      rw [twist_objW]; congr 1
    flavourBraidScalar := -qinv
    exteriorCube_antisym₁ := piC_antisym₁ u
    exteriorCube_antisym₂ := piC_antisym₂ u
    flavourBraid_regular := by
      intro f hf
      obtain ⟨v, hv⟩ := one_add_qinv_isUnit q qinv hq hcasimir
      have h2 : (1 - -qinv) = (v : R) := by rw [hv]; ring
      rw [h2] at hf
      have h3 := congrArg (fun g => ((v⁻¹ : Rˣ) : R) • g) hf
      simpa [smul_smul] using h3 }

end QOU.FlavouredWitness
