Let $q > 1$ be real, let $K_m = q^{-(2m+1)}$ for $m \ge 0$, and let $\lambda$ be a non-zero real number. The :defterm[cost of a slot]{#slot-cost} with fugacity $x \in [0, 1]$ is $\lambda$ times the logarithm of its joint factor,
$$
  c(x) \;=\; \lambda \ln \prod_{m \ge 0} (1 + x K_m) .
$$
With the inverse fidelity ratios $x_k(W)$ and the weights $w_k$ of the [colour–fidelity chart](#def:mass-tower-colour-fidelity), the :defterm[energy of a word]{#energy-of-a-word} $W$ is
$$
  E(W) \;=\; \sum_{k \ge 0} w_k \bigl( c(x_k(W)) - c(1) \bigr) .
$$

For $\lambda = q - q^{-1}$ this is the binding cost $\mathcal M(W)$ of that chart. This only names two numbers. That $\lambda$ is positive, that levels are independent, and that the rule applies to each piece of a link are assumptions, :refterm[N18]{#meqou-foundations:named-choice-n18} of the [named choices](#meqou-foundations:sec:introduction-named-choices).
