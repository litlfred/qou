# Results — N26 step A: Borromean word against the 12-crossing word, colour by colour

Preregistration: `PREREGISTRATION.md` (commit 0fd438ab2c). Witness: `colour-comparison.witness.json`.
Producer: `colour_comparison_probe.py` (arb balls, 360 bits; no float64). Bean `qou-p9vd`.

## Outcome: no colour-by-colour order. The order flips at colour 3.

At both registered values of q (1.11 and the proton pin), with every ball separated:

| colour k | nearer the vacuum (larger x_k) |
|---|---|
| 1, 2 | the 12-crossing word |
| **3** | **the Borromean word** (x_B ≈ 0.98097, x_W12 ≈ 0.96663 at the proton pin) |
| 4 to 12 | the 12-crossing word, by a wide margin (x_B falls to 0.35 at k = 4 and below 0.03 from k = 5; x_W12 stays between 0.73 and 0.14) |

So no bound of the form "one word is nearer the vacuum in every colour" exists, in either
direction. Whether least cost can select the Borromean word is decided by the weighted sum over
colours, which is step B and has its own registration.

## Check against the block

The engine reproduces the colour-1 statement of `rem:constituent-rule-details` at q = 1.11: the
trace on the two-dimensional block differs from 2 by 0.00582 for the Borromean word and by 0.00106
for the 12-crossing word (the block rounds to 0.0058 and 0.0011). On the one-dimensional block both
words act as 1.

## What this does not say

- It is an evaluation for k ≤ 12 at two values of q, scope (a); nothing is proved for all colours
  or all q. The single flip at k = 3 is an observed pattern, not a theorem.
- It compares two words in one chart; it does not derive the commutator rule, the zero-linking
  premise or the dictionary.
- No reason for the flip at colour 3 is offered.
