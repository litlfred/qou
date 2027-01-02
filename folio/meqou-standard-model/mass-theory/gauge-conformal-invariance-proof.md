The eigenvalues of the [transfer matrix](#def:transfer-matrix-operator) are pure powers of $q$, up to sign. A ratio of powers of a monomial is again a monomial, whose exponent is the difference of the two powers, so changing $q$ can only rescale it by a power of $q'/q$ fixed by that difference.

**The eigenvalues.** The matrix $T_{\gamma e}(q)$ has trace $q - q^{-1}$ and determinant $-1$, so its characteristic polynomial is $\lambda^2 - (q - q^{-1})\lambda - 1 = (\lambda - q)(\lambda + q^{-1})$. Hence $\lambda_+(q) = q$ and $\lambda_-(q) = -q^{-1}$, both nonzero for $q \neq 0$.

**The pole ratios.** Dividing powers of these eigenvalues gives

$$
  \frac{\lambda_+(q)^{n}}{\lambda_+(q)^{m}} = q^{\,n-m},
  \qquad
  \frac{\lambda_-(q)^{n}}{\lambda_-(q)^{m}} = (-1)^{n-m}\, q^{-(n-m)}.
$$

Each ratio depends on $n$ and $m$ only through the separation $n - m$.

**The deformation.** Replacing $q$ by $q'$ multiplies the first ratio by $(q'/q)^{n-m}$ and the second by $(q'/q)^{-(n-m)}$, and leaves the sign $(-1)^{n-m}$ unchanged. This is the stated transformation with $\alpha(q, q') = q'/q$, which involves only $q$ and $q'$. Two pairs of poles with the same separation are rescaled by the same factor, so their ratio to each other is unchanged by the deformation. $\square$
