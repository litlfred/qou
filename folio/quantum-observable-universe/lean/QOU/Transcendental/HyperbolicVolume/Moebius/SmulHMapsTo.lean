import QOU.Transcendental.HyperbolicVolume.Moebius.SmulVOne

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `smulH_mapsTo`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `smulH_mapsTo`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem smulH_mapsTo (g : SL2) (P : Fin 4 → H3 ⊕ Option ℂ) {q : H3} (hq : q ∈ geodSimplex P) :
    smulH g q ∈ geodSimplex (smulV g ∘ P) := by
  obtain ⟨μ, hμ, h⟩ := hq
  obtain ⟨r, hr, hq⟩ := liftH_smulH g q
  choose ρ hρ hP using fun i => lift_smulV g (P i)
  refine ⟨fun i => r * μ i * (ρ i)⁻¹, fun i => mul_nonneg (mul_nonneg hr.le (hμ i))
    (inv_pos.2 (hρ i)).le, ?_⟩
  rw [hq, h, hermAct_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [Function.comp, hP i, smul_smul]
  congr 1
  field_simp [(hρ i).ne']

end QOU.HyperbolicVolume
