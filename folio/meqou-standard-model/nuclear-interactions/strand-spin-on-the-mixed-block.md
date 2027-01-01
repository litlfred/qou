*Let $R$ be a commutative ring and $q \in R$ a unit such that $[3] = q^2 + 1 + q^{-2}$ is a unit. Let $H_3(q)$ act on $(R^2)^{\otimes3}$ by the braiding $\check R$ of [quantum $\mathfrak{sl}_2$](#meqou-foundations:prop:jimbo-braiding-commutes-with-coproducts), and let $W$ be the span of the three basis vectors $b_1, b_2, b_3$ in which one strand differs from the two others, and the two others have the eigenvalue $q$ of $K$; the differing strand of $b_k$ is strand $4 - k$. Let $s_k$ be the diagonal operator on $W$ with $s_kb_k = -b_k$ and $s_kb_l = b_l$ for $l \ne k$: it is the spin $\sigma_z$ of strand $4 - k$.*

*(a) $W$ is the direct sum of the line of $w = q^{-1}b_1 + b_2 + q\,b_3$, on which $H_3(q)$ acts by the symmetric character, and a module of rank $2$ with the character of the type $(2,1)$. The projector on the second summand is $P = 1 - [3]^{-1}ww^{\mathsf T}$.*

*(b) The operator $Ps_kP$ acts on the image of $P$ with the eigenvalues $1$ and*
$$
  \mu_k = \frac{2w_k^2}{[3]} - 1, \qquad (w_1^2, w_2^2, w_3^2) = (q^{-2}, 1, q^2), \qquad \mu_1 + \mu_2 + \mu_3 = -1 .
$$

*(c) $\displaystyle \tfrac12\sum_{k=1}^3\operatorname{tr}\bigl((Ps_kP)^2\bigr) = 3 - \frac{4}{[3]}$ if $2$ is a unit of $R$. At $q = 1$ all $\mu_k$ are $-\tfrac13$ and the value is $\tfrac53$.*

The type $(2,1)$ is the one that [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality) pairs with spin $\tfrac12$.

*Reading.* In the quark model without relativistic corrections, with the symmetry $\mathrm{SU}(6)$ of spin and flavour, the axial charge of the nucleon is $\tfrac53$ \cite{brodsky-schlumpf1994}. There the proton with spin up is the state $\psi = \tfrac1{\sqrt2}\sum_j e_j \otimes e_j$, with an orthonormal basis $e_j$ of the block $(2,1)$, once for spin and once for isospin. The spin and the isospin of a strand act by the same operator $M_k = Ps_kP$ at $q = 1$, so the axial charge is $\langle\psi, \sum_k (M_k \otimes M_k)\psi\rangle = \tfrac12\sum_k\operatorname{tr}(M_k^2)$. So the number $\tfrac53$ is a property of the block $(2,1)$ alone: each strand has the eigenvalues $1$ and $-\tfrac13$ there.

> **Scope.** The right side of (c) is one deformation of $\tfrac53$. It is not shown to be the axial charge for $q \ne 1$. The same expression is used for the magnetic moments in [the comparison of the magnetic and axial elements](#prop:shared-g-within-large-nc-band), and this proposition does not derive that use. The measured axial charge is smaller than $\tfrac53$.
