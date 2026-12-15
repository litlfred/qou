*Let $R$ be a commutative ring, $A \in R^\times$ and $q = A^4$, and let $\theta_n(A) = (-1)^n A^{n(n+2)}$ be the Jones–Wenzl ribbon twist on the $n$-strand idempotent \cite{wenzl1988, reshetikhin-turaev1990}. For every $\ell \ge 1$:*

1. ***Aligned channel.*** *$\theta_{2\ell+1} = \theta_{2\ell}\,\theta_1\,q^{\ell}$.*
2. ***Anti-aligned channel.*** *$\theta_{2\ell-1}\,q^{\ell+1} = \theta_{2\ell}\,\theta_1$.*
3. ***The exponents are the spin–orbit eigenvalues.*** *In the setting of [the Landé factor](#prop:zeeman-lande-spin-half), with $\ell \in R$ the image of $\ell$, $DQ_+ = \ell\,Q_+$ and $DQ_- = -(\ell+1)\,Q_-$.*

So the ratio $\theta_{2j}/(\theta_{2\ell}\theta_1)$ on the channel $j = \ell \pm \tfrac12$ is $q^{\lambda}$, where $\lambda$ is the eigenvalue of $D = 2\mathbf{L}\cdot\mathbf{S}$ on that channel: $q^{\ell}$ on the aligned channel and $q^{-(\ell+1)}$ on the anti-aligned one. The ratio of the two channels, $q^{2\ell+1}$, is the item of [the framing spin–orbit proposition](#prop:framing-spin-orbit-belt-scale), and its exponent $2\ell + 1$ is the gap between the two eigenvalues.

This settles how the two routes to spin–orbit in the paper relate. The ribbon route gives the angular factor $2\mathbf{L}\cdot\mathbf{S}$, written multiplicatively as a power of $q$. [The order-$1/c^2$ Hamiltonian](#prop:dirac-coulomb-first-order) gives the spin–orbit operator $2k\,\mathrm{SO}$ of the Dirac operator, whose angular part is the same $\mathbf{L}\cdot\mathbf{S}$ for a central potential and whose coefficient carries the strength. They are two factors of one term, so using both, one for the pattern and one for the strength, does not count spin–orbit twice; adding a ribbon spin–orbit energy to the Dirac one would.

**Proof.** *Aligned channel.* The signs agree: $(-1)^{2\ell+1} = (-1)^{2\ell}(-1)^1$. For the powers of $A$, the exponent on the left is $(2\ell+1)(2\ell+3) = 4\ell^2 + 8\ell + 3$, and on the right it is $2\ell(2\ell+2) + 3 + 4\ell = 4\ell^2 + 8\ell + 3$, the last $4\ell$ coming from $q^\ell = A^{4\ell}$.

*Anti-aligned channel.* The signs agree, since $2\ell - 1$ and $2\ell + 1$ are both odd. On the left, $(2\ell-1)(2\ell+1) + 4(\ell+1) = 4\ell^2 + 4\ell + 3$, and on the right, $2\ell(2\ell+2) + 3 = 4\ell^2 + 4\ell + 3$.

*Eigenvalues.* This is item 1 of [the Landé factor](#prop:zeeman-lande-spin-half): $Q_\pm$ are polynomials in $D$ with $Q_+Q_- = 0$, so $D$ acts on the image of $Q_+$ as $\ell$ and on the image of $Q_-$ as $-(\ell+1)$.

The two exponent identities are the balancing axiom of a ribbon category, $\theta_{V\otimes W} = c_{W,V}c_{V,W}(\theta_V \otimes \theta_W)$, read on the summand $V_j$ of $V_\ell \otimes V_{1/2}$: the double braiding acts there as $\theta_{2j}/(\theta_{2\ell}\theta_1)$ \cite{reshetikhin-turaev1990}. $\square$
