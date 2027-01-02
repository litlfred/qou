Can a braid hold two nucleons together? It can only if its value depends on how the strands pass each other, and not just on how often. On states that exclusion allows, this dependence is lost, under the conditions named below. If every two neighbouring strands are antisymmetric as a whole and the exchanges keep these states, then all exchanges are the same operator there. A braid is then seen only through its number of crossings, counted with sign.

Let $R$ be a ring with $1$ and an additive map $x \mapsto x^*$ with $(x^*)^* = x$ and $(xy)^* = y^*x^*$. Let $S$ be an abelian group in which $2s = 0$ only for $s = 0$, and let $\tau : R \to S$ be additive with $\tau(xy) = \tau(yx)$. Call $B \in R$ *self-adjoint* if $B^* = B$, and *positive* if $\tau(x^*Bx) = 0$ only for $x = 0$.

1. *Let $A, B \in R$ be self-adjoint with $ABA = BAB$. If $A$ is invertible and $B$ is positive, then $A = B$.*
2. *Let $g_0, \dots, g_{m-1} \in R$ be self-adjoint, positive and invertible, with $g_ig_{i+1}g_i = g_{i+1}g_ig_{i+1}$ for $0 \le i < m-1$. Then for all indices $i_1, \dots, i_k$ and all integers $e_1, \dots, e_k$*
$$
  g_{i_1}^{e_1} g_{i_2}^{e_2} \cdots g_{i_k}^{e_k} = g_0^{\,e_1 + e_2 + \cdots + e_k} .
$$
3. *If moreover every $e_j$ is $1$ or $-1$, the word has the value of $|e_1 + \cdots + e_k|$ crossings of one sign at the first place, and this number is at most $k$.*

**Operators on a space.** The case to keep in mind is the ring of operators on a finite-dimensional complex space with an inner product, with the adjoint as $*$ and the trace as $\tau$. A self-adjoint operator whose eigenvalues are all positive is positive in the sense above. Indeed $\tau(x^*Bx)$ is then the sum of the squared lengths of the columns of $B^{1/2}x$. If all eigenvalues of all $g_i$ are negative, apply the proposition to $-g_i$. This changes both sides of item 2 by the same factor $(-1)^{e_1 + \cdots + e_k}$, so items 2 and 3 hold for the $g_i$ as well.

**Why it applies to exclusion.** Let each strand carry colour, isospin and spin, and let an exchange of two neighbours be the product of one exchange for each label. That isospin is a label with its own exchange is a named choice ([nuclear isospin](#def:nuclear-isospin)). That spin is one too is an assumption made here. Take a real $q > 0$ and the standard exchange of each label, in an orthonormal basis and up to a non-zero real factor. Each of these exchanges has two eigenvalues, one on symmetric pairs and one of the other sign on antisymmetric pairs. Each is self-adjoint and satisfies the braid relation, so their product is self-adjoint and satisfies it too. A pair is *allowed* if it is antisymmetric as a whole, that is, a sum of parts in each of which an odd number of the three labels is antisymmetric. So all eigenvalues of the product on allowed pairs have one sign, the same for every pair of neighbours. Now take a space of states that every exchange maps to itself and in which all neighbouring pairs are allowed. On it the exchanges are self-adjoint and invertible, satisfy the braid relation and have eigenvalues of one sign, so the proposition applies. Spin may cross in the same direction as isospin or in the inverse one.

**What it means for a nuclear bond.** A braid tells one way of passing from another only if an exchange has eigenvalues of both signs. Exclusion removes one of the two signs. By item 3, a braid that joins two nucleons acts on such states like crossings at one place, and the braid needs at least as many crossings as that. Let a nucleon be three strands. Suppose that there are allowed states both for a single nucleon and for the joined strands, that the value of a braid is its mean over the allowed states, that separate pieces multiply, that crossings may also be placed inside a nucleon, and that the exchange is one number, the same for a single nucleon and for the joined strands. Then joining the nucleons gains nothing over keeping them apart.

**Positivity is needed.** Let the exchanges $(12)$ and $(23)$ of three places act by permuting three basis vectors. They are self-adjoint and invertible and satisfy the braid relation, but they are not equal. Each has the eigenvalues $1$ and $-1$, so neither is positive. Item 2 fails for them: the product $(12)(23)$ has two crossings and is not $(12)^2 = 1$.

What is not claimed:

- That exclusion between quarks of different nucleons holds at $q \neq 1$. With the three separate labels above, a count outside this page finds no allowed state of two nucleons for real $q > 0$ other than $1$. The paragraph on the nuclear bond then says nothing about them.
- Anything for states that an exchange leads out of.
- That no nuclear bond exists. An energy for each bond, or an energy of motion, is not the value of a braid.
