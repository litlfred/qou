*Let $\tau, \kappa > 0$ be the coefficients of the [hydrogen scale balance](#prop:rydberg-scale-balance), so that hydrogen's ground level is $-\kappa^2/(4\tau)$, and write $E_h = \kappa^2/(2\tau)$. Place two electrons in one $1s$ orbital of scale $s$ about a nucleus of charge $Z$.*

*The energy.* The orbital of scale $s > 0$ is $\varphi_s(x) = (\pi s^3)^{-1/2}\, e^{-\lvert x\rvert/s}$ on $\mathbb{R}^3$, with $\int \varphi_s^2 = 1$. The two-electron energy is
$$
  E(s) = 2\tau \int \lvert\nabla\varphi_s\rvert^2
    \;-\; 2Z\kappa \int \frac{\varphi_s(x)^2}{\lvert x\rvert}\,dx
    \;+\; \kappa \iint \frac{\varphi_s(x)^2\,\varphi_s(y)^2}{\lvert x - y\rvert}\,dx\,dy .
$$
*The first term is the quantum pressure of each electron. The other two are attraction and repulsion through the Green function of the same Laplacian in three dimensions. The input is this form of the energy: the repulsion between like charges, with sign $+$, extends the named hypothesis behind the hydrogen balance.*

*Then:*

1. *the double integral converges and equals $J/s$ with $J = 5/8$, so that*
$$
  E(s) = \frac{2\tau}{s^2} - \frac{(2Z - J)\,\kappa}{s};
$$
2. *for every $s > 0$, $E(s) \ge E_{\min}$, with equality at $s = 4\tau/((2Z - J)\kappa)$ if $Z > 5/16$, where*
$$
  E_{\min} = -\Bigl(Z - \frac{5}{16}\Bigr)^2 E_h ,
$$
*which is $-729/256\,E_h$ for helium ($Z = 2$), at the screened charge $Z - 5/16$.*

The value is an energy that a normalised function attains, so the infimum of the energy over all normalised functions is not larger; the [Hylleraas convergence remark](#rem:helium-hylleraas-convergence) improves it.
