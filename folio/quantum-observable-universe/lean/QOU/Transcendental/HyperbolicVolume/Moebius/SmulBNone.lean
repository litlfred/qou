import QOU.Transcendental.HyperbolicVolume.Moebius.SmulBSome

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `smulB_none`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `smulB_none`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-- `g · ∞ = α/γ`, or `∞` when `γ = 0`. -/
theorem smulB_none (g : SL2) :
    smulB g none = if e10 (ent g) = 0 then none
      else some (e00 (ent g) / e10 (ent g)) := by
  set M := ent g
  have hcr : (hermAct M (liftB none)).2.2 = Complex.normSq (e10 M) := by
    apply Complex.ofReal_injective
    simp only [hermAct, re_A11]
    simp only [A11, liftB, ofReal_one, ofReal_zero, map_zero, mul_zero, zero_mul, add_zero,
      one_mul, Complex.mul_conj]
  have hw : (hermAct M (liftB none)).2.1 = e00 M * conj (e10 M) := by
    simp only [hermAct, A01, liftB, ofReal_one, ofReal_zero, map_zero, mul_zero, zero_mul,
      add_zero, one_mul]
  unfold smulB
  rw [hcr]
  by_cases h : e10 M = 0
  · rw [if_pos (by rw [h, Complex.normSq_zero]), if_pos h]
  · rw [if_neg (by rwa [Complex.normSq_eq_zero]), if_neg h, hw]
    congr 1
    rw [div_eq_div_iff (by exact_mod_cast (Complex.normSq_pos.2 h).ne') h, mul_assoc,
      mul_comm (conj _), Complex.mul_conj]

end QOU.HyperbolicVolume
