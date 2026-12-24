import QOU.Transcendental.HyperbolicVolume.Moebius.OfRealNormSq

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `smulB_some`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `smulB_some`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-- **`g · z = (αz + β)/(γz + δ)`**, and `g · z = ∞` when `γz + δ = 0`. -/
theorem smulB_some (g : SL2) (z : ℂ) :
    smulB g (some z) = if e10 (ent g) * z + e11 (ent g) = 0 then none
      else some ((e00 (ent g) * z + e01 (ent g)) / (e10 (ent g) * z + e11 (ent g))) := by
  set M := ent g
  have hc : (((hermAct M (liftB (some z))).2.2 : ℝ) : ℂ) = (e10 M * z + e11 M) * conj (e10 M * z + e11 M) := by
    simp only [hermAct, re_A11]
    simp only [A11, liftB, ofReal_norm_sq, ofReal_one, map_add, map_mul]
    ring
  have hw : (hermAct M (liftB (some z))).2.1 = (e00 M * z + e01 M) * conj (e10 M * z + e11 M) := by
    simp only [hermAct, A01, liftB, ofReal_norm_sq, ofReal_one, map_add, map_mul]
    ring
  have hcr : (hermAct M (liftB (some z))).2.2 = Complex.normSq (e10 M * z + e11 M) := by
    apply Complex.ofReal_injective; rw [hc, Complex.mul_conj]
  unfold smulB
  rw [hcr]
  by_cases h : e10 M * z + e11 M = 0
  · rw [if_pos (by rw [h, Complex.normSq_zero]), if_pos h]
  · rw [if_neg (by rwa [Complex.normSq_eq_zero]), if_neg h, hw]
    congr 1
    rw [div_eq_div_iff (by exact_mod_cast (Complex.normSq_pos.2 h).ne') h, mul_assoc,
      mul_comm (conj _), Complex.mul_conj]

end QOU.HyperbolicVolume
