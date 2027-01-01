Let $S_n$ act on $\{1, \dots, n\}$, with the Bruhat order $\leq$ and the longest element $w_0$, and let $\pi_w$ and
$D_w(\lambda) = \pi_w(x^\lambda)$ be as in [the Demazure-fiber functional](#meqou-foundations:prop:demazure-fiber-principal-specialisation). For
$C \subseteq \{1, \dots, n\}$ write $x^C = \prod_{i \in C} x_i$.

Let $k_1, \dots, k_r \in \{0, \dots, n\}$. A sequence $T = (C_1, \dots, C_r)$ of subsets of $\{1, \dots, n\}$ is *standard below* $w$ if there are
$$
  w \geq \tau_1 \geq \tau_2 \geq \dots \geq \tau_r \quad\text{in } S_n, \qquad C_j = \tau_j(\{1, \dots, k_j\}) .
$$
Let $B_w$ be the set of these sequences, and put $x^T = x^{C_1} \cdots x^{C_r}$.

1. *For all $k_1, \dots, k_r$, in any order, and all $w$,*
   $$
     \pi_w\Bigl(\, \prod_{j=1}^{r} x_1 x_2 \cdots x_{k_j} \Bigr) = \sum_{T \in B_w} x^T .
   $$
   *So if the $k_j$ are the column lengths of a partition $\lambda$ with $\ell(\lambda) \leq n$, then
   $D_w(\lambda) = \sum_{T \in B_w} x^T$.*
2. *If $u \leq w$, then $B_u \subseteq B_w$. The sequence of the sets $\{1, \dots, k_j\}$ is in every $B_w$.*
3. *Let $x_1, \dots, x_n$ be positive elements of an ordered commutative ring. If $u \leq w$, then*
   $$
     0 < x^\lambda \leq D_u(\lambda)(x) \leq D_w(\lambda)(x) .
   $$
   *So if $t \cdot D_{w_0}(\lambda)(x) = D_w(\lambda)(x)$, then $0 < t \leq 1$.*
4. *At $x_1 = \dots = x_n = 1$, the value of $D_w(\lambda)$ is $\lvert B_w \rvert$. The number $\lvert B_{w_0} \rvert$ is the number
   of semistandard tableaux of shape $\lambda$ with entries in $\{1, \dots, n\}$.*
