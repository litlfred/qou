import CompactQuantumMetrics.FourDCalculus.Frame

set_option autoImplicit false

namespace QOU.FourDCalculus

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

set_option maxHeartbeats 3200000 in
/-- In the separated frame Woronowicz's braiding is `cr ⊗ cri`. -/
theorem sig_eq : sig q = tau q 1 p (q : R) 1 := by
  have h : (q : R) * p = 1 := q.mul_inv
  refine LinearMap.ext fun t => funext fun x => ?_
  obtain ⟨⟨a1, a2⟩, ⟨b1, b2⟩⟩ := x
  simp only [sig_apply, Fintype.sum_prod_type, Fintype.sum_bool, tau, LinearMap.comp_apply]
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
    simp only [actV_apply, pairs_apply, mid_apply, cup, mul_zero, zero_mul, add_zero, zero_add,
      sub_zero, zero_sub, mul_one, one_mul] <;> grind

end QOU.FourDCalculus
