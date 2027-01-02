Let $\mathcal{C}$ be a pivotal monoidal category with sums of morphisms and finite direct sums, such that $\otimes$ is additive in each variable. Closed diagrams are the elements of the commutative ring $K = \operatorname{End}(\mathbf{1})$, and $\operatorname{tr}$ is the right trace with values in $K$. Let the *cable* be a direct sum $F = F_1 \oplus \dots \oplus F_r$ of objects, the *channels*, and let $d_i = \operatorname{tr}(\mathrm{id}_{F_i})$. Consider pieces that act on each channel by a closed diagram to the left of the strand: $A$ acts on $F_i$ by $a_i \in K$, and $B$ acts on $F_i$ by $b_i \in K$. In a braided category the side does not matter.

*(a) $\operatorname{tr}(\mathrm{id}_F) = \sum_id_i$, $\operatorname{tr}(A) = \sum_id_ia_i$, $\operatorname{tr}(B) = \sum_id_ib_i$ and $\operatorname{tr}(AB) = \sum_id_ia_ib_i$.*

*(b) Twice the defect of the gluing formula is a covariance over the channels:*
$$
  2\,\bigl(\operatorname{tr}(\mathrm{id}_F)\operatorname{tr}(AB) - \operatorname{tr}(A)\operatorname{tr}(B)\bigr) = \sum_{i,j}d_id_j\,(a_i - a_j)(b_i - b_j) .
$$

*(c) If one of the pieces acts by the same closed diagram on all channels, then $\operatorname{tr}(\mathrm{id}_F)\operatorname{tr}(AB) = \operatorname{tr}(A)\operatorname{tr}(B)$.*

With one channel this is the usual formula for gluing along a simple object: if $\operatorname{tr}(\mathrm{id}_F)$ is a unit, then $\operatorname{tr}(-)/\operatorname{tr}(\mathrm{id}_F)$ of the glued diagram is the product of the values of the two pieces. With two channels it can fail. For $d_1 = d_2 = 1$ and $a = b = (1, 0)$ the left side of (c) is $2$ and the right side is $1$.

*The sign of the defect.* Suppose that the numbers $d_i, a_i, b_i$ lie in a totally ordered ring, that $d_i \ge 0$, and that $a$ and $b$ have the same order: $(a_i - a_j)(b_i - b_j) \ge 0$ for all $i, j$. Then the defect is not negative. This is Chebyshev's sum inequality.

[The cut of a Markov trace through a cable](#prop:cut-of-markov-trace-through-cable) is about one block at a time, for pieces that may act inside the block by a matrix. Here the pieces act on every block by a number, and the sum runs over the blocks.
