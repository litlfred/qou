import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Edge share as an UNCAPPED Markov power of completed cells (hypothesis class only, NO instance)

Sibling of `EdgeShareIsMarkovPowerOfCells` (which carries the cap `min 1`). The full-table scoring in
`docs/audits/2026-12-05-ladder-plus-edge-share.md` finds the capped rule over-binds heavy nuclei and the uncapped one
`zD ^ (nTri / nEdges)` does not, so the class that would justify a Conditional row has to state the uncapped exponent.

STATUS: NOT YET COMPILED. Written without a Lean toolchain in the authoring container; it mirrors the capped class
line for line with the `min` removed. It must pass `lean`-direct (`-DautoImplicit=false -s 65536`) and `#print axioms`
before anything cites it. The class has NO instance: it is a hypothesis carrier, no value is derived. Archimedean on
purpose (`Real.rpow`, §7c); no empirical input.
-/

namespace QOU.Nuclear

/-- Hypothesis: the bond share of a complex with `nEdges` edges and `nTri` triangles is the Markov weight `zD`
raised to the number of completed cells per edge, with no cap. -/
class EdgeShareIsMarkovPowerOfCellsUncapped (zD : ℝ) (nEdges nTri : ℕ) (share : ℝ) : Prop where
  share_eq : share = zD ^ ((nTri : ℝ) / (nEdges : ℝ))

/-- The uncapped and capped shares agree exactly when there are at most as many triangles as edges. -/
theorem uncapped_eq_capped_of_le {zD : ℝ} {nEdges nTri : ℕ} (h : nTri ≤ nEdges) (hE : 0 < nEdges) :
    zD ^ ((nTri : ℝ) / (nEdges : ℝ)) = zD ^ (min (1 : ℝ) ((nTri : ℝ) / (nEdges : ℝ))) := by
  have : (nTri : ℝ) / (nEdges : ℝ) ≤ 1 := by
    rw [div_le_one (by exact_mod_cast hE)]; exact_mod_cast h
  rw [min_eq_right this]

end QOU.Nuclear
