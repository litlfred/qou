Let $R$ be a commutative ring and $V$ a finite set. A **:defterm[network]{#electrical-network}** on $V$ over $R$ is a function $c \colon V \times V \to R$ with $c(x,y) = c(y,x)$, the *conductance* between $x$ and $y$; the value $0$ means that there is no edge. Its *Laplacian* and *current* are

$$
(\Delta\varphi)(x) = \sum_{y} c(x,y)\,\bigl(\varphi(x) - \varphi(y)\bigr),
\qquad
I_\varphi(x,y) = c(x,y)\,\bigl(\varphi(x) - \varphi(y)\bigr),
$$

for a potential $\varphi \colon V \to R$. Both laws of Kirchhoff hold over $R$ with no order and no division. The net current leaving $x$ is $(\Delta\varphi)(x)$, and these net currents sum to zero over $V$ (the current law). The voltage drops $\varphi(x) - \varphi(y)$ sum to zero around every closed walk, because the sum telescopes (the voltage law).

Grounding the network at $r \in V$ gives the reduced Laplacian $L^{(r)}$, the matrix of $\Delta$ on the vertices other than $r$, and its determinant $T_r(N) = \det L^{(r)} \in R$, the *Kirchhoff cofactor*. When $T_r(N)$ is a unit of $R$, the adjugate of $L^{(r)}$ divided by $T_r(N)$ gives a potential $\varphi$ with $\Delta\varphi = \mathbf 1_a - \mathbf 1_b$, and the **:defterm[effective resistance]{#effective-resistance}** between $a, b \in V$ is its voltage drop

$$
R(a,b) = \varphi(a) - \varphi(b), \qquad \Delta\varphi = \mathbf 1_a - \mathbf 1_b .
$$

Order enters only through one further hypothesis. The network is *passive* when $R$ is an ordered field $K$ and $c(x,y) \ge 0$ for all $x, y$. Passivity is what makes the network behave like a circuit of resistors. Conversely to the voltage law, on a connected passive network an antisymmetric voltage whose sum around every closed walk along edges is zero is $\varphi(x) - \varphi(y)$ on every edge for some potential $\varphi$. A passive network is *Liouville* if $\Delta\varphi = 0$ forces $\varphi$ to be constant, and a finite passive network is Liouville exactly when its graph of positive conductances is connected. On a Liouville network, $\Delta\varphi = J$ has a solution if and only if $\sum_x J(x) = 0$, and the solution is unique up to a constant. So $R(a,b)$ is defined for every pair $a, b$, does not depend on the solution $\varphi$ chosen, and equals the energy $\sum_x \varphi(x)(\Delta\varphi)(x)$. It is symmetric, $R(a,a) = 0$, and $R(a,b) > 0$ for $a \ne b$.

Two classical identities hold exactly on a passive network over $K$. *Thomson's principle:* among antisymmetric flows $\theta$ supported on the edges with $\sum_y \theta(x,y) = \mathbf 1_a(x) - \mathbf 1_b(x)$, the current $I_\varphi$ has the least energy $\tfrac12 \sum_{x,y} \theta(x,y)^2 / c(x,y)$, it is the only flow with that energy, and this least energy is $R(a,b)$. *Foster's theorem:* $\sum_{x,y} c(x,y)\,R(x,y) = 2\,(|V| - 1)$.
