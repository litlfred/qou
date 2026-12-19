The formula $C_q = FE + (qK + q^{-1}K^{-1} - (q + q^{-1}))/(q - q^{-1})^2$
is a well-defined element of $\mathcal{U}_q(\mathfrak{su}(2))$
whenever $(q - q^{-1})$ is invertible in the ground ring $R$.
Centrality is verified directly using the defining relations of
$\mathcal{U}_q(\mathfrak{su}(2))$: the commutator
$[E, F] = (K - K^{-1})/(q - q^{-1})$ and the $K$-relations
$KEK^{-1} = q^2 E$, $KFK^{-1} = q^{-2} F$; the computation (Kassel VI.4) is as follows.

The constant term $-(q + q^{-1})/(q - q^{-1})^2$ is a scalar and is central, so centrality of $C_q$ is centrality of $FE + (qK + q^{-1}K^{-1})/(q - q^{-1})^2$. It suffices to check commutation with the four generators, since an element commuting with the generators commutes with every product and sum of them. Write $h = q - q^{-1}$ and $C' = FE + (qK + q^{-1}K^{-1})/h^2$.

*$K^{\pm1}$.* $FE$ has weight $0$: $K(FE)K^{-1} = (q^{-2}F)(q^2E) = FE$. So $K^{\pm1}$ commutes with $FE$, and trivially with $K^{\pm1}$.

*$E$.* From $[E,F] = (K - K^{-1})/h$, $[E, FE] = [E,F]\,E = (KE - K^{-1}E)/h = (q^2EK - q^{-2}EK^{-1})/h$. From $KE = q^2EK$ and $K^{-1}E = q^{-2}EK^{-1}$, $[E, qK + q^{-1}K^{-1}] = q(1 - q^2)EK + q^{-1}(1 - q^{-2})EK^{-1} = h\,(-q^2EK + q^{-2}EK^{-1})$. Dividing the second by $h^2$ and adding, $[E, C'] = 0$.

*$F$.* $[F, FE] = F[F,E] = -(FK - FK^{-1})/h$. From $KF = q^{-2}FK$ and $K^{-1}F = q^2FK^{-1}$, $[F, qK + q^{-1}K^{-1}] = q(1 - q^{-2})FK + q^{-1}(1 - q^2)FK^{-1} = h\,(FK - FK^{-1})$. Dividing by $h^2$ and adding, $[F, C'] = 0$. $\square$
