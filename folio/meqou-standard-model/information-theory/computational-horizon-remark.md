A :refterm[computational horizon]{#meqou-geometry-and-mass:computational-horizon} is a barrier where evaluation outpaces verification. The resolution tree $\mathcal{R}(L)$ of a computation has leaves representing discrete histories, and its individual resolution paths furnish witnesses.

The computational horizon applies the :refterm[jet horizon]{#meqou-geometry-and-mass:jet-horizon} directly to the resolution tree. It separates the degree-$0$ answer from the degree $\geq 1$ witnesses via a codimension-$1$ barrier. This barrier turns opaque when the Markov trace fails to factor the Skein polynomial into $O(\mathrm{poly}(c))$ terms.

**Structural parallel with the jet horizon.**

| Jet horizon | Computational horizon |
|-------------|----------------------|
| Degree-$0$ sections vanish on $\mathcal{H}$ | The answer $P_L(q_0)$ is inaccessible in poly time |
| Degree $\geq 1$ data leaks through | Witnesses (resolution paths) are poly-time verifiable |
| Hawking radiation: thermal, no particle identity | Partial computation: statistical correlations, no answer |
| :refterm[Aeon boundary]{#aeon-boundary}: separates observable epochs | Evaluation boundary: separates polynomial skein slices from full tree expansion |
