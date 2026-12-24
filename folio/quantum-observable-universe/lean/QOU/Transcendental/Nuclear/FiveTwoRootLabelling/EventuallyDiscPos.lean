import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtYpairFst

/-!
# `FiveTwoRootLabelling`, step 24 of 37: `eventually_disc_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 eventually_disc_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-! ### 4c. The **real**-pair regime, past the collision

`hasDerivAt_Ypair_fst`/`_snd` carry `pairDisc φ < 0` and so cover only
`Ioo 0 φ₀`. Past `φ₀ = 137.9206708879635°` the pair is genuinely **real**
(Route 36 G5: all three roots real at 46 of 199 arc points) and `otherRoots` is
in its `√d` branch.

⚠ This gap was invisible until the transport was assembled. Every statement about
the pair had `pairDisc φ < 0` written into it, so it never surfaced as a *missing
hypothesis* — it surfaced as a theorem silently covering part of the arc. The
proof is the mirror of the complex branch: `√` is differentiable away from `0`,
and here it is `pairDisc φ > 0` that keeps it away. -/

theorem eventually_disc_pos {φ : ℝ} (h : 0 < pairDisc φ) :
    ∀ᶠ u in 𝓝 φ, 0 < pairDisc u :=
  continuous_pairDisc.continuousAt (Ioi_mem_nhds h)

end QOU.QBeta.FiveTwoDeformedSaddle
