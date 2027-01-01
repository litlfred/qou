Let $R$ be an ordered commutative ring, let $q \in R$ be a unit, and write $h = q - q^{-1}$ and $[3]_q = q^2 + 1 + q^{-2} = h^2 + 3$. For an endomorphism $X$ of the two-dimensional block $V_{[2,1]}$ of $H_3(R,q)$ put $\Delta(X) = 2\operatorname{tr}(X^2) - \operatorname{tr}(X)^2$ (the trace-intrinsic discriminant, equal to $\operatorname{tr}(X)^2 - 4\,\mathrm{tr}(\Lambda^2 X)$). For a [photon](#def:photon) with standard representative $\gamma = \mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1}$, write $\Delta(\varphi)$ for $\Delta$ of the action of $\gamma$ on the block. Call the photon *linear* if $\Delta(\varphi) > 0$ and *circular* if $\Delta(\varphi) < 0$.

1. *(It belongs to the photon.)* $\Delta$ and the eigenvalues are the same for every representative $u\gamma u^{-1}$, and $u$ carries the eigenlines of $\gamma$ to those of $u\gamma u^{-1}$.
2. *(Formula.)*
$$
  \Delta(\varphi) \;=\; (\varphi_0 + \varphi_1)^2 + [3]_q\bigl((\varphi_0 - \varphi_1 - h\varphi_{01})^2 - \varphi_{01}^2\bigr).
$$
3. *(Eigenlines.)* If $\Delta(\varphi) = r^2$ with $r \neq 0$ in $R$, then $2\gamma - \operatorname{tr}\gamma + r$ and $2\gamma - \operatorname{tr}\gamma - r$ are nonzero, and every nonzero vector in the image of the first (second) is an eigenvector of $2\gamma$ with eigenvalue $\operatorname{tr}\gamma + r$ ($\operatorname{tr}\gamma - r$). If the photon is circular, then $\gamma$ has no eigenvector over $R$ in the block.
4. *(No vertex term.)* If $\varphi_{01} = 0$ and $(\varphi_0, \varphi_1) \neq (0,0)$, the photon is linear.
5. *(Circular photons.)* The photon is circular exactly when $(\varphi_0 + \varphi_1)^2 + [3]_q(\varphi_0 - \varphi_1 - h\varphi_{01})^2 < [3]_q\,\varphi_{01}^2$. For every $q$ this occurs, for example at $\varphi = (h, -h, 2)$, where $\Delta = -4[3]_q$.
6. *(The vertex alone.)* $\Delta(0, 0, \varphi_{01}) = [3]_q(h^2 - 1)\varphi_{01}^2$.
