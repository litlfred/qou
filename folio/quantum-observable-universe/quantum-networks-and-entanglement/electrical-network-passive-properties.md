This remark collects properties of passive [networks](#def:electrical-network). Passivity is what makes the network behave like a circuit of resistors.

The voltage law has a converse. On a connected passive network, an antisymmetric voltage whose sum around every closed walk along edges is zero is $\varphi(x) - \varphi(y)$ on every edge for some potential $\varphi$.

On a Liouville network, $R(a,b)$ is defined for every pair $a, b$, does not depend on the solution $\varphi$ chosen, and equals the energy $\sum_x \varphi(x)(\Delta\varphi)(x)$. It is symmetric, $R(a,a) = 0$, and $R(a,b) > 0$ for $a \ne b$.

Two classical identities hold exactly on a passive network over $K$. *Thomson's principle:* among antisymmetric flows $\theta$ supported on the edges with $\sum_y \theta(x,y) = \mathbf 1_a(x) - \mathbf 1_b(x)$, the current $I_\varphi$ has the least energy $\tfrac12 \sum_{x,y} \theta(x,y)^2 / c(x,y)$, it is the only flow with that energy, and this least energy is $R(a,b)$. *Foster's theorem:* $\sum_{x,y} c(x,y)\,R(x,y) = 2\,(|V| - 1)$.
