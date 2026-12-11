*Scaling.* Put $\hat\theta = u^2\theta$. On $H$ the form $du \wedge \theta$ vanishes, so $d\hat\theta|_H = u^2\, d\theta|_H$, and since $F_A$ is fixed, $f_{\hat\theta} = u^{-2} f_\theta$. The volume form scales as $\hat\theta \wedge d\hat\theta = u^4\, \theta\wedge d\theta$. Hence

$$
  \mathfrak{S}^{(3)}_q[A, u^2\theta]
  \;=\; \int_M f_\theta^2 \; \theta\wedge d\theta
  \;+\; \int_M \lvert f_\theta\rvert^3\, u^{-2} \; \theta\wedge d\theta ,
$$

and the first term does not depend on $u$.

*Webster term.* By the transformation law of Jerison and Lee in dimension $3$, $R_{u^2\theta} = u^{-3}\bigl(4\Delta_b u + R_\theta u\bigr)$, and after integration by parts on the compact manifold $M$,

$$
  \mathcal{E}_W[u^2\theta] \;=\; \int_M \bigl(4\lvert d_b u\rvert_\theta^2 + R_\theta\, u^2\bigr)\, \theta\wedge d\theta ,
$$

the CR Yamabe energy \cite{jerison-lee1987}.

*First variation.* Take $u = 1 + \varepsilon v$ with $v$ smooth, so $u > 0$ for small $\varepsilon$. Then $\lvert d_b u\rvert^2 = \varepsilon^2 \lvert d_b v\rvert^2$, and the derivative at $\varepsilon = 0$ of the total functional is

$$
  \int_M \bigl(2\kappa^{-1} R_\theta - 2\lvert f_\theta\rvert^3\bigr)\, v \; \theta\wedge d\theta .
$$

This vanishes for every smooth $v$ if and only if the continuous function $2\kappa^{-1}R_\theta - 2\lvert f_\theta\rvert^3$ vanishes identically, that is, $R_\theta = \kappa\lvert f_\theta\rvert^3$. Taking $v$ constant gives the homothety statement: with $u = \lambda$, the total is $\kappa^{-1}\lambda^2 \int R_\theta + \lambda^{-2}\int \lvert f_\theta\rvert^3$ plus a constant, and its derivative at $\lambda = 1$ vanishes if and only if $\int R_\theta = \kappa\int\lvert f_\theta\rvert^3$. $\square$
