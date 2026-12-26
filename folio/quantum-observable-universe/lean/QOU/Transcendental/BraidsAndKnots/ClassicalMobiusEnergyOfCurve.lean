import QOU.MassTheory.MobiusEnergy
import QOU.Transcendental.MathlibExt.MobiusEnergy

/-!
# The classical Möbius energy of an actual curve

`ClassicalMobiusEnergy` records a value with its lower bound `4` and the case of equality. For a closed regular curve
of class `C²` both are theorems, so the curve gives an instance.

Archimedean step: definition over ℝ, from `MobiusEnergy.IsClosedCurve.energy_eq_four_iff`.

-- Ref: [freedman1994] §2
-/

namespace QOU

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The Möbius energy of a closed curve, with its bound and its case of equality. -/
noncomputable def classicalMobiusEnergyOfCurve {p : ℝ} {γ : ℝ → E} (h : MobiusEnergy.IsClosedCurve p γ) :
    ClassicalMobiusEnergy where
  value := MobiusEnergy.energy p γ
  four_le := h.four_le_energy
  isRoundCircle := MobiusEnergy.IsRoundCircle (Set.range γ)
  round_iff := h.energy_eq_four_iff

end QOU
