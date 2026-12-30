**Scope.** Items 1, 2 and 4 are elementary. Item 3 is conditional on the two saddle-point formulas stated in it, which come from Laplace's method for the state sum and from the gluing equations of the manifold.

The idea is that the exponent and the constant respond differently to a change of convention. A convention multiplies $c_\sigma$ by a constant, and constants cancel in a logarithmic slope. So the exponent can be compared across conventions, while the constant cannot. The constant is then recovered from a different source, the saddle point, where it turns out to be independent of the Hessian.

**Item 1: invariance of the exponent.** For positive $c_1, c_2$ and $t_1 \neq t_2$, put $p_{12} = (\log c_1 - \log c_2)/(\log t_1 - \log t_2)$. Replacing $c_i$ by $Ac_i$ with $A > 0$ adds $\log A$ to both logarithms in the numerator, and the difference does not change. The denominator is untouched. So $p_{12}$ is the same in every normalisation, and any offset between conventions, such as the factor $2$ inside the logarithm of DGLZ, a $+\log 2$ or a $\log\pi$, is invisible to it.

**Item 2: constancy of $k$ is the exponent $-\tfrac12$.** With $t_i = |\tau_i| > 0$, the logarithm is injective on positive reals, so
$$
  c_1\sqrt{t_1} = c_2\sqrt{t_2}
  \iff \log c_1 + \tfrac12\log t_1 = \log c_2 + \tfrac12\log t_2
  \iff \log c_1 - \log c_2 = -\tfrac12(\log t_1 - \log t_2).
$$
Dividing by $\log t_1 - \log t_2 \neq 0$ shows that this is exactly $p_{12} = -\tfrac12$. So a check that $k = c_\sigma|\tau|^{1/2}$ agrees between two manifolds with distinct $|\tau|$ says only that the slope between them is $-\tfrac12$, and nothing more. The same algebra settles the residual-risk remark. If $k_{\mathrm{meas}}(c) = k_{\mathrm{true}}\,g(c)$ with $k_{\mathrm{true}} \neq 0$, then $k_{\mathrm{meas}}(c_1) = k_{\mathrm{meas}}(c_2)$ forces $g(c_1) = g(c_2)$, which rules out every cusp factor with $g(1) \neq g(2)$.

**Item 3: the constant from the saddle.** Assume the two saddle-point formulas of item 3. Then
$$
  k^2 = c_\sigma^2\,|\tau_{\mathrm{DG}}|
  = \frac{(2\sin\theta^\ast)^2}{|\cot\theta^\ast|}\cdot\frac{|\cot\theta^\ast|}{2}
  = \frac{(2\sin\theta^\ast)^2}{2}.
$$
The Hessian $|\Lambda''(\theta^\ast)| = |\cot\theta^\ast|$ enters $c_\sigma$ through the Gaussian width and $\tau_{\mathrm{DG}}$ as its determinant, and it cancels between the two. That is why its value is never needed. The saddle condition $\Lambda'(\theta^\ast) = -\log(2\sin\theta^\ast) = 0$ says $2\sin\theta^\ast = 1$, so $k^2 = \tfrac12$. Since $c_\sigma > 0$, $k = 2^{-1/2}$. No trace field, cusp number or choice of manifold was used.

**Item 4: the one-variable case.** For the figure-eight sum, the saddle lies in $(\pi/2, \pi)$, where the cosine is negative. There $\sin\theta^\ast = \tfrac12$ forces $\cos\theta^\ast = -\sqrt3/2$, so $\theta^\ast = 5\pi/6$ and $\cot\theta^\ast = -\sqrt3$. The saddle formula for $c_\sigma$ then reads $c_\sigma^2\sqrt3 = (2\sin\theta^\ast)^2 = 1$, that is, $c_\sigma = 3^{-1/4}$. Here the Stirling factor is pinned to $1$ by the saddle condition itself, so the value comes from the single summation variable and not from any property of $4_1$. The second derivative used throughout is $\Lambda'' = -\cot$, computed in the proof of [Rivin concavity](#meqou-geometry-and-mass:thm:rivin-concavity-one-tetrahedron). ∎
