import QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation.N2FactorEqBracketRatio
import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal
import QOU.Core.LadderConventionLocalisation

/-!
# The Markov-parameter convention enters the categorical Q_β ladder ONLY at N=1

Bean `qou-cds1` (convention C → D re-derivation of the Q_β precision ladder).

Reading the ladder construction
(`QBetaCategoricalPrecisionLadder.Q_beta_categorical`) factor by factor:

* `N1_factor = cos(alpha − b·ℏ_q²/2)` with `alpha = (markovZ' − 1)·h/2` — the
  **only** factor that reads the Markov parameter `markovZ'`;
* `N2_factor = 1 − b²·ℏ_q⁴`  (`c₂ = −1`),
  `N3_factor = 1 − 2·b³·ℏ_q⁶`  (`c₃ = J_Hopf(1) = −2`),
  `N4_factor`, `N5_factor` — closed forms in `q` through `hoefsmitB q` and
  `hbarQ' q` **alone**, with no `markovZ'` and no `alpha`.

So the whole Markov-parameter-convention dependence of the categorical ladder
is the single N=1 eigenphase. This file states that as an identity: the ladder
is the `φ = alpha q` instance of a phase-parameterised family whose N=2..5 tail
(`ckTail`) is a common factor independent of `φ`.

**Consequence for `qou-cds1`.** A convention change C → D moves the Markov
parameter `z_C ↦ z_D`; on this construction that acts **only** by replacing the
phase `alpha q` with the D-frame mirror-covariant phase `alpha_D − h²/4`
(`QOU.QBeta.phaseTwiceD_sub_hsq_bar_odd`). The categorical `c_k` for `k ≥ 2` are
the z-convention-immune Kashiwara/Hopf tails `b^k·ℏ_q^{2k}` and are **unchanged**.
The S1 sensitivity figure `c₃ ≈ −974` under a naive z-swap is the *extractor*
mis-attributing this single N=1 phase change to the higher rungs — it is not a
change in the categorical `c_k`.

**Scope (honest).** This is a statement about the construction *as coded*: it
localises the z-dependence to N=1 and thereby explains the −974 artifact. It does
**not** claim the physical D re-derivation leaves the Kashiwara tails untouched —
whether `N2..N5` should themselves change under D (if the Kashiwara operators see
the trace normalisation) is the open question recorded in
`docs/audits/2026-08-21-cds1-d-frame-ladder-state-synthesis.md`. All proofs are
`ring`/`unfold`, sorry-free.

Per-theorem strangler (shard S1-nuclear): the D-frame weights, their Markov equations and
`[2]_q² − [3]_q = 1` are in `QOU.Core.LadderConventionLocalisation` over a commutative ring
(units for `q` and `q² + 1`); this file keeps the phase tail and the Hoefsmit coupling `√`.

This file is split into a chain under `LadderConventionLocalisation/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
