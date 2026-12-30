import QOU.Core.GrothendieckChern

/-!
# Co-located Lean companion for `def:chern-character`

Exposes the Chern character `chernCharacter : K0 W → HH0 W`, quantum-dimension
evaluation `evDimQ : HH0 W → R`, and the factorisation theorem
`dimQK0_eq_evDimQ_chernCharacter` (`dim_q = ev ∘ ch`) over any `[CommRing R]`
(`Owner Ruling 2026-11-19`).

LaTeX: `\label{def:chern-character}`
-/

namespace QOU.GrothendieckChern.ChernCompanion

noncomputable section

variable {R : Type*} [CommRing R]

/-- Chern character `ch : K0 W → HH0 W` on a semisimple block sector `W`. -/
def chernMap {U : QuantumUniverse R} (W : SemisimpleBlockData U) :
    QOU.GrothendieckChern.K0 W → QOU.GrothendieckChern.HH0 W :=
  QOU.GrothendieckChern.chernCharacter W

theorem dimQ_factors_through_chernMap {U : QuantumUniverse R} (W : SemisimpleBlockData U)
    (x : QOU.GrothendieckChern.K0 W) :
    QOU.GrothendieckChern.dimQK0 W x =
      QOU.GrothendieckChern.evDimQ W (chernMap W x) :=
  QOU.GrothendieckChern.dimQK0_eq_evDimQ_chernCharacter W x

end

end QOU.GrothendieckChern.ChernCompanion
