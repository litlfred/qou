Let $R$ be a commutative ring, let $q \in R$ be a unit and let $h = q - q^{-1}$. On the two-dimensional block of $H_3(q)$ let

$$
  \sigma_0 = \begin{pmatrix} q & 1 \\ 0 & -q^{-1} \end{pmatrix}, \qquad
  \sigma_1 = \begin{pmatrix} -q^{-1} & 0 \\ 1 & q \end{pmatrix}, \qquad
  \Delta = \sigma_0\sigma_1\sigma_0 ,
$$

and let $\gamma(\varphi) = 1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\sigma_0\sigma_1^{-1}$ be the standard representative of the [photon](#def:photon) with weights in $R$. Then:

1. the electron word reads in the product of two photons

$$
\begin{aligned}
  \operatorname{tr}\bigl(\Delta\,\gamma(\varphi)\gamma(\psi)\bigr) = {} & -(\varphi_0 + \varphi_1) - (\psi_0 + \psi_1) - h(\varphi_0 + \varphi_1)(\psi_0 + \psi_1) \\
  & - \varphi_0\psi_{01} - \varphi_{01}\psi_1 + (q^2 + q^{-2})(\varphi_1\psi_{01} + \varphi_{01}\psi_0) ;
\end{aligned}
$$

2. exchanging the two photons changes the reading by

$$
  \operatorname{tr}\bigl(\Delta\,\gamma(\varphi)\gamma(\psi)\bigr) - \operatorname{tr}\bigl(\Delta\,\gamma(\psi)\gamma(\varphi)\bigr)
  = (q^2 + 1 + q^{-2})\bigl[\varphi_{01}(\psi_0 - \psi_1) - \psi_{01}(\varphi_0 - \varphi_1)\bigr] ;
$$

3. $\Delta^2 = 1$, so the positron word $\Delta^{-1}$ reads the same as the electron word;
4. the single words have traces $\operatorname{tr}\Delta = 0$, $\operatorname{tr}(\sigma_0^2\sigma_1^{-1}) = -h(q^2 + q^{-2})$ and $\operatorname{tr}\sigma_0 = h$.
