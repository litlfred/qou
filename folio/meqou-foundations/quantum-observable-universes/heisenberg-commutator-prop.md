Over any [aether algebra](#def:aether-parameter) $R$ (with unit $q \in R^{\times}$ and inverse parameter $u = q^{-1}$), let $J \in R$. Model the affine fibre polynomial algebra of $\mathbb{P}^1(\mathbb{C})$ by the polynomial ring $R[x]$, and the fibre observables by $R$-linear operators on it: position $\hat{X}$ is multiplication by $x$, and momentum is $\hat{P} = J\,D_u$, where

$$
  (D_u f)(x) = \frac{f(x) - f(ux)}{x}
$$

is the divided $u$-difference, a polynomial for every $f \in R[x]$. Then $\hat{X}$ and $\hat{P}$ satisfy the $q$-deformed Heisenberg relation

$$
  \hat{P}\hat{X} - q^{-1}\,\hat{X}\hat{P} \;=\; J\hbar_q \cdot \mathrm{Id},
$$

so the $q$-commutator of the two observables is the [$q$-deformed commutator](#def:q-deformed-commutator) $J\hbar_q$, with $\hbar_q = 1 - q^{-1}$ the :refterm[quantum Planck constant]{#quantum-planck-constant}. Written in $u$, the relation is $\hat{P}\hat{X} - u\,\hat{X}\hat{P} = J\hbar(u)\cdot\mathrm{Id}$ with $\hbar(u) = 1 - u$, for every $u \in R$, and it interpolates between the classical and maximally-uncertain regimes at the two ends of the range of $u$:

1. At $q = 1$, $\hbar_q = 0$, so $\hat{P}\hat{X} = \hat{X}\hat{P}$: the observables commute (:refterm[classical limit]{#classical-limit-functor}).
2. At the formal limit point $u = 0$ of $q \to \infty$, $\hbar(0) = 1$, so $\hat{P}\hat{X} = J \cdot \mathrm{Id}$ (maximal uncertainty).
