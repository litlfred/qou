import QCalculus.FiveTwoSingleSum
import QOU.Transcendental.MassTheory.FiveTwoVolume.Defs

/-!
# The value at `0` is the single sum

Archimedean step: T3 poly_zero_eq
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Finset QCalculus.Rogers QOU.QBeta.HabiroTailStar QCalculus.MasbaumTwist ComplexConjugate

/-- `poly N 0 = Σ_l (q)_l² (q⁻¹)_l` with `q = e^{2πi/N}`. -/
theorem poly_zero_eq (N : ℕ) {q : ℂ} (hq : q = cexp (2 * Real.pi * I / N)) :
    poly N 0 = ∑ l ∈ range N, poch q q l ^ 2 * poch (conj q) (conj q) l := by
  have hc : conj q = q⁻¹ := by
    rw [hq, ← exp_conj, ← exp_neg]; congr 1
    simp only [map_div₀, map_mul, conj_I, conj_ofReal, map_natCast, map_ofNat]; ring
  have q0 : q ≠ 0 := hq ▸ exp_ne_zero _
  refine sum_congr rfl fun l _ => ?_
  rw [poch, poch, ← prod_pow, ← prod_mul_distrib]
  refine prod_congr rfl fun j _ => ?_
  have e : cexp (2 * Real.pi * I / N * (0 + (j + 1))) = q ^ (j + 1) := by
    rw [hq, ← exp_nat_mul]; congr 1; push_cast; ring
  rw [step, exp_neg, e, hc, ← pow_succ', ← pow_succ', inv_pow]
  have := pow_ne_zero (j + 1) q0
  field_simp; ring

end QOU.Mass.FiveTwoVolume
