# Results — N5 class C2: the logarithm of the parameter-free Markov trace

Preregistration: `PREREGISTRATION-C2.md` in this folder (commit b50b1f587a). Bean `qou-mqag`.

## Outcome: no, for class C2, for every q ≥ 1. Proved; no evaluation was run. Scope (a).

Lean `QOU/StandardModel/N5LogTraceRuleKoideObstruction.lean` (Lean 4.35.0, lean-direct, exit 0, no
`sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`, the choice axiom entering through
library tactics). With x = q², N_g = [3]x^g + x^{-g}, D = [2]² = [3] + 1, t_g = N_g/D:

- `markov_weights_check`: the weights [3]/[2]² and 1/[2]² sum to one and give tr(σ) = q²/[2], cleared.
- `ladderNum_two_defect`: N₂ − D·x = x⁻²(x³ − 1)(x² − 1), so t₂ ≥ q² for q ≥ 1.
- `ladderNum_three_le`: N₃ ≤ D·x³, so t₃ ≤ q⁶.
- `ladder_cube_bound`: N₃·D² ≤ N₂³, that is t₃ ≤ t₂³.
- `no_log_readout_koide`: for every ℓ monotone on positives with ℓ(a³) = 3ℓ(a), ℓ(t₃) ≤ 3ℓ(t₂),
  while an ordered positive Koide triple needs its third entry above 13.69 times its second. So
  ℓ(t₂), ℓ(t₃) are never the second and third masses of such a triple.

The trace is positive for q ≥ 1 (every term of N_g is), so the logarithm is defined; this is part
of the proof (`ladderDen_pos`, positivity of N₃), not an observation at one value of q.

## In words

The second rung of the trace is at least q² and the third at most q⁶, so the third is at most the
cube of the second. Under a logarithm the third mass is at most three times the second. The Koide
relation with the masses in order needs more than 13.69 times.

## What this does not say

- Nothing for a logarithm of a trace with free weights, or a Markov trace at another parameter:
  the class has no free weight by registration. (The bound t₃ ≤ q⁶ holds for any weights summing to
  one; t₂ ≥ q² used the rank-two weights.)
- Nothing for q < 1, and nothing about the first rung: the first mass is unconstrained in the
  theorem, which only strengthens the no.
- ℓ is an abstract map with the two stated properties; that the real logarithm has them is
  standard and is not formalised here.
- It is not a statement about the measured masses or q₀.

## Disclosure

Both bounds were found by hand before the preregistration was written. Nothing was evaluated
numerically. Step 2 of the registration (the 85-digit evaluation) was not run because step 1
succeeded.
