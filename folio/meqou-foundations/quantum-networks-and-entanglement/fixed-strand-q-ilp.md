Let $n$ be a number of particle strands and $p$ a number of strand–antistrand pairs. Each pair is a pair of quark strands, labelled $W \boxtimes V$, or a pair of lepton strands, labelled $\emptystrand \boxtimes V$ ([labelled mass](#meqou-standard-model:def:labelled-mass-trace)). An inactive pair is a strand with its own antistrand, so both have the same generation. A pair is :defterm[inactive]{#inactive-pair} when it is in the singlet, and *active* otherwise. The :defterm[q-ILP with a fixed number of strands]{#fixed-strand-q-ilp} is the following problem, a form of [the confinement ILP](#def:confinement-ilp).

- *States:* braids on the $n + 2p$ strands, together with the set of pairs that are active at the end. The number $n + 2p$ is the same for every state. A strand and an antistrand each count $+1$.
- *Constraints:* the block characters are non-negative ([confined particle](#meqou-standard-model:def:confined-particle)), and the active strands together contain a colour singlet. When the pairs are removed, the strands of each particle still close to a confined link, as the definition of a confined particle asks.
- *Cost:* the number of crossings, then the number of active pairs, then the full-trace action. The three are compared in that order.

With $p = 0$ this is the problem on the particle's own strands. That no strand is created, and that $p$ is given, are choices.

A process with $a$ strands before and $b$ strands after can be balanced by pairs exactly when $a$ and $b$ have the same parity, because each pair adds two strands to its side.
