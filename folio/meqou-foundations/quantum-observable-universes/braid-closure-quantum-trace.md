*Let $R$ be a commutative ring, let $q \in R$ be a unit, let $d \geq 1$, and let $V = R^d$ be the free $R$-module on standard generators $e_1, \dots, e_d$. The braiding of $V$ is the operator $\check R$ on $V \otimes V$ of Jimbo \cite{jimbo1986},*

$$
  \check R(e_a \otimes e_b) =
  \begin{cases}
    q\, e_a \otimes e_a & a = b,\\
    e_b \otimes e_a + (q - q^{-1})\, e_a \otimes e_b & a < b,\\
    e_b \otimes e_a & a > b.
  \end{cases}
$$

*It satisfies $\check R^2 = (q - q^{-1})\check R + 1$, and the Hecke algebra $H_n(R, q)$ acts on $V^{\otimes n}$ by a map $\rho$ in which $\sigma_i$ is $\check R$ on the factors $i$ and $i + 1$. Let $K = \mathrm{diag}(q^{1-d}, q^{3-d}, \dots, q^{d-1})$ on $V$, let $[d] = q^{1-d} + q^{3-d} + \cdots + q^{d-1}$ be its trace, and call $\operatorname{qtr}_n(x) = \operatorname{Tr}\bigl(K^{\otimes n}\rho(x)\bigr)$ the* quantum trace *of $x \in H_n(R, q)$.*

*Close a braid word $\beta$ on $n$ strands to a link diagram. Label its edges by $1, \dots, d$. A crossing $\sigma_i^{\pm 1}$ whose strands enter with the labels $(a, a')$ and leave with the labels $(c, c')$, both read from left to right, weighs the coefficient of $e_a \otimes e_{a'}$ in $\check R^{\pm 1}(e_c \otimes e_{c'})$, and a closing arc with the label $a$ weighs $q^{2a - 1 - d}$. The* state sum *of the closure is the sum over all labellings of the product of the weights.*

1. *The state sum of the closure of $\beta$ is the quantum trace $\operatorname{qtr}_n(\beta)$.*
2. *For all $x, y \in H_n(R, q)$, $\operatorname{qtr}_n(xy) = \operatorname{qtr}_n(yx)$, and in $H_{n+1}(R, q)$*
$$
  \operatorname{qtr}_{n+1}(x) = [d]\operatorname{qtr}_n(x), \qquad
  \operatorname{qtr}_{n+1}(x\,\sigma_n) = q^{d}\operatorname{qtr}_n(x), \qquad
  \operatorname{qtr}_{n+1}(x\,\sigma_n^{-1}) = q^{-d}\operatorname{qtr}_n(x).
$$
3. *If $z \in R$ satisfies $z\,[d] = q^{d}$ and $\mathrm{tr}$ is a Markov trace on the algebras $H_n(R, q)$ with parameter $z$, then $\operatorname{qtr}_n(x) = [d]^n\,\mathrm{tr}(x)$ for every $x \in H_n(R, q)$. Such a $z$ and $\mathrm{tr}$ exist exactly when $[d]$ is a unit of $R$.*

For $d = 2$ the parameter is $z = q^2/[2]_q = q^3/(q^2 + 1)$, the value of [the Markov trace of the framework](#thm:jones-markov-trace). Items 1 and 2 ask nothing of $[d]$. They hold also where it is zero, for instance at a root of unity, and there the closed diagrams still have values although the normalised trace does not exist. By item 2 the number $q^{-d\,w(\beta)}\operatorname{qtr}_n(\beta)$, with $w(\beta)$ the exponent sum, does not change under conjugation of $\beta$ or under adding a strand with one crossing of either sign. This is the link invariant that Vladimir Turaev \cite{turaev1988} drew from the braiding of $V$.
