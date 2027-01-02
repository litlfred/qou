Let $R$ be a commutative ring and $\Sigma$ a nonempty alphabet. A *Lie polynomial* is an element of the Lie subalgebra of $R\langle\Sigma\rangle$ that the letters generate. A *Lie series* is a function $S$ from words in $\Sigma$ to $R$ that agrees with a Lie polynomial on every finite set of words. Write $\langle S, u \mathbin{\sqcup\!\sqcup} v \rangle$ for the sum of $S$ over the shuffles of $u$ and $v$, counted with multiplicity.

1. Suppose that $R$ has no additive torsion: $nr = 0$ with $n \ge 1$ an integer implies $r = 0$. Then $S$ is a Lie series exactly when $S(\varnothing) = 0$ and $\langle S, u \mathbin{\sqcup\!\sqcup} v \rangle = 0$ for all nonempty words $u, v$. A polynomial is a Lie polynomial exactly when its coefficients satisfy the same condition.
2. If $R$ has additive torsion, some polynomial satisfies the condition of part 1 and is not a Lie polynomial.

For $R$ of characteristic zero, part 1 is Ree's theorem [@ree1958]. It holds over $\mathbb{Z}$ too, so no denominators are needed.
