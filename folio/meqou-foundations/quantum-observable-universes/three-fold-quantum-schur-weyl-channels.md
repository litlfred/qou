*Let $V$ be the $N$-dimensional vector representation of $\mathcal{U}_q(\mathfrak{gl}_N)$, with $q \in \mathbb{C}^{\times}$ not a root of unity. In the decomposition of $V^{\otimes 3}$ by [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality) with $H_3(q)$, the modules labelled by $(3)$, $(2,1)$, and $(1^3)$ (the symmetric channel, mixed channel, and exclusion channel) have dimensions $\binom{N+2}{3}$, $2\binom{N+1}{3}$, and $\binom{N}{3}$ and occur with multiplicities $1$, $2$, and $1$, so that*

$$
  N^3 \;=\; \binom{N+2}{3} + 2 \cdot 2\binom{N+1}{3} + \binom{N}{3}.
$$

*The exclusion-channel module $V_{(1^3)}$ is zero if and only if $N < 3$. For $N = 3$ the three modules have dimensions $10$, $8$, and $1$, with $10 \cdot 1 + 8 \cdot 2 + 1 \cdot 1 = 27 = 3^3$; moreover $N = 3$ is the unique $N$ for which $\dim V_{(3)} = 10$, and the unique $N$ for which $\dim V_{(1^3)} = 1$.*

By [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality), $\mathcal{U}_q(\mathfrak{gl}_N)$ and $H_n(q)$ are mutual centralisers on $V^{\otimes n}$, which splits over the partitions of $n$ with at most $N$ rows. At $n = 3$ and $N = 3$:

| $\lambda \vdash 3$ | $\dim V_\lambda^{\mathfrak{gl}_3}$ | $\dim S^\lambda_{H_3}$ | Channel |
|---|---|---|---|
| $(3)$ | $10$ | $1$ | symmetric channel |
| $(2,1)$ | $8$ | $2$ | mixed channel |
| $(1^3)$ | $1$ | $1$ | exclusion channel |

The dimensions $(1, 2, 1)$ of the irreducible $H_3(q)$-modules $S^\lambda$ are the *multiplicities* of the $\mathcal{U}_q(\mathfrak{gl}_N)$ irreps, not the dimensions of those irreps.

**The $N = 2$ row-cap obstruction.** When $\dim V = 2$, the decomposition is $V^{\otimes 3} \cong V_{(3)} \otimes S^{(3)} \oplus V_{(2,1)} \otimes S^{(2,1)}$ with $4 \cdot 1 + 2 \cdot 2 = 8 = 2^3$, and the exclusion channel $(1^3)$ is absent because three rows exceed $N = 2$. No $q$ that is not a root of unity restores it: the row cap is $\ell(\lambda) \le \dim V$, and the dimensions do not depend on $q$. For $\dim V = 2$ and the same $q$, the quantum trace of the action divided by $[2]_q^{\,n}$ is the Markov trace with $z = q^3/(q^2 + 1)$, the kernel of the action is exactly the trace radical (the blocks with three or more rows), and the image has dimension the Catalan number ([Jones--Markov trace](#thm:jones-markov-trace)).

**Scope.** The channel arithmetic closes for every $N$ via Worpitzky's identity $N^3 = \binom{N+2}{3} + 4\binom{N+1}{3} + \binom{N}{3}$, with $8 = 4 + 4 + 0$ at $N = 2$ and $27 = 10 + 16 + 1$ at $N = 3$, so the $N = 2$ deficit sits precisely in the vanishing exclusion channel. The two pinning implications ($\dim V_{(3)} = 10 \Rightarrow N = 3$ and $\dim V_{(1^3)} = 1 \Rightarrow N = 3$) run from a given channel dimension to $N = 3$; supplying a construction whose fundamental fibre space has $N = 3$ (for example via a multi-fibre groupoid or an octonionic $G_2$-stabiliser complex triple \cite{gunaydin-gursey1973}) is an external input, not proved by this proposition.
