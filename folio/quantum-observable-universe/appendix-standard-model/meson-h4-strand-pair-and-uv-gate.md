*Let $R$ be a commutative ring and $q \in R^\times$. Write $[n]_q$ for the balanced quantum integer, the Chebyshev polynomial of index $n$ in $q + q^{-1}$, and $[n]_q! = [1]_q[2]_q \cdots [n]_q$.*

1. (Frame indices.) *$[4]_q! = [2]_q!\,\bigl([3]_q[4]_q\bigr)$ and $[3]_q! = [1]_q!\,\bigl([2]_q[3]_q\bigr)$* (`qFactU_four_eq_two_mul_3x4`). *In $\mathbb Q$ at $q = 2$, $[4]_q \neq [3]_q[4]_q\,[2]_q$* (`stiefel_h4_vs_h3_ne_3x4_at_two`).
2. (Three-row Schur ratios.) *For $l_3 \le l_2 \le l_1$ in $\mathbb N$, $(l_1 + 3)(l_2 + 2)(l_3 + 1) = 72$ if and only if $(l_1, l_2, l_3)$ is one of $(33,0,0)$, $(21,1,0)$, $(15,2,0)$, $(9,4,0)$, $(6,6,0)$, $(9,1,1)$, $(6,2,1)$, $(3,2,2)$* (`schur3_v4_over_v3_classical_twelve_iff`). *For every $l_3 \le l_2 \le l_1$ in $\mathbb N$, the equation*
   $$
     [l_1 + 3]_q\,[l_2 + 2]_q\,[l_3 + 1]_q = [2]_q\,[3]_q^2\,[4]_q
   $$
   *does not hold for all commutative rings $R$ and all $q \in R^\times$* (`no_schur3_v4_over_v3_eq_3x4`).
3. (Minimal tensor degree.) *Put $k_{\min}(n, a, b) = (n - 1) + 2a + b$. If $n\,(a+1)(b+1)(a+b+2) = 24$, then $k_{\min}(n, a, b) \ge 3$, with equality if and only if $(n, a, b) = (2, 0, 2)$* (`unique_min_degree_twelve_channel`).
4. (Endpoint gap.) *With $\hbar_q = 1 - q^{-1}$, $1 + (1 - q^{-1}) = 1 + \hbar_q$ and*
   $$
     q - (1 + \hbar_q) = q\,\hbar_q^2 = [2]_q - 2
   $$
   (`reeb_sub_planck_uv_eq_habiro_norm`).

Item 1 reads as follows. Ordered pairs of distinct strands in four strands have quantum index $[4]_q!/[2]_q! = [3]_q[4]_q$. The three-strand analogue is $[2]_q[3]_q$, and the ratio of the two, cleared, is $[4]_q/[2]_q$, which is not $[3]_q[4]_q$. So $[3]_q[4]_q$ arises as the four-strand index normalised by $1$, not by the three-strand index. In item 2 the left side is the cleared form of the ratio $\dim_q S^\lambda(V_4)/\dim_q S^\lambda(V_3)$ for the partition $\lambda = (l_1, l_2, l_3)$, and the right side is the cleared form of $[3]_q[4]_q$. So no three-row Schur functor has this ratio equal to $[3]_q[4]_q$ as an identity in $q$. At $q = 1$ the eight listed partitions give the integer $12$, and each fails at $q = 2$.

Part of this proposition is already in [the minimal-channel theorem](#thm:weinberg-rg-and-strange-meson-channel). Already there: the factorisation $[4]_q! = [2]_q!\,\bigl([3]_q[4]_q\bigr)$ of item 1, which is in its item 4; the conclusion of item 3, $k_{\min} \ge 3$ with equality only at $(2, 0, 2)$, which is its item 3 under the hypothesis $n \ge 2$ and $a + b \ge 2$; and the first two equalities of item 4, which are in its item 4, since $1 + G_q(0, \hbar_q) = 1 + \hbar_q$. New here: the three-strand factorisation and the inequality at $q = 2$ in item 1; all of item 2; item 3 under the hypothesis of classical dimension $12$, which also covers the triples $(4, 1, 0)$, $(4, 0, 1)$ and $(12, 0, 0)$ with $a + b < 2$, using the five-triple list of [the twelve-dimensional channel proposition](#prop:meson-twelve-dim-channels); and the last equality $q\,\hbar_q^2 = [2]_q - 2$ of item 4.

> **Scope.** $k_{\min}$ is a definition, as in the minimal-channel theorem. The readings of the products in items 1 and 2 as strand-frame indices and as Schur-functor dimension ratios are interpretations: the Lean states only the cleared polynomial identities and non-identities, and does not prove the hook-content formula. Items 1 and 2 are non-identities. They do not exclude equality at a particular $q$. The integers $12$ and $72 = 2 \cdot 3 \cdot 12$ are values at $q = 1$, not measured ratios. Reading $1 + \hbar_q$ as the ultraviolet endpoint of the meson electromagnetic term, and $q$ as a second endpoint, are selected premises; item 4 proves only the ring identity. No measured value enters.
