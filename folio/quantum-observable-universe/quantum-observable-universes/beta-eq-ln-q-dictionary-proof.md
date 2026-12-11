The dictionary is a change of variables. A positive weight $y_\lambda$ can be written uniquely as a power $q^{-E_\lambda}$ of the fixed base $q > 1$, and the exponent $E_\lambda$ is then the energy at inverse temperature $\beta = \ln q$, because $q^{-E} = e^{-E\ln q}$. Every claim follows from the fact that $\exp$ and $\ln$ are mutually inverse, increasing bijections between $\mathbb{R}$ and $(0, \infty)$.

*The energy solves the Boltzmann equation, uniquely.* For $q > 1$, $\beta = \ln q > 0$. With $E_\lambda = -\ln y_\lambda/\ln q$ we have $-\beta E_\lambda = \ln y_\lambda$, so $e^{-\beta E_\lambda} = e^{\ln y_\lambda} = y_\lambda$, which uses $y_\lambda > 0$. Conversely, if $e^{-\beta E} = y_\lambda$, taking logarithms gives $-\beta E = \ln y_\lambda$, and dividing by $\beta \neq 0$ gives $E = E_\lambda$.

*Order reversal.* The map $y \mapsto -\ln y/\beta$ is the composite of the increasing function $\ln$ with multiplication by the negative number $-1/\beta$, so it is strictly decreasing. Hence $E_{\lambda_1} \leq E_{\lambda_2}$ exactly when $y_{\lambda_2} \leq y_{\lambda_1}$, and the block of largest weight has the smallest energy, the ground state.

*Partition function.* Substituting $e^{-\beta E_\lambda} = y_\lambda$ term by term gives $\sum_\lambda d_\lambda e^{-\beta E_\lambda} = \sum_\lambda d_\lambda y_\lambda$, the same finite sum written in two sets of variables.

*The two inverse temperatures differ.* Write $\hbar_q = 1 - q^{-1}$, so $q = (1 - \hbar_q)^{-1}$ and $\ln q = -\ln(1 - \hbar_q) = \hbar_q + \hbar_q^2/2 + O(\hbar_q^3)$. Dividing by $\hbar_q$ gives $\ln q \cdot t_P = \ln q/\hbar_q = 1 + \hbar_q/2 + O(\hbar_q^2)$, which is not $1$ for $q > 1$; so $\beta = \ln q$ and $\beta_q = 1/\hbar_q$ are different parameters.

The weights $y_\lambda > 0$ are taken as given; the argument says nothing about their values. The Lean file `QOU/Core/QBetaEnergyDictionary.lean` proves the first three steps abstractly, for maps $\exp$ and $\log$ satisfying the inverse and monotonicity properties used above: `QOU.Thermo.boltzmann_energyOf`, `energyOf_unique`, `energyOf_le_iff` and `partition_sum_eq`. $\square$
