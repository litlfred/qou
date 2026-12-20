import QOU.Transcendental.BraidKnotOctonion.LobMonotonicity.LobSubLobAddPos
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.BraidKnotOctonion.LobNearZero
import QOU.Transcendental.BraidKnotOctonion.LobNearZero.AbsLobSubNearZero
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `LobMonotonicity`, step 5 of 9: `Lob_pi_div_two`

Split from `QOU.Transcendental.BraidKnotOctonion.LobMonotonicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Lob_pi_div_two
-/


namespace QOU.Archimedean.LobMonotonicity

open Real Set QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


/-! ## Nonnegativity of the ideal-tetrahedron Λ-sum

`Λ(α) + Λ(β) + Λ(γ) ≥ 0` whenever `α, β, γ > 0` sum to `π` — i.e. an ideal
tetrahedron's volume is never negative.

The corpus did not have this.  It has `volChart_regular_pos` (one point) and the
maximum theorems; nothing bounded the functional below.  `qou-52ch`'s chord
bound needs it at the far point of the segment.

The proof is elementary rather than going through extreme points of the closed
simplex: at most one angle can exceed `π/2`, and if one does, fold it with
`Lob_pi_sub` and use that **`Λ` is concave on `[0, π/2]` with `Λ 0 = 0`, hence
subadditive there**. -/

open Real Set in
/-- `Λ(π/2) = 0`, since `Cl₂(π) = 0`. -/
theorem Lob_pi_div_two : Lob (π / 2) = 0 := by
  unfold Lob
  rw [show 2 * (π / 2) = π by ring, ClausenFunctionMathlibFiller.Cl_2_pi]
  norm_num


end QOU.Archimedean.LobMonotonicity
