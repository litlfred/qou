Let $R$ be a commutative ring and write a projective pair $(a, b)$ for the quotient $a/b$, so that no field of fractions is assumed. Set

$$
  \mathsf{R} = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix},
  \qquad
  \mathsf{L} = \begin{pmatrix} 1 & 0 \\ 1 & 1 \end{pmatrix},
  \qquad
  \mathsf{J} = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix},
$$

the translation $x \mapsto 1 + x$, the mediant step $x \mapsto x/(1+x)$, and the inversion $x \mapsto 1/x$. For $q \in R$ set $\mathsf{R}_q = \begin{pmatrix} q & 1 \\ 0 & 1 \end{pmatrix}$, $\mathsf{L}_q = \begin{pmatrix} q & 0 \\ q & 1 \end{pmatrix}$, and let $\mathsf{L}_q^{\natural} = \begin{pmatrix} 1 & 0 \\ -q & q \end{pmatrix}$ be the adjugate of $\mathsf{L}_q$.

**Proposition.** *Over every commutative ring $R$:*

1. *$\mathsf{R}\,\mathsf{L}^{-1}\mathsf{R} = \mathsf{L}^{-1}\mathsf{R}\,\mathsf{L}^{-1}$, and $\mathsf{R}\mathsf{L} \neq \mathsf{L}\mathsf{R}$ whenever $R$ is nontrivial.*
2. *$\mathsf{J}^2 = 1$ and $\mathsf{J}\mathsf{L}\mathsf{J} = \mathsf{R}$.*
3. *$\mathsf{R}_q \mathsf{L}_q^{\natural} \mathsf{R}_q = \mathsf{L}_q^{\natural} \mathsf{R}_q \mathsf{L}_q^{\natural}$ and $\mathsf{L}_q \mathsf{L}_q^{\natural} = q \cdot 1$.*

4. *Start with the pair $(1, 1)$. A finite word in the letters $\mathsf{R}, \mathsf{L}$ is a product of these matrices, and it takes $(1,1)$ to a pair of coprime positive integers. For all integers $m, n \geq 1$ there is exactly one finite word whose pair $(a, b)$ satisfies $a/b = m/n$.*
5. *Replace $\mathsf{R}, \mathsf{L}$ by $\mathsf{R}_q, \mathsf{L}_q$ with $q$ the variable of the ring $R[[q]]$ of power series. The word $w$ now gives a pair $(a_w, b_w)$ of polynomials, $b_w$ has constant term $1$, and $[w]_q = a_w / b_w \in R[[q]]$ is the $q$-deformed rational number of $w$. If two words begin with the same $N$ letters, their power series agree modulo $q^N$.*
6. *Let $x, y > 0$ be elements of a linearly ordered commutative ring whose ratio is irrational: $nx = my$ for integers $m, n \geq 0$ only if $m = n = 0$. Then there is exactly one power series $[x/y]_q \in R[[q]]$ with this property: for every $N$ there is an interval with rational or infinite endpoints that contains $x/y$, such that $[w]_q \equiv [x/y]_q$ modulo $q^N$ for every word $w$ whose rational number lies in the interval.*

*Over $\mathbb{Q}$, let $w \in \{\mathsf{L}, \mathsf{R}\}^{\mathbb{N}}$ be an infinite word and let $\begin{pmatrix} a_N & b_N \\ c_N & d_N \end{pmatrix} = \mathsf{L}\,w_0 \cdots w_{N-1}$. Then $a_N d_N - b_N c_N = 1$, the brackets $b_N/d_N$ are non-decreasing and the brackets $a_N/c_N$ are non-increasing in $N$ (at each step one of them is unchanged), and*

$$
  \frac{a_N}{c_N} - \frac{b_N}{d_N} = \frac{1}{c_N d_N} \le \frac{1}{N+1}.
$$

*Consequently the Lawvere cut whose lower probes lie below some $b_N/d_N$ and whose upper probes lie above some $a_N/c_N$ is located.*

**Remarks on the construction**

Item 1 is the braid relation of $B_3$ under $\sigma_1 \mapsto \mathsf{R}$, $\sigma_2 \mapsto \mathsf{L}^{-1}$, and item 3 is the same relation in the reduced Burau representation at $t = -q$, which sends $\sigma_1 \mapsto \mathsf{R}_q$ and $\sigma_2 \mapsto \mathsf{L}_q^{\natural}$; with $\mathsf{L}_q^{-1}$ in place of the adjugate the relation holds only up to the scalar $q$. Item 2 says that inversion exchanges the two legs of a cut: it conjugates the mediant step into the translation and reverses the order.

The staged cut of the second part is a [staged rational Lawvere cut](#thm:staged-surreal-lawvere-cuts) whose birthday at stage $N$ is the word length $N + 1$ and whose locatedness needs no completeness axiom, because the Farey width $1/(c_N d_N)$ is bounded explicitly.

Stern–Brocot birthdays are not compatible with Conway's genetic arithmetic \cite{conway1976}. In the Stern–Brocot tree $1/3 = \{0 \mid 1/2\}$, so the genetic sum $1/3 + 1/3 = \{1/3 \mid 5/6\}$; the interval $(1/3, 5/6)$ contains no integer and contains $1/2$, while $2/3$ has no representation with denominator at most $2$. The least-denominator filler of the genetic gap is therefore $1/2 \neq 2/3$. Arithmetic on Stern–Brocot words requires a bilinear rather than genetic recursion.

**Sources**

Enriched cuts are due to Lawvere \cite{lawvere1973}, the tree to Stern and Brocot, and the $q$-matrices, the $q$-deformed rational numbers and their stabilisation at irrational numbers to Morier-Genoud and Ovsienko. Items 1–6 hold over every commutative ring $R$. The only division is in item 5, by power series with constant term $1$.
