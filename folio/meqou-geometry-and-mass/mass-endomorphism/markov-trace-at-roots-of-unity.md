Let $q = u^2$, so that the parameter $z = q^3/(q^2+1)$ of the Markov trace satisfies $(u^4+1)\,z = u^6$.

1. *Let $p > 1$ be odd, $L$ an integral domain and $\zeta \in L$ a primitive $2p$-th root of unity, for example $L = \mathbb{Z}[\zeta_{2p}]$. Then $\zeta^4 + 1$ is a unit of $L$, and $(\zeta^4+1)\,z' = \zeta^6$ has exactly one solution $z' \in L$.*
2. *Let $K$ be a commutative ring with a unit $u$ and $z \in K$ as above, $x$ a combination of products of the $\sigma_i$ with coefficients in $\mathbb{Z}[q - q^{-1}]$, in particular the image of a braid, and $\varphi \colon K \to L$ a ring homomorphism with $\varphi(u) = \zeta$. Then $\varphi(\mathrm{tr}_M(x))$ is the Markov trace over $L$, with parameter $z'$, of the image of $x$.*
3. *For $p = 2$ and $u = i$ no $z \in \mathbb{Z}[i]$ satisfies $(u^4+1)\,z = u^6$.*

*So for all odd primes $p$ the values of the trace at $u = \zeta_{2p}$ are the images of the one element $\mathrm{tr}_M(x) \in \mathbb{Z}[u^{\pm1}, (u^4+1)^{-1}]$, and at $p = 2$ there is no Markov trace over $\mathbb{Z}[i]$ with this parameter.*

*Proof.* (1) $\eta = \zeta^4$ has odd order $p$, so $\eta = (\eta^2)^{(p+1)/2}$ and $\eta - 1$ is a multiple of $\eta^2 - 1 = (\eta - 1)(\eta + 1)$. Cancelling $\eta - 1 \ne 0$ shows that $\eta + 1$ is a unit. (2) Both sides are the Markov trace with the same parameter on the image of $x$, and that trace is unique. (3) The equation reads $2z = -1$. $\square$

**The Habiro expansion.** The trace does not take its values in the Habiro ring: $\mathrm{tr}_M(\sigma_1) = z$ is not in it. For $x$ on $n$ strands the product $u^{e}(u^4+1)^{n-1}\,\mathrm{tr}_M(x)$, with $e$ large enough, is a polynomial in $u$ and has a finite expansion $\sum_m a_m(u)\,(u;u)_m$ ([residue sum and Habiro expansion](#meqou-standard-model:prop:habiro-residue-sum-equivalence)).
