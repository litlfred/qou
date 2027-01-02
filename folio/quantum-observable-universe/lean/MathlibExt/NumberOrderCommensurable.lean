import MathlibExt.ComplexHoms
import MathlibExt.LatticeStabilizer

/-!
# `GL_m` of an order and of the ring of integers

Let `R` be a domain of characteristic zero, finite over `ℤ`, with field of fractions `K`. In `GL_m(K)` the
group `GL_m(R)` is commensurable with `GL_m` of the ring of integers of `K`
(`IsNumberOrder.commensurable_units`).
-/

namespace IsNumberOrder

open NumberField

variable (R K : Type*) [CommRing R] [IsNumberOrder R] [CommRing K] [Algebra R K]
  [IsFractionRing R K]

/-- **`GL_m(R)` is commensurable with `GL_m(𝓞 K)`** in `GL_m(K)`. -/
theorem commensurable_units (κ : Type*) [Finite κ] :
    let _ := ComplexHoms.field R K; let _ := ComplexHoms.numberField R K;
    (IntegralEnd.integral R K κ).units.Commensurable (IntegralEnd.integral (𝓞 K) K κ).units := by
  let _ := ComplexHoms.field R K
  have := ComplexHoms.numberField R K
  obtain ⟨n, hn, h⟩ := exists_nat_mul_mem (R := R) (S := 𝓞 K) (K := K)
  have : IsAddTorsionFree K := ⟨fun n hn x y _ h => by
    change n • x = n • y at h
    rw [nsmul_eq_mul, nsmul_eq_mul] at h
    exact mul_left_cancel₀ (Nat.cast_ne_zero.2 hn) h⟩
  exact IntegralEnd.commensurable_units
    (fun r => ⟨⟨algebraMap R K r, (Algebra.IsIntegral.isIntegral (R := ℤ) r).algebraMap⟩, rfl⟩) hn h

end IsNumberOrder
