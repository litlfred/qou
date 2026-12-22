Applying the :refterm[categorical Fourier transform]{#categorical-fourier} to the $q$-heat equation is expected to diagonalise the $q$-Laplacian on each Peter--Weyl isotypic component of $\mathbf{Rep}(\mathrm{SU}_q(2))$, with the eigenvalue given by the [content-Casimir formula](#prop:q-heat-kernel-peter-weyl).

**Conjecture (spectral decomposition).** A solution $u \colon \mathbb{R}_{\ge 0} \times \mathcal{S} \to \mathbb{C}$ to $\partial_t u = -\Delta_q u$ with initial datum $u_0$ decomposes as
$$
  u(t, x) = \sum_{\lambda \in \widehat{H_n(q)}} d_\lambda(q) \cdot e^{-\mu_\lambda(q)\,t} \cdot \pi_\lambda(u_0)(x).
$$
The sum ranges over irreducible Wedderburn blocks of the Hecke algebra $H_n(q)$, equivalently indexed by partitions $\lambda \vdash n$. The dimension $d_\lambda(q)$ is the Steinberg $q$-hook dimension, $\pi_\lambda$ projects onto the $V_\lambda$-isotypic component, and $\mu_\lambda(q)$ is the content-Casimir eigenvalue of [the Reeb-holonomy Laplacian](#prop:q-heat-kernel-peter-weyl).

The finite part of this statement is proved. On the Hecke algebra itself, where $\Delta_\xi^{(q)}$ acts on each block by $\mu_\lambda(q)$, every truncation of the heat series is [a sum over blocks of the truncated series of $\mu_\lambda(q)$](#prop:blockwise-functional-calculus). The passage from this algebraic statement to the function $u$ requires three further ingredients: that $\Delta_q$ act by the single scalar $\mu_\lambda(q)$ on the whole $V_\lambda$-isotypic component of the function space, although the spatial modes carry a separate eigenvalue $q^{-2}|\mathbf{k}|^2$; a normalisation of $\pi_\lambda$ that accounts for the factor $d_\lambda(q)$; and convergence of the series in a topology for which $e^{-t\Delta_q}$ is defined.
