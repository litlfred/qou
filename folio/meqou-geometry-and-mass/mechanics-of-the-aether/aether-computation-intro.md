The Reeb clock counts operations, so it is natural to ask what those operations can compute. A braid word is a program and its :refterm[Markov trace]{#meqou-annexes:markov-trace} is the output. This section gives that reading and records where the output is known to be hard to evaluate.

[The Skein Turing machine](#rem:skein-turing-machine) spells the reading out. Each crossing of a closed braid is one step, the Skein relation resolves it into three branches, and the tree of all branches is a discrete path integral. The braid word keeps the full wiring of the computation, and the trace keeps only its topological invariant.

How hard the invariant is to evaluate depends on $q$. The [orders of the Jones-tractable points](#prop:jvw-tractable-orders) record, from a cited hardness result, which roots of unity allow exact evaluation in polynomial time: the list is short, and at every other non-zero algebraic point the problem is $\#\mathrm{P}$-hard.

What circuits of gates and braids can compute, and at what cost, is proved with the tile transcription in [Computation](#chap:computation), the last chapter of this volume. What stays out of reach of every circuit, and how much a line of aether can carry, are the subjects of [Information](#chap:information).
