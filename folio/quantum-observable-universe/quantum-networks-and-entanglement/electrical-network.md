Let $K$ be an ordered field and $V$ a finite set. A **:defterm[network]{#electrical-network}** on $V$ is a function $c \colon V \times V \to K$ with $c(x,y) = c(y,x) \ge 0$, the *conductance* between $x$ and $y$; the value $0$ means that there is no edge. Its *Laplacian* and *current* are

$$
(\Delta\varphi)(x) = \sum_{y} c(x,y)\,\bigl(\varphi(x) - \varphi(y)\bigr),
\qquad
I_\varphi(x,y) = c(x,y)\,\bigl(\varphi(x) - \varphi(y)\bigr),
$$

for a potential $\varphi \colon V \to K$. The net current leaving $x$ is $(\Delta\varphi)(x)$ (Kirchhoff's current law), and the voltage drops $\varphi(x) - \varphi(y)$ sum to zero around every closed walk (the voltage law). Conversely, on a connected network an antisymmetric voltage whose sum around every closed walk along edges is zero is $\varphi(x) - \varphi(y)$ on every edge for some potential $\varphi$.

The network is *Liouville* if $\Delta\varphi = 0$ forces $\varphi$ to be constant. A finite network is Liouville exactly when its graph of positive conductances is connected. On a Liouville network, $\Delta\varphi = J$ has a solution if and only if $\sum_x J(x) = 0$, and the solution is unique up to a constant.

The **:defterm[effective resistance]{#effective-resistance}** between $a, b \in V$ is

$$
R(a,b) = \varphi(a) - \varphi(b), \qquad \Delta\varphi = \mathbf 1_a - \mathbf 1_b ,
$$

which on a Liouville network does not depend on the solution $\varphi$ chosen. It equals the energy $\sum_x \varphi(x)(\Delta\varphi)(x)$. It is symmetric, $R(a,a) = 0$, and $R(a,b) > 0$ for $a \ne b$.

Two classical identities hold exactly over $K$. *Thomson's principle:* among antisymmetric flows $\theta$ supported on the edges with $\sum_y \theta(x,y) = \mathbf 1_a(x) - \mathbf 1_b(x)$, the current $I_\varphi$ has the least energy $\tfrac12 \sum_{x,y} \theta(x,y)^2 / c(x,y)$, it is the only flow with that energy, and this least energy is $R(a,b)$. *Foster's theorem:* $\sum_{x,y} c(x,y)\,R(x,y) = 2\,(|V| - 1)$.
