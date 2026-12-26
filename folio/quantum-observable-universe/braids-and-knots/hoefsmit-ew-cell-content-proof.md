Each $\sigma_i$ has two eigenvalues, $q$ and $-q^{-1}$, so it splits
the algebra into a symmetric and an antisymmetric part by a pair of
complementary idempotents. Because the three elements commute, these three
splittings can be made at once, and the eight ways of choosing a side for each
element give eight pieces that are again complementary idempotents. Items 2
and 3 are this observation; item 1 says why the three elements commute in
$B_6$, and item 4 is a count on a two-strand braid. Item 5 is a count of
tableaux, made by building them up one domino at a time.

(1) $\sigma_i$ exchanges strands $i$ and $i+1$, so $\sigma_1, \sigma_3, \sigma_5$
act on $\{1,2\}$, $\{3,4\}$, $\{5,6\}$. These sets are pairwise disjoint and
their union is $\{1, \dots, 6\}$. Generators whose indices differ by at least
$2$ commute in the braid group, which is why the triple is far-commuting.

(2) For one $\sigma$ satisfying $\sigma^2 = (q - q^{-1})\sigma + 1$, put
$e^s = (\sigma + q^{-1})/[2]_q$ and $e^a = (q - \sigma)/[2]_q$; these make
sense because $[2]_q$ is invertible. Their sum is
$(q + q^{-1})/[2]_q = 1$. Their product is
$-[2]_q^{-2}(\sigma - q)(\sigma + q^{-1}) =
-[2]_q^{-2}\bigl(\sigma^2 - (q - q^{-1})\sigma - 1\bigr) = 0$, by the Hecke
relation. From $e^s + e^a = 1$ and $e^s e^a = 0$ it follows that
$e^s = e^s(e^s + e^a) = (e^s)^2$, and likewise for $e^a$. Now take the three
commuting elements. A product of commuting idempotents is idempotent, so each
$E(\epsilon_1, \epsilon_2, \epsilon_3)$ is idempotent. Two different patterns
differ in some slot $j$, and the product of the two $E$'s then contains the
factor $e^s(\sigma_{2j-1})e^a(\sigma_{2j-1}) = 0$, so they are orthogonal.
Expanding $\prod_{j}\bigl(e^s(\sigma_{2j-1}) + e^a(\sigma_{2j-1})\bigr) = 1$
gives the sum of all eight patterns, so the sum is $1$.

(3) Subtract $E(s,s,s)$ and $E(a,a,a)$ from both sides of the sum in (2).

(4) In $B_2$ the generator $\sigma$ induces the transposition of the two
endpoints, so $\sigma^{2k}$ induces the identity. The components of a braid
closure are the cycles of the induced permutation, so the closure has two
components. The writhe is the exponent sum, $2k$.

(5) Let $T$ have $k$ in the cell $(i,j)$ and $k+1$ in the cell $(i',j')$. If the cells lie in one row, they are adjacent, because the entry of a cell between them would lie strictly between $k$ and $k+1$; so $d_k = 1$. In the same way $d_k = -1$ when they lie in one column. Suppose now $i \neq i'$ and $j \neq j'$, which is the case where exchanging $k$ and $k+1$ gives a standard tableau again. The two cells are not ordered in both coordinates, since then the cell completing their rectangle would carry an entry strictly between $k$ and $k+1$. So $i < i'$ and $j > j'$, or the reverse, and $|d_k| \geq 2$. This proves the equivalence.

For the count, let $N_{\epsilon}(\mu)$ be the number of standard tableaux of shape $\mu$ with $2m$ cells whose axial distances at $1, 3, \dots, 2m-1$ are $\epsilon = (\epsilon_1, \dots, \epsilon_m)$. Removing the entries $2m$ and $2m-1$ from such a tableau leaves a standard tableau of a shape with $2m-2$ cells and the pattern $\epsilon' = (\epsilon_1, \dots, \epsilon_{m-1})$. The two removed cells form a horizontal domino when $\epsilon_m = 1$ and a vertical one when $\epsilon_m = -1$, and any domino of the right kind whose removal leaves a Young diagram can be put back. Hence

$$
  N_{\epsilon}(\mu) \;=\; \sum_{\nu} N_{\epsilon'}(\nu), \qquad N_{()}(\varnothing) = 1,
$$

over the $\nu$ obtained from $\mu$ by removing a horizontal ($\epsilon_m = 1$) or a vertical ($\epsilon_m = -1$) domino. Equivalently, the tableaux with pattern $\epsilon$ are the ways to build up a Young diagram by adding dominoes, the $i$-th one horizontal or vertical according to $\epsilon_i$. Starting from the empty diagram:

- after $(s)$ the shape is $(2)$. After $(s,s)$ it is $(4)$ or $(2,2)$, and after $(s,a)$ it is $(2,1,1)$, one way each.
- A horizontal domino can be added to $(4)$ in two ways, giving $(6)$ and $(4,2)$, and to $(2,2)$ in two ways, giving $(4,2)$ and $(2,2,2)$. So $(s,s,s)$ occurs $4$ times.
- A vertical domino can be added to $(4)$ in one way, giving $(4,1,1)$, and to $(2,2)$ in two ways, giving $(3,3)$ and $(2,2,1,1)$. So $(s,s,a)$ occurs $3$ times.
- A horizontal domino can be added to $(2,1,1)$ in one way, giving $(4,1,1)$. So $(s,a,s)$ occurs once.
- A vertical domino can be added to $(2,1,1)$ in two ways, giving $(2,2,2)$ and $(2,1,1,1,1)$. So $(s,a,a)$ occurs $2$ times.

Reflecting every diagram in the diagonal exchanges $s$ and $a$. So $(a,a,a)$, $(a,a,s)$, $(a,s,a)$ and $(a,s,s)$ occur $4$, $3$, $1$ and $2$ times. The sum of the eight numbers is $20$, and by the equivalence these are all the tableaux in question. $\square$
