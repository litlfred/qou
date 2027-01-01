*Let $R$ be a commutative ring, $q \in R$ a unit and $z \in R$. Let $H_n = H_n(R, q)$ be the Hecke algebra with generators $\sigma_1, \dots, \sigma_{n-1}$, $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$, and basis $T_w$, $w \in S_n$. Let $\mathrm{tr}_z$ be the Markov trace: the unique family of trace functions on $H_1 \subset H_2 \subset \cdots$, each restricting to the one before, with $\mathrm{tr}_z(1) = 1$ and $\mathrm{tr}_z(x \sigma_n) = z\, \mathrm{tr}_z(x)$ for $x \in H_n$. Let $\tau(x)$ be the coefficient of $T_1$ in $x$, and put $\tilde L_1 = 0$, $\tilde L_{k+1} = \sigma_k + \sigma_k \tilde L_k \sigma_k$.*

1. *For every $x \in H_n$,*

$$
  \mathrm{tr}_z(x) \;=\; \tau\bigl(x\, (1 + z \tilde L_1)(1 + z \tilde L_2) \cdots (1 + z \tilde L_n)\bigr) .
$$

2. *For a partition $\lambda$ of $n$ let $f^\lambda$ be the number of standard tableaux of shape $\lambda$, and for a cell $x$ of $\lambda$ let $c(x)$ be its content, column minus row. Then*

$$
  \det\bigl(\mathrm{tr}_z(T_v T_w)\bigr)_{v, w \in S_n}
  \;=\; \varepsilon_n \prod_{\lambda \vdash n} \Bigl( \prod_{x \in \lambda} \bigl(1 + z\, q^{c(x)} [c(x)]_q\bigr) \Bigr)^{(f^\lambda)^2} ,
$$

*where $\varepsilon_n$ is the sign of the permutation $w \mapsto w^{-1}$ of the set $S_n$, $[c]_q = q^{c-1} + q^{c-3} + \cdots + q^{1-c}$ for $c \ge 0$, and $[-c]_q = -[c]_q$.*

3. *The form $(x, y) \mapsto \mathrm{tr}_z(xy)$ on $H_n$ is perfect, that is, $x \mapsto \mathrm{tr}_z(x\, \cdot\,)$ is an isomorphism from $H_n$ to its dual, if and only if $1 + z\, q^c [c]_q$ is a unit of $R$ for every integer $c$ with $|c| \le n - 1$.*

*Nothing is assumed about $q$ beyond being a unit, so $q$ may be a root of unity.*

**Remark on the degenerate values of $z$**

By (3) the form on $H_n$ fails to be perfect over $R$ precisely when $1 + z\, q^c [c]_q \notin R^\times$ for some $c$ with $|c| \le n - 1$ (in particular whenever a factor vanishes, $z\, q^c [c]_q = -1$). When $[1]_q, \dots, [n-1]_q$ are units of $R$, the vanishing values are

$$
  z = \frac{q^{k}}{[k]_q} \qquad \text{or} \qquad z = -\frac{q^{-k}}{[k]_q}, \qquad 1 \le k \le n - 1 .
$$

The first value makes the factor of content $-k$ vanish, which occurs in every partition with more than $k$ rows, and the second makes the factor of content $k$ vanish, which occurs in every partition with more than $k$ columns. For $k = 2$ the first value is $z = q^2/[2]_q = q^3/(q^2 + 1)$, the parameter at which the trace passes to the Temperley–Lieb quotient, and the form is degenerate on $H_n$ for every $n \ge 3$.

**Remark on the case $n = 2$**

The array is $\begin{pmatrix} 1 & z \\ z & 1 + (q - q^{-1}) z \end{pmatrix}$, with determinant $1 + (q - q^{-1}) z - z^2 = (1 + qz)(1 - q^{-1} z)$. The two factors belong to the cells of content $1$ and $-1$ of the partitions $(2)$ and $(1, 1)$.

**Remark on the literature**

In [the Markov trace as a functional](#prop:markov-trace-hecke-functional) the trace is $\tau(\,\cdot\,\kappa)$ for a central element $\kappa$; (1) gives $\kappa$ in closed form. The existence of the trace $\mathrm{tr}_z$ for every $z$ is due to Ocneanu, and is in Jones \cite{jones1987}. Tolmachov and Zhylinskyi \cite{tolmachov-zhylinskyi2025} construct Markov traces from products over Jucys–Murphy elements in types $A$, $B$ and $D$ over a generic ring. For split semisimple symmetric algebras, the classical character-weight formula for the determinant of a trace form is in Geck and Pfeiffer \cite{geckpfeiffer2000}.
