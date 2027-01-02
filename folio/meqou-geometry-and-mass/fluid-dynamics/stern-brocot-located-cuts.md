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

4. *Start with the pair $(1, 1)$. A finite word in the letters $\mathsf{R}, \mathsf{L}$ is a product of these matrices, and it takes $(1,1)$ to a pair of coprime positive integers. For all integers $m, n \geq 1$ there is exactly one finite word whose pair $(a, b)$ satisfies $a/b = m/n$.*
5. *Replace $\mathsf{R}, \mathsf{L}$ by $\mathsf{R}_q, \mathsf{L}_q$ with $q$ the variable of the ring $R[[q]]$ of power series. The word $w$ now gives a pair $(a_w, b_w)$ of polynomials, $b_w$ has constant term $1$, and $[w]_q = a_w / b_w \in R[[q]]$ is the $q$-deformed rational number of $w$. If two words begin with the same $N$ letters, their power series agree modulo $q^N$.*
6. *Let $x, y > 0$ be elements of a linearly ordered commutative ring whose ratio is irrational: $nx = my$ for integers $m, n \geq 0$ only if $m = n = 0$. Then there is exactly one power series $[x/y]_q \in R[[q]]$ with this property: for every $N$ there is an interval with rational or infinite endpoints that contains $x/y$, such that $[w]_q \equiv [x/y]_q$ modulo $q^N$ for every word $w$ whose rational number lies in the interval.*

*Over $\mathbb{Q}$, for any infinite word $w \in \{\mathsf{L}, \mathsf{R}\}^{\mathbb{N}}$, set $\begin{pmatrix} a_N & b_N \\ c_N & d_N \end{pmatrix} = \mathsf{L}\,w_0 \cdots w_{N-1}$. Then $a_N d_N - b_N c_N = 1$, the lower brackets $b_N / d_N$ are non-decreasing, the upper brackets $a_N / c_N$ are non-increasing, and*
$$
  \frac{a_N}{c_N} - \frac{b_N}{d_N} \;=\; \frac{1}{c_N d_N} \;\le\; \frac{1}{N + 1}.
$$
*Consequently, the Lawvere cut \cite{lawvere1973} whose lower probes lie below some $b_N / d_N$ and whose upper probes lie above some $a_N / c_N$ is located. By contrast, Conway's genetic sum on Stern--Brocot parents \cite{conway1976} does not preserve addition: $1/3 = \{0 \mid 1/2\}$ yields the genetic interval $(1/3, 5/6)$ whose least-denominator rational is $1/2 \neq 2/3$.*

**Scope.** Enriched cuts are due to Lawvere \cite{lawvere1973}, the tree to Stern and Brocot, and the $q$-matrices, the $q$-deformed rational numbers and their stabilisation at irrational numbers to Morier-Genoud and Ovsienko. Items 1–6 hold over every commutative ring $R$. The only division is in item 5, by power series with constant term $1$.
