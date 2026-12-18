import QOU.Transcendental.MassTheory.HadronicMassData.Row4BindingFromSkein
import QOU.Transcendental.MassTheory.HadronicMassData
import QOU.MassTheory.HadronicMass
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `HadronicMassData`, step 3 of 5: the former `pair_skein_denom_hypothesis_false` (prose only)

Split from `QOU.Transcendental.MassTheory.HadronicMassData` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HadronicMassData.lean`, which holds step 1.

Archimedean step: none since 2026-12-11; the decimal-`q` lemma is retired to fsh-guts and its evaluation is prose.
-/

open QOU.MassDerivation QOU.KnotRegistry
open QOU.KnotTheory hiding vol_figure_eight
namespace QOU.HadronicMass

/-! ### The former pair-Skein agreement bounds

`proton_pair_skein_approx` and `neutron_pair_skein_approx` bounded the pair-Skein
proton and neutron values against the CODATA masses.  They were removed (owner
decision, PR #8917): this file states no comparison with measured values.  Their side
hypothesis was the window `|q^{1/2} + q^{-1/2} − 2.00228| < 1e-4`. At the decimal
`q = 1.1097` the left side is `4.293e-4`, so the window failed by a factor of four; at the
production `q₀` it fails likewise. That evaluation is prose: the Lean lemma that proved it at
the decimal (`pair_skein_denom_hypothesis_false`) is retired to fsh-guts with the decimal
(owner card 2026-12-11, "Restate symbolic, retire windows"). -/

end QOU.HadronicMass
