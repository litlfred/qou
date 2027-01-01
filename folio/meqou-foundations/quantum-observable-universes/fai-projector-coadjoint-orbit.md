Let $V \in \mathbf{C}$ be the standard representation, and let $\rho$ be a projector, $\rho^2 = \rho$.

1. *The involution.* In any ring of endomorphisms, $(2\rho - 1)^2 = 1$; so the doubled traceless component $2\sigma(\rho)$, where $\sigma(\rho) = \rho - \tfrac{1}{2}\mathrm{id}_V$, is an involution of $V$.
2. *A single orbit.* After the fibre functor, $\tau(V) = \mathbb{C}^2$. If $\rho \in \mathrm{End}_{\mathbb{C}}(\mathbb{C}^2)$ is a Hermitian idempotent endomorphism of trace $1$, a rank-1 projector, then $2\sigma(\rho) = 2\rho - 1$ is traceless, so $\sigma(\rho)$ lies in $\mathrm{Ad}(A)$, and there is $u \in \mathrm{U}(2)$ with
$$
  2\rho - 1 = u\,\mathrm{diag}(1, -1)\,u^{*}, \qquad\text{equivalently}\qquad \sigma(\rho) = u\,\sigma_0\,u^{*}, \quad \sigma_0 = \tfrac12\,\mathrm{diag}(1, -1).
$$
Hence $\sigma$ maps the rank-1 projectors into the single adjoint orbit of $\sigma_0$ in $\mathrm{Ad}(A)$.

That $\sigma$ identifies $\mathbb{P}(V) \cong G/T$ with the whole of this orbit, a closed coadjoint orbit, is the [projector orbit theorem](#thm:fai-projector-coadjoint-orbit-full).
