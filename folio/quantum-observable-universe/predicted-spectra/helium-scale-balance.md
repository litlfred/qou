*Let $\tau, \kappa > 0$ be the coefficients of the [hydrogen scale balance](#prop:rydberg-scale-balance), so that hydrogen's ground level is $-\kappa^2/(4\tau)$, and write $E_h = \kappa^2/(2\tau)$. Place two electrons in one $1s$ orbital of scale $s$ about a nucleus of charge $Z$.*

*Inputs.* (a) The kinetic term is the quantum pressure of each electron, and attraction and repulsion are the Green function of the same Laplacian in three dimensions; the repulsion between like charges, with sign $+$, extends the named hypothesis behind the hydrogen balance. (b) Pressure has degree $-2$ and each Green-function term degree $-1$ in $s$, so the energy is
$$
  E(s) = \frac{2\tau}{s^2} - \frac{(2Z - J)\,\kappa}{s},
$$
*where $J$ is the Green-function pairing of the two unit-scale densities $\rho(r) = 4r^2 e^{-2r}$.* (c) By Newton's shell theorem this pairing is the combination $J = 2\int \rho(R)\,Q(R)/R\,dR$ of the radial moments $\int_0^\infty r^k e^{-ar}dr$, with $Q(R) = \int_0^R \rho$.

*Then:*

1. *$J = 5/8$;*
2. *for every $s > 0$, $E(s) \ge E_{\min}$, with equality at $s = 4\tau/((2Z - J)\kappa)$, where*
$$
  E_{\min} = -\Bigl(Z - \frac{5}{16}\Bigr)^2 E_h ,
$$
*which is $-729/256\,E_h$ for helium ($Z = 2$), at the screened charge $Z - 5/16$.*

The value is a variational upper bound for that Hamiltonian; the [Hylleraas convergence remark](#rem:helium-hylleraas-convergence) improves it.
