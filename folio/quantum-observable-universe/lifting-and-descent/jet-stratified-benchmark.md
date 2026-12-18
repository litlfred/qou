This remark records a measurement made on the [jet-stratified reduction](#def:jet-stratified-reduction); it is not a mathematical statement, and nothing in the definition or in any proof depends on it.

The Hecke algebra $H_n(q)$ at $q = q_0 = 1.109978595642739\ldots$ (the value of $q$ enters only
through the coefficient $q - q^{-1}$ of the Hecke relation, so none of the counts below depends on it), starting from
$H_3(q)$ (3 generators) and adding 3 generators per jet level.
The rule count includes Hecke ($n$), Yang--Baxter ($\sim n$), and
far-commutativity ($\sim n^2$) relations.

| Level | Gens | Rules | Naive pairs | Strat pairs | Skipped | Speedup |
|-------|------|-------|-------------|-------------|---------|---------|
| 1 | 6 | 21 | 210 | 195 | 15 | 1.1$\times$ |
| 3 | 12 | 78 | 3,003 | 2,013 | 990 | 1.5$\times$ |
| 6 | 21 | 231 | 26,565 | 12,030 | 14,535 | 2.2$\times$ |
| 9 | 30 | 465 | 107,880 | 36,627 | 71,253 | 3.0$\times$ |
| 12 | 39 | 780 | 303,810 | 82,365 | 221,445 | 3.7$\times$ |

Pair counts exclude self-compositions ($i < j$ only, matching
$\binom{m}{2}$ convention).  Scaling exponents (fitted):
naive pairs $\sim n^{3.95}$, stratified pairs $\sim n^{3.08}$.
The pair-count speedup ratio grows linearly with level
($\approx 0.3 \cdot \text{level}$).  Wall-clock speedup at
level 12: $3.5\times$.

Caveat: the timings above evaluate a proxy monomial reduction
(rewriting against the leading right-hand-side term rather than full
$S$-polynomial linear-combination reduction).  The reported wall-clock
speedups are therefore indicative of pair-screening and
reduction-structure savings rather than full Gröbner--Shirshov
verification runtimes.
