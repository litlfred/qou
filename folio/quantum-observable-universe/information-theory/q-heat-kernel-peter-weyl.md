The :refterm[categorical Fourier transform]{#categorical-fourier} sorts the $q$-heat equation by the Peter--Weyl isotypic components of $\mathbf{Rep}(\mathrm{SU}_q(2))$, indexed by the irreducible Wedderburn blocks $V_\lambda$ of the Hecke algebra $H_n(q)$, equivalently by partitions $\lambda \vdash n$. On each block a central Jucys--Murphy element, read as the Reeb part of the $q$-Laplacian, has an explicit eigenvalue $\mu_\lambda(q)$; the resulting spectral decomposition of the $q$-heat kernel is the [Peter--Weyl heat-kernel conjecture](#conj:q-heat-kernel-spectral-decomposition).

**Explicit content-Casimir formula.** Let $K$ be a field of characteristic zero and let $q \in K$ be nonzero, not a root of unity, with $q \neq q^{-1}$. Let $L_0, \dots, L_{n-1}$ be the Jucys--Murphy elements of $H_n(q)$, $n \geq 1$, and put
$$
  \Delta_\xi^{(q)} = (q - q^{-1})^{-2} \sum_{k=0}^{n-1} \bigl( q\,L_k + q^{-1} L_k^{-1} - (q + q^{-1}) \bigr).
$$
Then on the Wedderburn block $V_\lambda$ of each partition $\lambda \vdash n$, with cell contents $c(\square) = j - i$, the element $\Delta_\xi^{(q)}$ acts by the scalar
$$
  \mu_\lambda(q) = \sum_{\square \in \lambda}  [c(\square)]_q \, [c(\square) + 1]_q,
$$
where $[k]_q = (q^k - q^{-k})/(q - q^{-1})$ is the [symmetric $q$-integer](#def:q-step). In particular $\Delta_\xi^{(q)}$ is central. Its reading as the Reeb part of the $q$-Laplacian, through full twists and Reeb holonomy, is [the Reeb reading of the content-Casimir eigenvalue](#rem:q-heat-kernel-peter-weyl-reeb-reading).

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real- or complex-analytic constructs. Any categorical identities remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.
