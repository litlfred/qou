Out of the many Wedderburn--Artin partitions of the $3A$-strand Hecke algebra $H_{3A}(q)$, the macroscopic Markov trace $\mathrm{tr}_M$ of the canonical atom braid concentrates on a small subset of "active" partitions. For $^4\mathrm{He}$ ($A = 4$, $12$ strands) the :refterm[two-row stratum]{#two-row-stratum} carries the whole trace: every Markov weight $y_\lambda$ with three or more rows vanishes, so the $70$ partitions of $12$ outside the stratum contribute exactly $0$, the sign block $(1^{12})$ included ([two-row dominance](#prop:he4-two-row-dominance)). At $q_0$ the largest signed shares of $\mathrm{tr}_M$ are $(12)$ at $+85.4\%$, $(9,3)$ at $+64.4\%$, $(11,1)$ at $-40.9\%$ and $(8,4)$ at $-31.7\%$.

**Bound on the active set.**
*Let $A \ge 2$, let $q$ and all $1 - q^m$, $m \ne 0$, be units of a commutative ring, and let $z = q^3/(q^2+1)$. For every element $x$ of $H_{3A}(q)$, in particular for the image of every braid on $3A$ strands, the blocks with more than $A$ rows contribute $0$ to the Markov trace of $x$:*

$$
  \mathrm{supp}\bigl(\mathrm{tr}_M\text{-active set}\bigr)
  \;\subseteq\;
  \bigl\{\, \lambda \vdash 3A \;:\; \ell(\lambda) \le A \,\bigr\}
  \;=\;
  \bigl\{\, \lambda \vdash 3A \;:\; K_{\lambda,\,(3^A)} > 0 \,\bigr\},
$$

*where $K_{\lambda,\,(3^A)}$ is the Kostka multiplicity of $\lambda$ in $[3]^{\otimes A}$ and $\ell(\lambda)$ is the number of rows.*

*Proof.* At $z = q^3/(q^2+1)$ the Markov weight of every diagram with more than two rows is $0$, and $2 \le A$. For the equality of the two sets, a partition of $3A$ dominates $(3^A)$ exactly when it has at most $A$ parts, and $K_{\lambda\mu} > 0$ exactly when $\lambda$ dominates $\mu$. $\square$

The bound comes from the weights of the trace alone, and the trace satisfies the stronger bound $\ell(\lambda) \le 2$. It does not use how the braid is built from nucleons. The case $A = 1$ is not covered.

**A reading, not used above.** One may picture the braid of a nucleus as factoring through $(H_3)^{\otimes A} \hookrightarrow H_{3A}$, with each nucleon in the one-row block $[3]$. The Littlewood--Richardson support of $[3]^{\otimes A}$ is then the set on the right. That the braid factors in this way is not shown, and crossings between nucleons do not lie in $(H_3)^{\otimes A}$.

**The $^4\mathrm{He}$ ($A = 4$) fusion computation**

Direct enumeration of the Kostka multiplicities $K_{\lambda,\,(3,3,3,3)}$ gives the decomposition of $[3]^{\otimes 4}$: the two-row components are

$$
  [12] \,\oplus\, 3\,[11,1] \,\oplus\, 6\,[10,2] \,\oplus\, 10\,[9,3]
  \,\oplus\, 11\,[8,4] \,\oplus\, 9\,[7,5] \,\oplus\, 4\,[6,6],
$$

together with the unique minimal-length rectangular component $[4,4,4]$ (multiplicity $1$) and $26$ further components with three or four rows, for $34$ non-vanishing components in total. The remaining $43$ partitions of $12$ — exactly those with five or more rows — have Kostka multiplicity $0$ and lie outside the fusion support.

Comparison with the observed fingerprint:

1. **Support exclusion.** Every partition with $\ell(\lambda) > 4$ is outside the fusion support; consistently, the sign block $(1^{12})$ contributes exactly $0$.
2. **Two-row concentration is compatible but not implied.** The fusion multiplicities are largest along the two-row strip ($10$ at $(9,3)$, $11$ at $(8,4)$), but three-row components such as $(8,3,1)$ also sit inside the fusion support (multiplicity $15$). They contribute $0$ to the trace only because their Markov weights $y_\lambda$ vanish. The fusion support says which blocks the product contains; the concentration onto the two-row stratum comes from the weights of the trace itself, not from the fusion bound.
3. **The $(4,4,4)$ block.** The fusion generates exactly one copy of $(4,4,4)$, identifying it as the unique minimal-length rectangular block inside the active set.

**Active-set truncation**

The Markov trace of any element of $H_{3A}(q)$, $A \ge 2$, may be computed on the blocks with at most $A$ rows, and even on the two-row stratum, without loss. This concerns the trace; it says nothing about operators on the blocks whose weight is $0$.
