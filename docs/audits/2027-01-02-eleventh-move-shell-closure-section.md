# The eleventh move: the section on shell closure closes

Draft, 2027-01-02. The owner approved the move on a card before the draft; it lands after an independent reading.

## What leaves

The section "Semidefinite selection, shell closure, and level sufficiency" of the nuclear chapter (Volume II), 13 pages. All old texts are in the Recycle Bin, `retired-blocks/2027-01-02-shell-closure-section`.

| Page | Why |
|---|---|
| `prop:shell-closure-stability`, proof, two remarks | the claimed rise of the stability index cannot happen under the assumptions, see below |
| `prop:level-sufficiency`, proof, remark | the proposition repeats `rem:markov-trace-inductive-limit`; the remark draws a wrong conclusion |
| `prop:confinement-topological`, proof, remark | shows that one matrix identity fails, and by its own text nothing about confinement; the remark repeats `markov-gram-bilinear-vs-star` and `prop:confinement-lp` |
| `rem:confinement-sdp-vs-lp` | three errors, see below |
| `rem:confinement-misdp` | describes a solver that does not exist |
| the section introduction | goes with the section |

## What stays, and where

- A short note, `rem:noble-gas-stability-index`, in the speculations, section "Atoms and colour pairs": why the index does not single out the noble gases.
- The paragraph on other numbers of colours, as `rem:confinement-for-other-numbers-of-colours` in the chapter on a dark sector.
- The general theorem that idle strands do not change the trace is `trFam_inclLE` in `HeckeTemperleyLieb/HeckeColimitFamilyTrace.lean`. The block file of `prop:level-sufficiency` held two short corollaries of it; they are in the Recycle Bin with the block.
- The library files `ShellClosureStability.lean`, `LevelSufficiency.lean` and `GramIndefinite.lean` are not changed.

## Why the index cannot rise

The index is $n_{\mathrm{target}}\,y_0^*$, and by `prop:confinement-sdp` $y_0^*$ is attained with all other multipliers zero. So $y_0^*$ is the smallest eigenvalue of the cost operator. Under cost splitting a further electron keeps the old eigenvalues and adds new ones, so the smallest eigenvalue cannot grow. The old page proved, with a second assumption, that it cannot fall. Hence it is constant, all increments are zero, and the peak of claim 2 cannot occur.

The calculation that the page cited as verified reports `claim1_supported: false` for its version of the index.

## Errors in the two other texts

- `rem:level-sufficiency-interprets` concluded that a nucleus can be computed with $A$ strands instead of $3A$. The proposition is about adding idle strands. That does not replace a nucleon by three quark strands.
- `rem:confinement-sdp-vs-lp`: $\mathrm{diag}(x)$ is not of rank 1; restricting to diagonals bounds the minimum from above, not from below; $H_3(q)$ has a two-dimensional block, so the blocks for baryons are not all one-dimensional.

## Pages adjusted

- `prop:framing-spin-orbit-belt-scale` and its proof cited shell closure and demand stability for the numbers 2, 8, 20, 28, 50, 82, 126. Neither page contains them. They now cite `prop:shell-transition-knot`, which proves these closures.
- "Uses" entries without a use in the text are dropped: `rem:confinement-nucleon-unit`, `prop:nucleon-ordering-factorization`, `tm-inductive-construction`, `prop:confinement-phase-stratification`.
- Two introductions of the nuclear chapter.
- `rem:dressed-particle-properties` (chapter on knots, particles and confinement): its paragraph on stability repeated the closed claim, that the index rises towards the noble gases and that these are end points of the chain. It goes; the title follows.
- `conj:confinement-phase-boundaries` (open, bean qou-cpb4) took the index from the removed page. It now defines it. Its item 4 is removed, see the next section; items 1, 2, 3 and 5 keep their words, and item 5 becomes item 4.
- `rem:phase-scoped-applicability`: it listed the three parts of the removed item. They leave the list, and the opening sentence follows. What stays is the constancy of the active support, which is item 2 of the conjecture.

## Item 4 of the conjecture on phase boundaries

The owner approved the removal on a second card. The item said that three statements hold inside each phase and fail at its edge. None of the three behaves that way.

1. Idle strands do not change the Markov trace. This holds for every $q$ at which the trace is defined, also at the edge.
2. The stability index rises along a chain of added electrons. It cannot, if an electron only adds blocks. Without that assumption the question is open; bean qou-cpb4 keeps it.
3. The functor of the confinement category preserves the trace. By the definition of that category, unfolding replaces a strand by the braid of its constituents. One nucleon strand has trace $1$. Its braid $(\sigma_0\sigma_1^{-1})^3$ has trace $1 - \frac{(q^2-1)^4(q^4+q^2+1)}{q^4(q^2+1)^2}$, which is below $1$ for every $q > 1$.

## Numbers in the paragraph on colours

Recomputed: the signs of both coefficients for 2, 3, 5 and 7 colours, the bound $41 > 21$, and the range 143 to 150, which needs a strong scale between 1 and 5 GeV and the starting energy $8.25 \times 10^{15}$ GeV. Left out, because not recomputed: 16.35 to 16.94 decades for the strong scale of the Standard Model.

## Literature, Lean

The two coefficients are those of Caswell and of Jones, cited on the page. The move makes no new claim of a result; the argument on the index is given in full on the page and has no Lean. No Lean build was run.
