import QOU.Transcendental.HyperbolicVolume.Moebius.TSmulH

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `dist_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `dist_smulH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-- **`SL₂(ℂ)` acts on `H³` by isometries.** -/
theorem dist_smulH (g : SL2) (p q : H3) : dist (smulH g p) (smulH g q) = dist p q := by
  obtain ⟨r, hr, hp⟩ := liftH_smulH g p
  obtain ⟨r', hr', hq⟩ := liftH_smulH g q
  have hc : Real.cosh (dist (smulH g p) (smulH g q)) = Real.cosh (dist p q) := by
    rw [cosh_dist_eq_Bf, cosh_dist_eq_Bf, hp, hq, Bf_smul, Bf_hermAct, t_smulH g p hr hp,
      t_smulH g q hr' hq]
    have := p.pos; have := q.pos
    field_simp
  exact le_antisymm (H3.le_of_cosh_le (H3.dist_nonneg' _ _) (H3.dist_nonneg' _ _) hc.le)
    (H3.le_of_cosh_le (H3.dist_nonneg' _ _) (H3.dist_nonneg' _ _) hc.ge)

end QOU.HyperbolicVolume
