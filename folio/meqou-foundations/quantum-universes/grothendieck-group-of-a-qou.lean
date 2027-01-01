import QOU.Core.GrothendieckChern

/-!
# Co-located Lean companion for `def:grothendieck-group-of-a-qou`

Exposes the split Grothendieck group carrier `QOU.GrothendieckChern.K0`,
block-class generator `blockClass`, additive quantum dimension `dimQK0`, and
augmentation `rank` parameterized by `W : SemisimpleBlockData U` over any
`[CommRing R]` (`Owner Ruling 2026-11-19`).

LaTeX: `\label{def:grothendieck-group-of-a-qou}`
-/

namespace QOU.GrothendieckChern.Companion

noncomputable section

variable {R : Type*} [CommRing R]

/-- Split Grothendieck group `K_0(U, W) = W.blocks →₀ ℤ` of a semisimple block
sector `W : SemisimpleBlockData U`. -/
abbrev grothendieckGroup {U : QuantumUniverse R} (W : SemisimpleBlockData U) : Type _ :=
  QOU.GrothendieckChern.K0 W

theorem grothendieckGroup_dimQ_block {U : QuantumUniverse R} (W : SemisimpleBlockData U)
    (b : W.blocks) :
    QOU.GrothendieckChern.dimQK0 W (QOU.GrothendieckChern.blockClass W b) = W.dimQ b :=
  QOU.GrothendieckChern.dimQK0_blockClass W b

theorem grothendieckGroup_rank_block {U : QuantumUniverse R} (W : SemisimpleBlockData U)
    (b : W.blocks) :
    QOU.GrothendieckChern.rank W (QOU.GrothendieckChern.blockClass W b) = 1 :=
  QOU.GrothendieckChern.rank_blockClass W b

end

end QOU.GrothendieckChern.Companion
