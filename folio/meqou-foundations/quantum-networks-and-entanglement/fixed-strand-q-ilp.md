Let $n$ be a number of particle strands and $p$ a number of strand–antistrand pairs. Each pair is a pair of quark strands, labelled $W \boxtimes F$ and with a [spin](#meqou-standard-model:def:quark-spin), or a pair of lepton strands, labelled $\emptystrand \boxtimes V$ ([labelled mass](#meqou-standard-model:def:labelled-mass-trace)). An inactive pair is a strand with its own antistrand, so both have the same generation. A pair is :defterm[inactive]{#inactive-pair} when it is in the singlet of all its labels, and *active* otherwise. The :defterm[q-ILP with a fixed number of strands]{#fixed-strand-q-ilp} is the following problem, a form of [the confinement ILP](#def:confinement-ilp).

- *States:* braids on the $n + 2p$ strands, together with the set of pairs that are active at the end. The number $n + 2p$ is the same for every state. A strand and an antistrand each count $+1$.
- *Constraints:* the block characters are non-negative ([confined particle](#meqou-standard-model:def:confined-particle)), and the active strands together contain a colour singlet. When the pairs are removed, the closed braid falls into separate pieces that cannot be split further. Each piece holds all the strands of one or more particles. A piece with one particle closes to its confined link, as the definition of a confined particle asks. A piece with several particles is called :defterm[bound]{#bound-piece}. In a bound piece strands may be exchanged: it is enough that, after some crossings (possibly none) between strands of different particles are removed from the full word, what is left, with the same active pairs, satisfies all the constraints with every particle closing on its own.
- *Spin:* spin has rank two and crosses by the mirror word. So for the quark strands the characters of the mirror word must be non-negative too, on the blocks with at most two rows. Lepton strands have no such condition.
- *Cost:* the number of crossings, then the number of active pairs, then the :defterm[full-trace action]{#full-trace-action}, the smaller value first. The three are compared in that order.

The full-trace action is the product of three quantum traces:

- over the colours of the quark strands, with the crossing scaled as in the [labelled mass](#meqou-standard-model:def:labelled-mass-trace);
- over $V$ and $F$ of all strands, with the word itself;
- over the spins of the quark strands, with the mirror word.

The projector on the states with the given active pairs and with the colour singlet is inserted. On quark strands the framing factors of isospin and spin cancel. On lepton strands the framing is corrected as in the labelled mass. Dividing by the trace of the identity would change no comparison, since the number of strands is fixed.

With $p = 0$ this is the problem on the particle's own strands. That no strand is created, that $p$ is given, and that the three costs are compared in this order are choices, and so is the form of the action. In particular, "crossings first" is not derived: [least action with a price for each crossing](#prop:priced-least-action) gives crossings before action only when the price is high enough, and the price is an input.

**Not derived from the categorical action.** The [categorical action](#def:categorical-action) is a trace over the aether, of an endomorphism built from a connection and a state. Here the trace is over strands, and of a braid word. The paper gives no connection and state for which the two agree; [a link between them](#meqou-standard-model:rem:skein-binding-lagrangian-derivation) is proposed as an ansatz. So this problem is a choice beside that action, and it is not shown to be its restriction.

A process with $a$ strands before and $b$ strands after can be balanced by pairs exactly when $a$ and $b$ have the same parity, because each pair adds two strands to its side.
