import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic.Module

namespace QOU.CategoricalQExtDerivUnique

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- `d_q = p•d + (1-p)•(π_V ∘ d)` with `p = q⁻¹`. -/
def dq (d πV : Module.End R M) (p : R) : Module.End R M := p • d + (1 - p) • (πV * d)

/-- `d_q` satisfies both component conditions when `π_V` is idempotent. -/
theorem dq_satisfies (d πV : Module.End R M) (hπ : πV * πV = πV) (p : R) :
    (1 - πV) * dq d πV p = p • ((1 - πV) * d) ∧ πV * dq d πV p = πV * d := by
  have h3 : πV * (πV * d) = πV * d := by rw [← mul_assoc, hπ]
  constructor
  · simp only [dq, mul_add, mul_smul_comm, sub_mul, one_mul, h3, sub_self, smul_zero, add_zero]
  · simp only [dq, mul_add, mul_smul_comm, h3]
    module

/-- Any `D` with the two component conditions equals `d_q`. -/
theorem eq_dq_of_components (d πV D : Module.End R M) (p : R)
    (hH : (1 - πV) * D = p • ((1 - πV) * d)) (hV : πV * D = πV * d) :
    D = dq d πV p := by
  have hD : D = (1 - πV) * D + πV * D := by rw [sub_mul, one_mul, sub_add_cancel]
  rw [hD, hH, hV, dq, sub_mul, one_mul]
  module

/-- **Uniqueness of the categorical q-exterior derivative.** With `π_V` idempotent,
`d_q` is the unique `D` with `π_H D = q⁻¹ π_H d` and `π_V D = π_V d`. -/
theorem categorical_q_ext_deriv_unique (d πV : Module.End R M) (hπ : πV * πV = πV) (q : Rˣ) :
    ∃! D : Module.End R M,
      (1 - πV) * D = (↑q⁻¹ : R) • ((1 - πV) * d) ∧ πV * D = πV * d :=
  ⟨dq d πV ↑q⁻¹, dq_satisfies d πV hπ _, fun D h => eq_dq_of_components d πV D _ h.1 h.2⟩

end QOU.CategoricalQExtDerivUnique
