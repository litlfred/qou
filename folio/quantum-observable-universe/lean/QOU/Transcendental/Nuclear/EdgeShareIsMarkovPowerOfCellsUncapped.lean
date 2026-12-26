import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Core.EdgeShareUncappedCapped

/-!
# Edge share as an UNCAPPED Markov power of completed cells (hypothesis class only, NO instance)

Sibling of `EdgeShareIsMarkovPowerOfCells` (which carries the cap `min 1`). The full-table scoring in
`docs/audits/2026-12-05-ladder-plus-edge-share.md` finds, on the ball Coulomb ($c = q_0^2$), that the
capped rule over-binds heavy nuclei and the uncapped one `zD ^ (nTri / nEdges)` does not, so the class that would justify a Conditional row has to state the uncapped exponent.

STATUS: compiled with `lean`-direct (exit 0) and `#print axioms` shows only propext, Classical.choice, Quot.sound
(merge steward, 2026-12-06): sorry-free. It mirrors the capped class with the `min` removed. The class has NO instance: it is a hypothesis carrier (the capped-versus-uncapped comparison `uncapped_eq_capped_of_le` is in `QOU.Core.EdgeShareUncappedCapped`), no value is derived. Archimedean on
purpose (`Real.rpow`, §7c); no empirical input.
-/

namespace QOU.Nuclear

/-- Hypothesis: the bond share of a complex with `nEdges` edges and `nTri` triangles is the Markov weight `zD`
raised to the number of completed cells per edge, with no cap. -/
class EdgeShareIsMarkovPowerOfCellsUncapped (zD : ℝ) (nEdges nTri : ℕ) (share : ℝ) : Prop where
  share_eq : share = zD ^ ((nTri : ℝ) / (nEdges : ℝ))

end QOU.Nuclear
