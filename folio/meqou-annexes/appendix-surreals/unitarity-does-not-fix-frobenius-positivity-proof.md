**Proof.** The axioms see the form $\lambda$ in two places only, and neither sees its sign.

**Part 1.** The form enters through the pairing $\mathrm{ev} = \lambda \circ \mu$, which must have a copairing $\mathrm{coev}$ satisfying the snake identities, and through $\lambda \circ S = \lambda$. Each snake identity contains $\mathrm{ev}$ once and $\mathrm{coev}$ once, so replacing the pair by $(-\mathrm{ev}, -\mathrm{coev})$ changes nothing. The condition $\lambda \circ S = \lambda$ is linear in $\lambda$. The other axioms do not mention $\lambda$.

**Part 2.** Think of $B$ as functions on two points, with $a_i$ the indicator of point $i$ and $p_i$ evaluation there. The product is pointwise, $\mu(a_i \otimes a_j) = \delta_{ij}\, a_i$, with unit $a_0 + a_1$. The form $\lambda = p_0 - p_1$ gives the two points the weights $1$ and $-1$, so the pairing is diagonal:

$$
  \langle a_i, a_j \rangle_F = \delta_{ij}\, w_i, \qquad w_0 = 1,\ w_1 = -1 .
$$

A diagonal pairing is non-degenerate as soon as its weights are invertible. Here $w_i^{-1} = w_i$, so the copairing is $\sum_i w_i\, a_i \otimes a_i$, and the coproduct it determines is $\Delta(a_i) = w_i\, a_i \otimes a_i$ with counit $\varepsilon = \lambda$.

The axioms can now be checked one point at a time, because $\sum_i a_i p_i = \mathrm{id}_B$ and every term that mixes the two points contains some $p_j a_i = 0$. At one point, $B$ looks like the unit object, where associativity, coassociativity and the Frobenius relation are coherence identities. The sign $w_i$ appears once on both sides of the Frobenius relation, twice on both sides of coassociativity, and twice in the counit law and in each snake identity, where $w_i^2 = 1$ removes it. The identity is an admissible antipode because the product is commutative and the coproduct cocommutative: the braiding of $\emptystrand$ with itself is trivial.

Finally, $\langle a_0, a_0 \rangle_F = w_0 = 1$ and $\langle a_1, a_1 \rangle_F = w_1 = -1$. By part 1, changing $\lambda$ to $-\lambda$ exchanges the two values, so one state always has pairing $-1$. $\square$
