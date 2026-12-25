Parts (a) and (c) hold in the [$q$-Fourier model](#def:q-fourier-model), where the eigenforms of $\Delta_q$ are indexed by $k \in \mathbb{Z}$ with eigenvalue $[k]_q^2$: this is [Discrete spectrum and Sobolev embedding in the $q$-Fourier model](#prop:q-fourier-model-spectral-sobolev). What stays open is that $\overline{\Omega^1(A)}$, with $\Delta_q$ and the Tanaka--Webster inner product, is unitarily equivalent to that model. The completeness in the [quantum Peter--Weyl theorem](#prop:quantum-peter-weyl) holds at generic $q$, but it does not by itself give this equivalence. In the model each non-zero eigenvalue $[k]_q^2$ has multiplicity two, so $\mu_k^{(q)}$ below indexes distinct eigenvalues. The bounds in (b) are proved for every $q > 1$ in [the bounds on the square of a $q$-integer](#prop:q-integer-square-bounds); what (b) leaves open is only that $[k]_q^2$ are the eigenvalues.

Let $(\mathbf{C}, A, \tau)$ define a [QOU](#def:quantum-observable-universe) carrying [aether deformation parameter](#def:aether-parameter) $q > 1$. Let $\Delta_q = d_q\delta_q + \delta_q d_q$ be the [$q$-Laplacian](#rem:q-laplacian-interpretation) operating on $\Omega^1(A)$, and let $\langle \cdot, \cdot \rangle_\varTheta$ supply the [Tanaka–Webster inner product](#rem:hodge-laplacian-relation).

Then:

*(a) Compact resolvent and discrete spectrum.* For any $\lambda \notin \mathrm{spec}(\Delta_q)$ the resolvent $(\lambda\mathrm{id} - \Delta_q)^{-1}$ is compact on the Hilbert completion $\overline{\Omega^1(A)}^{\langle\cdot,\cdot\rangle_\varTheta}$, so the spectrum is discrete: $\mathrm{spec}(\Delta_q) = \{\mu_k^{(q)}\}_{k \geq 0}$, ordered $0 \leq \mu_0^{(q)} \leq \mu_1^{(q)} \leq \cdots$, with $\mu_k^{(q)} \to \infty$.

*(b) Exponential eigenvalue growth.* The precise eigenvalues read

$$
  \mu_k^{(q)} = [k]_q^2,
  \qquad
  [k]_q = \frac{q^k - q^{-k}}{q - q^{-1}},
$$

so by [the bounds on the square of a $q$-integer](#prop:q-integer-square-bounds) $\mu_k^{(q)} = \Theta(q^{2k})$: the spectrum grows exponentially in $k$.

*(c) Categorical Sobolev embedding.* Write $H^1_q(A) = \{v \in \Omega^1(A) : \lVert v \rVert_A^2 + \lVert d_q v \rVert_A^2 < \infty\}$ for the $q$-Sobolev space. $H^1_q(A)$ embeds continuously into the space of bounded 1-forms:

$$
  \lVert v \rVert_{L^\infty}
   \leq 
  C_q\lVert v \rVert_{H^1_q},
  \qquad
  C_q = \Bigl(1 + 2\sum_{k=1}^\infty \frac{1}{1+[k]_q^2}\Bigr)^{1/2},
$$

The constant $C_q$ converges for all $q > 1$ because $(1+[k]_q^2)^{-1} = O(q^{-2k})$. In the one-dimensional :refterm[classical limit]{#classical-limit-functor} ($q \to 1$), $[k]_q \to k$ and $C_q^2 \to 1 + 2\sum_{k \geq 1}(1+k^2)^{-1} = \pi\coth\pi$. However, across the 3-dimensional state bundle $\mathcal{S}$, the growing eigenvalue multiplicities $(2j+1)^2$ force $C_q$ to diverge. The embedding fails in the classical 3D limit.
