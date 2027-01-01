*Let $R$ be a commutative ring, and set*
$$
  \mathsf{R} = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}, \qquad
  \mathsf{L} = \begin{pmatrix} 1 & 0 \\ 1 & 1 \end{pmatrix}, \qquad
  \mathsf{J} = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix},
$$
*together with, for $q \in R$, $\mathsf{R}_q = \begin{pmatrix} q & 1 \\ 0 & 1 \end{pmatrix}$, $\mathsf{L}_q = \begin{pmatrix} q & 0 \\ q & 1 \end{pmatrix}$, and the adjugate $\mathsf{L}_q^{\natural} = \begin{pmatrix} 1 & 0 \\ -q & q \end{pmatrix}$. Then:*

1. *$\mathsf{R}\,\mathsf{L}^{-1}\mathsf{R} = \mathsf{L}^{-1}\mathsf{R}\,\mathsf{L}^{-1}$, and $\mathsf{R}\mathsf{L} \neq \mathsf{L}\mathsf{R}$ whenever $R$ is nontrivial.*
2. *$\mathsf{J}^2 = 1$ and $\mathsf{J}\mathsf{L}\mathsf{J} = \mathsf{R}$.*
3. *$\mathsf{R}_q \mathsf{L}_q^{\natural} \mathsf{R}_q = \mathsf{L}_q^{\natural} \mathsf{R}_q \mathsf{L}_q^{\natural}$ and $\mathsf{L}_q \mathsf{L}_q^{\natural} = q \cdot 1$.*

*Over $\mathbb{Q}$, for any infinite word $w \in \{\mathsf{L}, \mathsf{R}\}^{\mathbb{N}}$, set $\begin{pmatrix} a_N & b_N \\ c_N & d_N \end{pmatrix} = \mathsf{L}\,w_0 \cdots w_{N-1}$. Then $a_N d_N - b_N c_N = 1$, the lower brackets $b_N / d_N$ are non-decreasing, the upper brackets $a_N / c_N$ are non-increasing, and*
$$
  \frac{a_N}{c_N} - \frac{b_N}{d_N} \;=\; \frac{1}{c_N d_N} \;\le\; \frac{1}{N + 1}.
$$
*Consequently, the Lawvere cut \cite{lawvere1973} whose lower probes lie below some $b_N / d_N$ and whose upper probes lie above some $a_N / c_N$ is located. By contrast, Conway's genetic sum on Stern--Brocot parents \cite{conway1976} does not preserve addition: $1/3 = \{0 \mid 1/2\}$ yields the genetic interval $(1/3, 5/6)$ whose least-denominator rational is $1/2 \neq 2/3$.*

**Scope.** Enriched cuts are due to Lawvere \cite{lawvere1973}, the tree to Stern and Brocot, and the $q$-matrices to Morier-Genoud and Ovsienko. What is established here is the division-free matrix package over an arbitrary commutative ring, the counterexample, and the locatedness of every Stern--Brocot cut. That every positive rational is reached by exactly one finite word, and the stabilisation of $q$-deformed limits for irrational arguments, lie outside the results of this proposition.
