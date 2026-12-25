# Preregistration: least action vs the word-selection rules (issue #16232, bean qou-0fgy)

Written 2026-12-25, committed before the producer `least_action_agreement_probe.py` first runs.

## Question

`conj:least-action-principle`: on a feasible set of braid words whose states are Frobenius positive,
the word a selection rule picks minimises the dequantised action deg_q tr_M(T_w) (Markov trace,
z = q³/(q²+1)), up to a constant depending only on the strand count, with the rule's own tie-break.
Which of the three rules named there can be tested on a finite feasible set, and do they agree?

## Inputs (no new reading-3 computation; no measured value; nothing fitted)

- Gluon stabiliser (rem:gluon-stabiliser-ledger): 84 words of length 1..3 over {σ₀, σ₁, L₊ = σ₀σ₁,
  L₋ = σ₁σ₀}. All letters are positive, so every candidate is a positive word in H₃.
- Covalent bond, photon alphabet (rem:ilp-covalent-bond): the 155 bonds of
  `computations/probes/h2_ruled_electron/h2-ruled-electron.witness.json` (products of 1..3 letters from
  {σ₄, σ₅, σ₆, V₄, V₅}, V_s = σ_s σ_{s+1}⁻¹), with their recorded reading-3 pass flag at q₀, for the
  four configurations (nucleon V³/V⁶, order pe/ep). Feasible = passes every level AND crosses the 5|6
  cut (junction permutation moves a strand across it), as the remark uses.
- Selection postulate (rem:knot-operator-selection-postulate): not a finite set; out of scope.

## Method

Exact integer Laurent polynomials in q (the Hecke/Ocneanu code of
`braid_word_doublet_least_action_probe.py`). The trace of a word in σ_a..σ_b is computed in
H_{b−a+2} after shifting the generators to σ₁.. (the Markov trace is shift invariant; checked
exactly here on every word of length ≤ 4 in two generators, H₃ shifted inside H₄).
deg_q = degree of the numerator minus 2·(power of q²+1), as in that probe.

## Hypotheses (fixed now)

- G1. Gluon: deg_q tr_M(T_K) = crossing count for all 84 K (corollary of prop:positive-word-degree).
  Hence on ANY feasible subset the fewest-crossings rule and least action pick the same words.
- B1. Bond, positive feasible bonds (letters σ only): deg_q = crossing count for each.
- B2. Bond, all feasible bonds (σ and V letters): the minimum of deg_q over feasible cut-crossing bonds
  is attained, in each configuration, exactly by the fewest-crossing positive feasible bonds
  (σ₅² expected). Outcome reported either way; if a V-word has lower degree, least action and the
  fewest-crossings rule DISAGREE on the full photon alphabet, and that is recorded as a negative.
- B3 (descriptive). Offsets deg_q − crossings over all 155 bonds, by letter content.

No hypothesis is chosen by its miss; all four configurations are reported.
