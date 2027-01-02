Let $R$ be a commutative ring, let $q \in R$ be a unit and let $h = q - q^{-1}$. Let $E$ be an $R$-algebra with two invertible elements $\sigma_0, \sigma_1$ that satisfy the braid relation $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$ and $\sigma_i^2 = h\,\sigma_i + 1$. Let $t : E \to R$ be an $R$-linear map with

$$
  t(xy) = t(yx), \qquad t(1) = 2, \qquad t(\sigma_0) = h, \qquad t(\sigma_0\sigma_1) = -1 .
$$

Write $\Delta = \sigma_0\sigma_1\sigma_0$ for the electron word, and let $\gamma(\varphi) = 1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\sigma_0\sigma_1^{-1}$ be the standard representative of the [photon](#def:photon) with weights in $R$. Then:

1. the electron word reads in the product of two photons

$$
\begin{aligned}
  t\bigl(\Delta\,\gamma(\varphi)\gamma(\psi)\bigr) = {} & -(\varphi_0 + \varphi_1) - (\psi_0 + \psi_1) - h(\varphi_0 + \varphi_1)(\psi_0 + \psi_1) \\
  & - \varphi_0\psi_{01} - \varphi_{01}\psi_1 + (q^2 + q^{-2})(\varphi_1\psi_{01} + \varphi_{01}\psi_0) ;
\end{aligned}
$$

2. exchanging the two photons changes the reading by

$$
  t\bigl(\Delta\,\gamma(\varphi)\gamma(\psi)\bigr) - t\bigl(\Delta\,\gamma(\psi)\gamma(\varphi)\bigr)
  = (q^2 + 1 + q^{-2})\bigl[\varphi_{01}(\psi_0 - \psi_1) - \psi_{01}(\varphi_0 - \varphi_1)\bigr] ;
$$

3. the positron word reads the same as the electron word: $t\bigl(\Delta^{-1}\gamma(\varphi)\gamma(\psi)\bigr) = t\bigl(\Delta\,\gamma(\varphi)\gamma(\psi)\bigr)$;
4. the single words have the values $t(\Delta) = 0$, $t(\sigma_0^2\sigma_1^{-1}) = -h(q^2 + q^{-2})$ and $t(\sigma_0) = h$;
5. the trace on the two-dimensional block of $H_3(q)$ is such a map: the operators

$$
  \sigma_0(x, y) = (qx + y,\; -q^{-1}y), \qquad \sigma_1(x, y) = (-q^{-1}x,\; x + qy)
$$

on $R^2$ satisfy the relations, and their trace has the four properties of $t$.
