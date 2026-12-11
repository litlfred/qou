import Mathlib.Tactic

/-!
# QOU.Conjectures.MagicNumbersBring — the list of nuclear magic numbers

`magicNumbers` is the list `[2, 8, 20, 28, 50, 82, 126]` of observed nuclear
magic numbers. It is used by the shell-closure readouts
(`QOU.BraidsAndKnots.BraidWordOnShellAndMagicReadout`,
`QOU.Nuclear.TransferMatrixGroebnerAndValleyDemand`), which prove that their
derived closure sequences equal this list.

The conjecture class that used to live here (magic numbers as ranks of
`S₅`-stable Bring period sub-lattices) is in the Recycle Bin
(`fsh-guts/retired-lean/empty-conjecture-lean-2026-12-11/partial-sources/`):
its second form was false and its class was satisfied by the identity.
-/

namespace QOU.Conjectures

/-- The seven observed nuclear magic numbers `{2, 8, 20, 28, 50, 82, 126}`. -/
def magicNumbers : List ℕ := [2, 8, 20, 28, 50, 82, 126]

end QOU.Conjectures
