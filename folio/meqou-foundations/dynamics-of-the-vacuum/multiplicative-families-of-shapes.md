A *shape* is a Young diagram. Write $\square$ for the shape with one box, and $\mu \nearrow \nu$ if $\nu$ is $\mu$ with one box added.

*Let $c$ give each shape a number $c_\mu \in \{0, 1, 2, \dots\}$ such that $c_\square = 1$ and*
$$
  c_\mu = \sum_{\nu\,:\,\mu \nearrow \nu} c_\nu \qquad\text{for every shape } \mu .
$$
*Then there are only two cases. Either $c_\mu = 1$ for the shapes with at most one row and $c_\mu = 0$ for all others, or the same with columns in place of rows. Both cases satisfy the condition.*

*Where the condition comes from.* Over a field of characteristic $0$, a shape $\mu$ gives a construction $S_\mu Y$ on vector spaces $Y$, the Schur functor. One row of $n$ boxes gives the symmetric power $S^nY$, and one column gives the exterior power $\Lambda^nY$. Let a family $c$ count how often each shape is used:
$$
  F(Y) = \bigoplus_\mu \bigl(S_\mu Y\bigr)^{\oplus c_\mu} .
$$
Suppose that $F(Y \oplus L) \cong F(Y) \otimes F(L)$ for every $Y$ and every line $L$, naturally in $Y$ and $L$, and that $Y$ itself is counted once. Then $c$ satisfies the condition. So $F(Y)$ is either the sum of all symmetric powers or the sum of all exterior powers of $Y$. Both do have the property. In each degree, the exterior case also holds for [strands with a crossing](#prop:exterior-states-of-a-sum) whose exterior powers exist and have duals. That these are the only two families is shown here for vector spaces.

*What is excluded.* The family that uses every shape once does not multiply: a shape with at least one box can be enlarged in at least two ways, so the sum on the right is at least $2$ and not $1$.

*Counting $Y$ once is needed.* The product $F(Y) = \bigoplus_{i,j} S^iY \otimes \Lambda^jY$ multiplies too, but it contains $Y$ twice. It uses each hook, that is, each shape with one row and one column that share a corner box, twice.

*Whole numbers are needed.* Let $f^\mu$ be the number of standard tableaux of $\mu$, and $|\mu|$ its number of boxes. Then $c_\mu = f^\mu/|\mu|!$ satisfies $c_\square = 1$ and the condition, because $\sum_\nu f^\nu = (|\mu| + 1)\,f^\mu$. It is neither of the two families.
