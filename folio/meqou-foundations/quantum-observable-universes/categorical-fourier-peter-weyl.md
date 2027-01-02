Let $R$ be a commutative ring and $A$ an ordinary :refterm[Hopf algebra]{#meqou-annexes:hopf-algebra} over $R$, for the swap of tensor factors, with an :refterm[invariant integral]{#invariant-integral} $h$, $h(1) = 1$. Let $D^{(i)}$, $i \in I$, be matrix corepresentations of sizes $n_i \ge 1$: square matrices over $A$ with $\Delta D^{(i)}_{ab} = \sum_k D^{(i)}_{ak} \otimes D^{(i)}_{kb}$ and $\varepsilon(D^{(i)}_{ab}) = \delta_{ab}$. Suppose:

- *(Schur)* a matrix $T$ over $R$ with $D^{(i)} T = T D^{(j)}$ is zero if $i \neq j$, and a scalar matrix if $i = j$;
- *(weights)* for each $i$ and some index $a$ the matrix $\lambda^{(i)}_{bc} = h\bigl(D^{(i)}_{ab}\, S(D^{(i)}_{ca})\bigr)$ is invertible;
- *(enough states)* the coefficients $D^{(i)}_{ab}$ span $A$.

Then:

1. *The coefficients $D^{(i)}_{ab}$ form a basis of $A$.*
2. *The transform $\mathcal{F}(\varphi)_i = \bigl(\varphi(D^{(i)}_{ab})\bigr)_{ab}$ is a bijection from $\mathrm{Hom}_R(A, R)$ onto $\prod_{i} \mathrm{Mat}_{n_i}(R)$. It takes the convolution $\varphi * \psi = (\varphi \otimes \psi)\Delta$ to the product of matrices, and the counit to the unit matrices.*

The matrix $\lambda^{(i)}$ does not depend on $a$, and its trace is $1$. For the corepresentation of spin $n/2$ of $\mathcal{O}_q(\mathrm{SU}(2))$ it is diagonal, with powers of $q$ divided by $[n+1]_q$ on the diagonal \cite{klimyk-schmudgen1997}. This is where quantum integers enter, and [for this quantum group](#prop:quantum-integer-peter-weyl) it is enough that they are units.

Over a field the weights are invertible without being asked to be. By averaging with $h$, a corepresentation whose only endomorphisms are scalars is simple, and $\lambda^{(i)}$ is a map from it to its double dual, which is simple too. It is not zero, because its trace is $1$.

*Braided aethers.* The aether of the comodules of a quantum group is the same coalgebra with another product. The statement is about $\Delta$, $\varepsilon$ and $h$, which do not change, so it holds for that aether as soon as it holds for the quantum group.

**The axioms alone do not give this.** A :refterm[quantum observable universe]{#quantum-observable-universe} has a faithful integral, but $\int 1$ may be zero, and then there may be no decomposition, even if all quantum integers are units. Take the representations of the group with two elements $1, g$ over $\mathbb{F}_2(q)$. The aether is the ring of functions on the group, $\int a = a(1) + a(g)$ is faithful, and $\int 1 = 2 = 0$. Every $[n]_q$ with $n \ge 1$ is a unit, since $q$ is transcendental. The functionals with convolution are the group algebra, which is commutative and contains $1 + g \neq 0$ with $(1+g)^2 = 0$. A commutative product of matrix rings over a field contains no such element. This universe has no fundamental strand.

Let $A$ be an ordinary Hopf algebra over an algebraically closed field with a non-zero invariant integral $\int$. A family with the three properties exists if and only if $\int 1 \neq 0$. If $\int 1 \neq 0$, every comodule is a sum of simple ones \cite[§14]{sweedler1969}, and the simple comodules, one of each kind, are such a family. Conversely, the projection to the coefficient of the trivial corepresentation is a normalised integral, and every invariant integral is a multiple of it. For compact quantum groups the decomposition is due to Woronowicz \cite{woronowicz1987}.
