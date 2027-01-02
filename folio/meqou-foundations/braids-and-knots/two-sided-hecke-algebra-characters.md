Let $H = H^d_{m,n}(t)$ be [the two-sided Hecke algebra](#prop:two-sided-hecke-algebra-on-mixed-tensors), for $m$ strands in one direction and $n$ in the other. We give a list of elements on which a character is determined, and the values there of the characters of the simple modules $M_\gamma$ of that page. For $d \ge m + n$ and generic $q$ these are all the simple modules; for smaller $d$ in general they are not.

*The standard elements.* Put $e_1 = e$ and, for $1 \le k < \min(m, n)$,
$$
  e_{k+1} = g_{m-k}\,(g^*_k)^{-1}\; e_k\; g^*_k\,g_{m-k}^{-1} .
$$
So $e_k$ joins the strand $m + 1 - k$ of the first kind to the strand $k$ of the second. Let $0 \le h \le \min(m, n)$, let $a = (a_1, \dots, a_s)$ be a sequence of positive integers with sum $m - h$, and $b = (b_1, \dots, b_u)$ one with sum $n - h$. Divide the strands $1, \dots, m-h$ of the first kind into consecutive blocks of $a_1, \dots, a_s$ strands, and the strands $h+1, \dots, n$ of the second kind into blocks of $b_1, \dots, b_u$ strands. The standard element is
$$
  T_{a,b} = \Big( \prod g_i \Big)\; e_1 e_2 \cdots e_h\; \Big( \prod (g^*_j)^{-1} \Big) ,
$$
where the products are over the $i$ for which the strands $i$, $i+1$ lie in one block, and the $j$ likewise, with increasing index from left to right.

1. *Let $R$ be a commutative ring in which $t$ and $[d]_t$ are units, and let $\chi, \chi' : H \to X$ be linear maps to an $R$-module with $\chi(xy) = \chi(yx)$ and $\chi'(xy) = \chi'(yx)$ for all $x, y$. If $\chi = \chi'$ on all $T_{a,b}$, then $\chi = \chi'$.*

For parts 2 and 3 let $K$ be a field of characteristic $0$, $q \in K^\times$ not a root of unity, $t = q^2$ and $d \ge 1$. For a staircase $\gamma \in \Gamma_{m,n}$ let $\chi_\gamma$ be the character of the simple module $M_\gamma$.

*Symmetric functions.* For $k \ge 1$ and $x = (x_1, \dots, x_d)$ let
$$
  p_k(x; t) = \sum_{\kappa} t^{\,k - \ell(\kappa)}\,(t-1)^{\ell(\kappa) - 1}\, x^\kappa , \qquad p_{-k}(x; t) = p_k(x^{-1}; t^{-1}) ,
$$
where $\kappa$ runs over the sequences of $d$ non-negative integers with sum $k$, and $\ell(\kappa)$ is the number of its non-zero entries. The rational Schur function of a staircase $\gamma$ is $s_\gamma(x) = (x_1 \cdots x_d)^{-c}\, s_{\gamma + c}(x)$ for any $c$ with $\gamma_x + c \ge 0$ for all $x$, where $s_{\gamma + c}$ is the Schur polynomial of the partition with the parts $\gamma_x + c$.

2. *For all $x_1, \dots, x_d \in K^\times$*
$$
  [d]_t^{\,h}\; \prod_i p_{a_i}(x; t)\, \prod_j p_{-b_j}(x; t) = \sum_{\gamma \in \Gamma_{m,n}} \chi_\gamma(T_{a,b})\; s_\gamma(x) .
$$

*Broken rim hooks.* We draw a staircase as a diagram in which row $x$ contains the boxes in the columns $\le \gamma_x$, and the rows get longer from the bottom to the top. For staircases $\delta \le \gamma$ the difference $\gamma/\delta$ is a finite set of boxes. It is a *broken rim hook* if it contains no $2 \times 2$ block. Two boxes are neighbours if they share an edge. The connected components are then border strips. Let $\nu$ be their number, and with $\mathrm{row}$ and $\mathrm{col}$ for the numbers of their rows and columns we put
$$
  \mathrm{wt}_t(\gamma/\delta) = (t-1)^{\nu - 1} \prod_{\text{components}} (-1)^{\mathrm{row} - 1}\, t^{\,\mathrm{col} - 1} .
$$

3. *For all $\gamma \in \Gamma_{m,n}$*
$$
  \chi_\gamma(T_{a,b}) = [d]_t^{\,h} \sum\ \prod_{\text{steps}} \mathrm{wt} ,
$$
*where the sum is over all ways to go from $\gamma$ to the staircase $0$ in $s + u$ steps: in step $i \le s$ a broken rim hook with $a_i$ boxes is removed, with the weight $\mathrm{wt}_t$, and in step $s + j$ a broken rim hook with $b_j$ boxes is added, with the weight $\mathrm{wt}_{t^{-1}}$.*

So again a character value is a sum over shapes, and no matrix of the action is needed. The order of the parts of $a$, and of the parts of $b$, does not matter, since the left side in part 2 does not depend on it and the $s_\gamma$ are linearly independent.

*Examples.* Let $m = n = 1$ and $d \ge 2$, and let $\gamma = (-1, 0, \dots, 0, 1)$. For $h = 0$ there is only one way: the box of the top row is removed, and then the box of the bottom row is added. So $\chi_\gamma(1) = 1$. For $h = 1$ there is no way from $\gamma$ to $0$ in $0$ steps, so $\chi_\gamma(e) = 0$. For $\gamma = 0$ one box can be removed in the bottom row and added again, so $\chi_0(1) = 1$, and $\chi_0(e) = [d]_t$. For $n = 0$ part 3 is the rule for the Hecke algebra \cite{ram1991}, with $g_i = q\,\sigma_i$.

**Earlier work.** Parts 2 and 3 are due to Halverson. He works over $\mathbb{C}(q)$, with partitions for $a$ and $b$. Part 2 is his Frobenius formula \cite{halverson1996}. Part 3 is \cite[Thm. 3.5]{halverson1995} for $h = 0$ and (1.4) there for $h > 0$, for $d \ge m + n$. The proof is the same for all $d$ and for every $q$ that is not a root of unity. Part 1 is stated for characters in \cite[Thm. 1.4]{halverson1995}. Part 1 for one Hecke algebra, that is for $n = 0$, is a theorem of Geck and Pfeiffer \cite{geckpfeiffer2000}.
