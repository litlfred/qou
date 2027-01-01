> *General Volume 0 foundation:* Single-degree concentration of the birthday grading on two-row standard tableau sums (and non-invariance under stabilisation) is proved in Volume 0 ([birthday grading of a tableau sum](#meqou-foundations:prop:two-row-tableau-birthday-grading)).

*Let $w$ assign to each two-row standard tableau with $n$ boxes a value in a commutative monoid, let $S$ be a finite set of such tableaux, and grade the sum $\sum_{t \in S} w(t)$ by the birthday $b(t) = |s(t)|$ of the [sign sequence](#prop:hoefsmit-is-surreal-construction) of $t$:*

$$
  \widetilde{J}(\alpha) \;=\; \sum_{t \in S,\; b(t) = \alpha} w(t).
$$

1. *The grading has one degree: $\widetilde{J}(n-1) = \sum_{t \in S} w(t)$ and $\widetilde{J}(\alpha) = 0$ for $\alpha \ne n-1$.*
2. *Two graded sums, on $n$ and on $m$ boxes, are equal exactly when the sums are equal and either $n - 1 = m - 1$ or both sums are $0$.*
3. *If a nonzero sum is computed on $n+1$ boxes and again on $n+2$ boxes, the two gradings differ.*

For the Jones polynomial, written as a sum over the tableaux of an $n$-strand braid, the birthday refinement is therefore the pair of the Jones polynomial and the strand number. By item 3 it changes when the braid is stabilised, so it is not an invariant of the closure. Fixing the strand number to the least possible one makes it an invariant, but then it is the Jones polynomial together with the braid index, and no tableau data enters.
