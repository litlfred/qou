The idea is that subtracting half the identity turns a rank-1 projector into a traceless matrix with eigenvalues $\pm\tfrac12$. The involution needs only $\rho^2 = \rho$. For the orbit, a $2 \times 2$ Hermitian matrix is unitarily diagonalisable, and its two eigenvalues are pinned by its trace and determinant; so once $\sigma(\rho)$ is shown to have the same trace and determinant as $\sigma_0$, it is a unitary conjugate of $\sigma_0$.

*(1) The involution.* Expanding with $\rho^2 = \rho$,
$$
  (2\rho - 1)^2 = 4\rho^2 - 4\rho + 1 = 4\rho - 4\rho + 1 = 1 ,
$$
using only associativity and distributivity, so the identity holds in any ring. Geometrically, $2\rho - 1$ fixes the image of $\rho$ and reverses its kernel.

*(2a) The two invariants.* Let $\rho$ be a $2 \times 2$ idempotent of trace $1$. Its trace gives $\mathrm{tr}\,\sigma(\rho) = 1 - \tfrac12 \cdot 2 = 0$, so $\sigma(\rho)$ is traceless and lies in $\mathrm{Ad}(A)$. Its determinant is $0$: the diagonal entry of $\rho^2 = \rho$ reads $\rho_{00}^2 + \rho_{01}\rho_{10} = \rho_{00}$, and with $\rho_{11} = 1 - \rho_{00}$ this gives $\rho_{00}\rho_{11} - \rho_{01}\rho_{10} = 0$. Then for $\sigma(\rho)$, with diagonal entries $\rho_{00} - \tfrac12$ and $\rho_{11} - \tfrac12$,
$$
  \det \sigma(\rho) = \det\rho - \tfrac12(\rho_{00} + \rho_{11}) + \tfrac14 = 0 - \tfrac12 + \tfrac14 = -\tfrac14 .
$$
These two computations use only that $2$ is invertible, so they hold over any field of characteristic zero.

*(2b) Conjugacy.* Now take $\rho$ Hermitian over $\mathbb{C}$. By the spectral theorem for Hermitian matrices, $\rho = U\,\mathrm{diag}(\lambda_0, \lambda_1)\,U^{*}$ with $U$ unitary and real eigenvalues; since $UU^{*} = 1$, also $\sigma(\rho) = U\,\mathrm{diag}(\mu_0, \mu_1)\,U^{*}$ with $\mu_i = \lambda_i - \tfrac12$. Conjugation preserves trace and determinant, so by (2a) $\mu_0 + \mu_1 = 0$ and $\mu_0\mu_1 = -\tfrac14$; hence $\{\mu_0, \mu_1\} = \{\tfrac12, -\tfrac12\}$. If $(\mu_0, \mu_1) = (\tfrac12, -\tfrac12)$ the diagonal matrix is $\sigma_0$ and $u = U$. In the other order it is $P\sigma_0P$ for the swap permutation matrix $P$, which is unitary, and $u = UP$. Either way $\sigma(\rho) = u\,\sigma_0\,u^{*}$ with $u \in \mathrm{U}(2)$, so every $\sigma(\rho)$ lies in the adjoint orbit of $\sigma_0$.

*(2c) The doubled form.* Multiplying by $2$, which commutes with conjugation by $u$, turns $\sigma(\rho) = u\,\sigma_0\,u^{*}$ into $2\rho - 1 = u\,\mathrm{diag}(1, -1)\,u^{*}$, and $\mathrm{tr}(2\rho - 1) = 2\,\mathrm{tr}\,\sigma(\rho) = 0$. The doubled form is the same statement without the factor $\tfrac12$; it also ties the two items together, since $\mathrm{diag}(1, -1)$ squares to the identity, so every element of the orbit in item (2) is an involution, as item (1) requires. $\square$
