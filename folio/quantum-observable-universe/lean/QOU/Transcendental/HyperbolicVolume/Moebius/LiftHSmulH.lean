import QOU.Transcendental.HyperbolicVolume.Approximation
import QOU.Core.HyperbolicVolume.HermAct

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `liftH_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `liftH_smulH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-! ### The action on `H³` and on the sphere at infinity -/

/-- **`g · p`**, the point whose lift is on the ray of `g (lift p) g*`. -/
noncomputable def smulH (g : SL2) (p : H3) : H3 :=
  ptOf (hermAct (ent g) (liftH p)) (by rw [Q_hermAct_SL, Q_liftH]; have := p.pos; positivity)
    (hermAct_c_pos g (by rw [Q_liftH]; have := p.pos; positivity)
      (by simp only [liftH]; have := p.pos; positivity))

theorem liftH_smulH (g : SL2) (p : H3) :
    ∃ r : ℝ, 0 < r ∧ liftH (smulH g p) = r • hermAct (ent g) (liftH p) :=
  ⟨_, inv_pos.2 (hermAct_c_pos g (by rw [Q_liftH]; have := p.pos; positivity)
      (by simp only [liftH]; have := p.pos; positivity)), liftH_ptOf _ _ _⟩

end QOU.HyperbolicVolume
