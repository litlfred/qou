*For units $q, q'$ of a commutative ring, put $\hbar_q = 1 - q^{-1}$. Then*

$$
  \hbar_{q q'} = \hbar_q + \hbar_{q'} - \hbar_q\,\hbar_{q'} .
$$

*So multiplying [aether deformation parameters](#def:aether-parameter) composes their deviations by the formal group law $F(s, t) = s + t - st$ of the multiplicative formal group $\widehat{\mathbb{G}}_m$. The classical point $q = 1$ is its identity $\hbar = 0$, and its logarithm is $-\log(1 - \hbar_q) = \log q$.*

**Proof.** $1 - (qq')^{-1} = 1 - (1 - \hbar_q)(1 - \hbar_{q'})$; expand. The logarithm statement follows from $1 - \hbar_q = q^{-1}$. $\square$

The quantities that measure how far a construction sits from classical calculus are therefore functions on one formal group: $\hbar_q$ is its coordinate, $d_q = q^{-1}d + \hbar_q\,\pi_V \circ d$ is linear in that coordinate, and the $q$-integers $[n]_q$ are polynomials in $q^{\pm 1}$. The non-Archimedean models of the paper (Witt-vector lifts, the $p$-adic realisation) meet $\widehat{\mathbb{G}}_m$ again at a prime.

This formal group moves the parameter, not an element of an algebra. Once $q$ is the eigenvalue of a braiding on its $q$-symmetric summand, multiplying $q$ changes the braiding itself, so $\widehat{\mathbb{G}}_m$ acts on a family of braided categories. A tangent direction inside the endomorphism algebra of one fixed object, for one fixed braiding, is a different kind of object, and is not a coordinate on this group.

The coordinate $\hbar_q$ is not fixed by the bar involution $q \leftrightarrow q^{-1}$. A bar-invariant coordinate at the classical point is $\delta - 2$, where $\delta = q + q^{-1}$: it satisfies $q(\delta - 2) = (q - 1)^2$, so the classical point is $\delta = 2$ and $\delta - 2$ vanishes there to second order.
