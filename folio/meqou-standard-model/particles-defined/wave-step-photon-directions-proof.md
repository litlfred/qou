A product of two factors, each the identity plus one crossing, has only one term with two crossings. That term is $\sigma_0\sigma_1$, which is the vertex up to a multiple of $\sigma_0$, and its weight is the product of the two first-order weights. All four items follow from this.

**Item 1.** Expanding the product gives $S(f, g) = \mathbf{1} + f\sigma_0 + g\sigma_1 + fg\,\sigma_0\sigma_1$. The Hecke relation gives $\sigma_1^{-1} = \sigma_1 - h\mathbf{1}$, so $V = \sigma_0\sigma_1 - h\sigma_0$ and $\sigma_0\sigma_1 = V + h\sigma_0$. Substituting,
$$
  S(f, g) = \mathbf{1} + (f + hfg)\,\sigma_0 + g\,\sigma_1 + fg\,V .
$$

**Item 2.** By item 1 every difference $S(f, g) - \mathbf{1}$ lies in $W$. Conversely, three steps already give a spanning set. The steps $S(1, 0)$ and $S(0, 1)$ give $\sigma_0$ and $\sigma_1$. The step $S(1, 1)$ gives $(1 + h)\sigma_0 + \sigma_1 + V$, and subtracting multiples of the first two leaves $V$.

**Item 3.** When $fg = 0$ the last term of the expansion vanishes. This is the case when $f$ and $g$ are multiples of one $\varepsilon$ with $\varepsilon^2 = 0$, which is what first order means here. The four elements $\mathbf{1}, \sigma_0, \sigma_1, V$ are linearly independent in $H_3(R, q)$: in the standard basis, $V = T_{01} - hT_0$ is the only one with a $T_{01}$ term. So $V$ is not a combination of $\sigma_0$ and $\sigma_1$.

**Item 4.** By the same independence, $\gamma(\varphi_0, \varphi_1, \varphi_{01}) = S(f, g)$ holds exactly when the three weights of item 1 agree: $\varphi_0 = f + hfg$, $\varphi_1 = g$ and $\varphi_{01} = fg$. The first and third give $f = \varphi_0 - h\varphi_{01}$, and the third then reads $\varphi_{01} = (\varphi_0 - h\varphi_{01})\varphi_1$. Conversely, if this equation holds, then $f = \varphi_0 - h\varphi_{01}$ and $g = \varphi_1$ satisfy all three. $\square$
