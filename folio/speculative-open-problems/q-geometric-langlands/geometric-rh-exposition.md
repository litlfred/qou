The Frobenius eigenvalues must satisfy $|\alpha_i| = q^{1/2}$. The geometric origin of this constraint is as follows.

**Concrete example: $\mathrm{SU}(2)$.** In the archimedean
realisation $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}(2))$, the
adjoint representation $\mathrm{Ad}(A)$ is the 3-dimensional real
representation on $\mathfrak{su}(2)$. The Frobenius form
$\lambda = \mathrm{tr}$ gives the Killing inner product, and the
flatness condition $c_1 = c_2 = 0$ says the $\mathrm{SU}(2)$
connection has zero curvature on the adjoint bundle. Since $\mathrm{SU}(2)$ is compact, the holonomy of a flat $\mathrm{SU}(2)$-connection around any closed loop is unitary, with eigenvalues $e^{\pm i\phi}$ on the unit circle ($1$ and $e^{\pm 2i\phi}$ in the $3$-dimensional adjoint representation). Multiplying those unit-modulus phases by the $q^{1/2}$ weight normalization (supplied in the $\mathbb{F}_q$ curve setting by Castelnuovo--Severi positivity in Step 2) places $\alpha = q^{1/2} e^{i\phi}$ on the circle $|\alpha| = q^{1/2}$.

With this concrete picture in mind, the general mechanism unfolds
in three steps.

**Step 1: Global coherence demands vanishing Chern classes.**
The multiplicative integral computes a path-ordered product of holonomy matrices along the Reeb flow. This product must be globally well-defined. The nonabelian Stokes theorem dictates that if the curvature $F_\nabla$ of the connection on the adjoint bundle $\mathrm{Ad}(A)$ were nonzero, different triangulations of a bounding surface would yield different path-ordered products. Consistency requires $F_\nabla = 0$, implying the Chern classes vanish: $c_1(\mathrm{Ad}(A)) = 0$ and $c_2(\mathrm{Ad}(A)) = 0$. The first Chern class controls path-independence; the second precludes topological phases around non-contractible cycles.

**Step 2: Flatness forces unitarity.**
A flat connection over a compact base has holonomy in the structure group. The adjoint bundle $\mathrm{Ad}(A)$ inherits a Hermitian structure from the Frobenius form $\lambda \colon A \to \mathbf{1}$. The pairing $\langle x, y \rangle = \lambda(\mu(x \otimes S(y)))$ defines a positive-definite inner product preserved by the adjoint action. Because the connection is flat and the bundle carries this Hermitian structure, the holonomy around any closed curve lies in the unitary group $\mathrm{U}(V)$ rather than $\mathrm{GL}(V)$.

Algebraically, this corresponds to the Castelnuovo--Severi argument. The Frobenius endomorphism $\varphi$ acts on $H^1(\mathcal{B}, \mathbb{Q}_\ell)$ as a unitary operator with respect to the Weil pairing. The Castelnuovo--Severi inequality on $\mathcal{B} \times \mathcal{B}$ yields $|\alpha_i|^2 = q$ for all eight eigenvalues.

**Step 3: Unitarity locks the local curve zeros to $\mathrm{Re}(s) = 1/2$.**
The eigenvalues $\alpha_i$ of the Frobenius endomorphism are the reciprocal roots of the local curve zeta function $Z_q(t)$. Under $t = q^{-s}$, the condition $|\alpha_i| = q^{1/2}$ forces all zeros of $Z_q(q^{-s})$ to satisfy $\mathrm{Re}(s) = 1/2$. If $\alpha_i = q^{1/2} e^{i\phi}$, then $q^{-s} = \alpha_i^{-1}$ gives $s = 1/2 - i\phi/\ln q$. This expresses Weil's theorem for Bring's curve over $\mathbb{F}_q$.

**Scope of the gauge-theoretic picture.** The proof of $|\alpha_i| = q^{1/2}$ over $\mathbb{F}_q$ is Weil's via Castelnuovo--Severi positivity as in Step 2; the flat $\mathrm{SU}(2)$-holonomy narrative above is a geometric analogy in which $|\alpha| = q^{1/2}$ is inserted alongside the compact phase, and the [unitary stability](#rem:unitary-stability) reading interprets those exponents as modes without exponential growth. Because $q = |\mathbb{F}_q|$ is a prime power and the local eigenvalues of Bring's curve assemble into $L(E, s)^4$ for Cremona $50\mathrm{a}1$ rather than into $\zeta(s)$, this local curve bound carries no implication for the zeros of $\zeta(s)$.
