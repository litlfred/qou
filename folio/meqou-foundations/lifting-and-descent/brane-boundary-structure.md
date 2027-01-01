Let $n \geq 1$. The defining boundary $\partial A_n$ ([brane boundary](#def:brane-boundary)) has the following properties. Here $\ell_{n-1} \colon A_{n-1} \to A_{n}$ is the ascent map that [the descent lemma](#lem:descent) writes $\ell_{n}$.

1. **Non-empty kernel.** The kernel of the restriction $r_n$ is a complement of $\ell_{n-1}(A_{n-1})$ in $A_n$. It is nonzero whenever $\Omega^1_{A_{n-1}} \neq 0$, and then $\partial A_n$ is non-empty.
2. **Codimension.** Assume that, in the archimedean realisation, $\partial A_n$ corresponds to a complex-analytic subvariety of $\mathcal{S}_n$ that contains no irreducible component of $\mathcal{S}_n$. Then
$$
  \mathrm{codim}_{\mathbb{R}}\!\left(\partial A_n \subset \mathcal{S}_n\right) \geq 2.
$$
3. **Descent projection.** The :refterm[descent projection]{#descent-involution} $\hat{\tau}_{n-1} = \ell_{n-1} \circ \mathfrak{d}_{n}$ ([descent projection](#def:descent-involution)) is an idempotent endomorphism of $\mathrm{End}_{\mathbf{C}}(A_{n})$. Its fixed part is its image, the descended subalgebra of endomorphisms of the form $\ell_{n-1} \circ \beta \circ r_n$ with $\beta \in \mathrm{End}_{\mathbf{C}}(A_{n-1})$. Here $\ell_{n-1}$ acts on endomorphisms by $\beta \mapsto \ell_{n-1} \circ \beta \circ r_n$.

Whether the invariant degree-one generators of the boundary form a simple object is settled [separately](#prop:brane-boundary-exceptional-object), and the archimedean chirality reading is a remark.
