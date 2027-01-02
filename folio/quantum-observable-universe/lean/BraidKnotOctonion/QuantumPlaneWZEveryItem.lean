import BraidKnotOctonion.QuantumPlaneWZCalculusEnd

/-!
# The Wess–Zumino derivatives `q`-commute, and the `ε`-Laplacian is zero

`wz_eps_every_item` states both sentences of `prop:wz-eps-laplacian-vanishes` for the derivatives
`∂_u`, `∂_v` of the quantum plane `O_q` over any commutative ring in which `q` is a unit.

-- Ref: [wess-zumino1991] Wess & Zumino, *Covariant differential calculus on the quantum hyperplane*
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.QuantumPlaneWZ

open QOU.QuantumGroup.QuantumPlaneFrobenius QOU.QuantumGroup.CovariantQLaplacian
open QOU.QuantumGroup.QuantumPlaneCovariant

variable {R : Type*} [CommRing R]

/-- **`prop:wz-eps-laplacian-vanishes`.** `∂_v ∂_u = q ∂_u ∂_v`, so `∂_u ∂_v - q⁻¹ ∂_v ∂_u = 0`. -/
theorem wz_eps_every_item (q : Rˣ) :
    (∀ x : QPlane R (q : R), dv (q : R) (du (q : R) x) = (q : R) • du (q : R) (dv (q : R) x)) ∧
    ∀ x : QPlane R (q : R),
      du (q : R) (dv (q : R) x) - (↑q⁻¹ : R) • dv (q : R) (du (q : R) x) = 0 := by
  refine ⟨fun x => dv_du x, fun x => ?_⟩
  rw [dv_du, smul_smul, Units.inv_mul, one_smul, sub_self]

end QOU.QuantumGroup.QuantumPlaneWZ
