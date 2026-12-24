A two-by-two matrix has its eigenlines over $R$ or not according to whether its discriminant is a square. The proof computes this discriminant for a photon from traces alone, completes the square, and reads each claim off the result.

**(1)** For a unit $u$, $\operatorname{tr}(uXu^{-1}) = \operatorname{tr}X$ and $(uXu^{-1})^2 = uX^2u^{-1}$, and $\Delta$ is built from $\operatorname{tr}X$ and $\operatorname{tr}X^2$. If $Xv = \lambda v$, then $(uXu^{-1})(uv) = \lambda\,uv$. So the number $\Delta$ and the eigenvalues belong to the class, and the pair of eigenlines moves with the representative.

**(2)** On the block $\operatorname{tr}\mathbf 1 = 2$, and $\sigma_0, \sigma_1$ have trace $h$ and determinant $-1$. The braid relation gives $\sigma_0\sigma_1\sigma_0 = h - \sigma_0 - \sigma_1$ there, and hence $\operatorname{tr}\sigma_0\sigma_1 = -1$. Polarise $\Delta$ to the bilinear form $B(X,Y) = 2\operatorname{tr}(XY) - \operatorname{tr}X\operatorname{tr}Y$. It vanishes when one argument is $\mathbf 1$, so the constant term of $\gamma$ does not contribute, and only the three directions $\sigma_0$, $\sigma_1$ and $V = \sigma_0\sigma_1^{-1}$ matter. With $\sigma_1^{-1} = \sigma_1 - h$, $\operatorname{tr}V = -(1+h^2)$ and $\det V = 1$,

$$
\begin{aligned}
  B(\sigma_0,\sigma_0) = B(\sigma_1,\sigma_1) &= h^2 + 4, & B(\sigma_0,\sigma_1) &= -(h^2+2),\\
  B(\sigma_1,V) = -B(\sigma_0,V) &= h(h^2+3), & B(V,V) &= (h^2+3)(h^2-1).
\end{aligned}
$$

The first line gives $(\varphi_0+\varphi_1)^2 + (h^2+3)(\varphi_0-\varphi_1)^2$. The second adds $(h^2+3)\bigl(-2h(\varphi_0-\varphi_1)\varphi_{01} + (h^2-1)\varphi_{01}^2\bigr)$. Completing the square in $\varphi_0 - \varphi_1$ gives the formula, because $h^2 - 1$ is $h^2$, which the square absorbs, minus $1$.

**(3)** Let $Y = 2\gamma - \operatorname{tr}\gamma$, the traceless double of $\gamma$. By Cayley–Hamilton $Y^2 = \Delta(\varphi)$, a scalar. If $\Delta(\varphi) = r^2$, then $(Y - r)(Y + r) = 0$, so $Y$ acts as $r$ on the image of $Y + r$ and as $-r$ on the image of $Y - r$, which is the claim for $2\gamma = Y + \operatorname{tr}\gamma$. Neither operator is zero, since $\operatorname{tr}(Y \pm r) = \pm 2r \neq 0$. The Lean statement reads a vector $v$ of the block as the element of the matrix algebra whose columns are multiples of $v$, so that operators act by left multiplication. Conversely, if $\gamma v = \lambda v$ with $v \neq 0$, applying $Y$ twice gives $(2\lambda - \operatorname{tr}\gamma)^2 v = \Delta(\varphi)v$, so $\Delta(\varphi)$ is a square in $R$ and is not negative.

**(4)** For $\varphi_{01} = 0$ the formula is $(\varphi_0+\varphi_1)^2 + (h^2+3)(\varphi_0-\varphi_1)^2 = 2(\varphi_0^2+\varphi_1^2) + (h^2+2)(\varphi_0-\varphi_1)^2$, which is positive unless both weights vanish.

**(5)** The criterion is the formula with the one negative term moved to the other side. At $\varphi = (h,-h,2)$ both squares on the left vanish, since $\varphi_0 - \varphi_1 = 2h = h\varphi_{01}$, and $\Delta = -4(h^2+3) < 0$.

**(6)** Put $\varphi_0 = \varphi_1 = 0$ in the formula. $\square$
