Can a braid hold two nucleons together? It can only if its value depends on how the strands pass each other, and not just on how often. The proposition says that exclusion takes this away. On states in which every two neighbouring strands are antisymmetric as a whole, all exchanges are the same operator. A braid is then seen only through its number of crossings, counted with sign.

Let $R$ be a ring with an involution $x \mapsto x^*$ that reverses products. Let $S$ be an abelian group in which $2s = 0$ only for $s = 0$, and let $\tau : R \to S$ be additive with $\tau(xy) = \tau(yx)$. Call $B \in R$ *self-adjoint* if $B^* = B$, and *positive* if $\tau(x^*Bx) = 0$ only for $x = 0$.

1. *Let $A, B \in R$ be self-adjoint with $ABA = BAB$. If $A$ is invertible and $B$ is positive, then $A = B$.*
2. *Let $g_0, \dots, g_{m-1} \in R$ be self-adjoint, positive and invertible, with $g_ig_{i+1}g_i = g_{i+1}g_ig_{i+1}$. Then every word in them has the value*
$$
  g_{i_1}^{e_1} g_{i_2}^{e_2} \cdots g_{i_k}^{e_k} = g_0^{\,e_1 + e_2 + \cdots + e_k} .
$$
3. *If moreover every $e_j$ is $1$ or $-1$, the word has the value of $|e_1 + \cdots + e_k|$ crossings of one sign at the first place, and this number is at most $k$.*

**Operators on a space.** The case to keep in mind is the ring of operators on a finite-dimensional complex space with an inner product, with the adjoint as $*$ and the trace as $\tau$. An operator with positive eigenvalues is positive in the sense above. Indeed $\tau(x^*Bx)$ is then the sum of the squared lengths of the columns of $B^{1/2}x$. If all $g_i$ have negative eigenvalues only, the proposition holds for $-g_i$, and the sign is the same for all.

**Why it applies to exclusion.** Let each strand carry colour, [isospin](#meqou-annexes:prop:sm-isospin-from-strands) and spin, and let an exchange of two neighbours be the product of one exchange for each label. That spin is a label of the strand is an assumption here. Take a real $q > 0$. For each label an exchange is self-adjoint and has two values: one on symmetric pairs, and one of the other sign on antisymmetric pairs. A pair is *allowed* if it is antisymmetric as a whole, so an odd number of its three labels is antisymmetric. Then the product has the same sign on every allowed pair. Consider states that the exchanges keep and in which all neighbouring pairs are allowed. On these states all exchanges have one sign, and the proposition applies. Spin may cross in the same direction as isospin or in the inverse one.

**What it means for a nuclear bond.** A braid tells one way of passing from another only if an exchange has values of both signs. Exclusion removes one of the two signs. By item 3, a braid that joins two nucleons has on such states the same value as crossings at one place, and it needs at least as many crossings. So suppose that the value of a braid is its mean over the allowed states, that separate pieces multiply, that crossings may also be placed inside a nucleon, and that the exchange is one number, the same for a single nucleon and for the joined strands. Then joining the nucleons gains nothing over keeping them apart.

**Positivity is needed.** Let the exchanges $(12)$ and $(23)$ of three places act by permutation of the basis vectors. They are self-adjoint and invertible and satisfy the braid relation, but they are not equal. Each has the values $1$ and $-1$. Their product $(12)(23)$ has two crossings and is not $(12)^2 = 1$.

What is not claimed:

- That exclusion between quarks of different nucleons holds at $q \neq 1$, or that there are allowed states for a given number of strands.
- Anything for states that an exchange leads out of.
- That no nuclear bond exists. An energy for each bond, or an energy of motion, is not the value of a braid.
