Let $R$ be a commutative ring and $V$ a finite set. A **:defterm[network]{#electrical-network}** on $V$ over $R$ is a function $c \colon V \times V \to R$ with $c(x,y) = c(y,x)$, the *conductance* between $x$ and $y$; the value $0$ means that there is no edge. Its *Laplacian* and *current* are

$$
(\Delta\varphi)(x) = \sum_{y} c(x,y)\,\bigl(\varphi(x) - \varphi(y)\bigr),
\qquad
I_\varphi(x,y) = c(x,y)\,\bigl(\varphi(x) - \varphi(y)\bigr),
$$

for a potential $\varphi \colon V \to R$. Both laws of Kirchhoff hold over $R$ with no order and no division. The net current leaving $x$ is $(\Delta\varphi)(x)$, and these net currents sum to zero over $V$ (the current law). The voltage drops $\varphi(x) - \varphi(y)$ sum to zero around every closed walk, because the sum telescopes (the voltage law).

Let $S \subseteq V$ be a set of vertices, the *terminals*. The **:defterm[response]{#network-response}** of the network on $S$ is the relation

$$
\Lambda_S = \bigl\{\, \bigl(\varphi|_S,\ (\Delta\varphi)|_S\bigr) \;:\; \varphi \colon V \to R,\ (\Delta\varphi)(x) = 0 \text{ for all } x \notin S \,\bigr\} \subseteq R^S \times R^S
$$

between the potentials on $S$ and the net currents that leave the vertices of $S$, when no current is lost elsewhere. It is defined for every network, and it uses no order on the vertices, no ground vertex and no division.

Let $a, b \in V$. When some potential $\varphi$ has $\Delta\varphi = \mathbf 1_a - \mathbf 1_b$, the **:defterm[effective resistance]{#effective-resistance}** between $a$ and $b$ is its voltage drop

$$
R(a,b) = \varphi(a) - \varphi(b), \qquad \Delta\varphi = \mathbf 1_a - \mathbf 1_b .
$$

It does not depend on $\varphi$. Because the conductances are symmetric, $\sum_x \psi(x)(\Delta\varphi)(x) = \sum_x \varphi(x)(\Delta\psi)(x)$. If $\varphi$ and $\psi$ both solve the equation, the left side is $\psi(a) - \psi(b)$ and the right side is $\varphi(a) - \varphi(b)$. A matrix computes $R(a,b)$ when one determinant is a unit of $R$, and the choice of matrix does not matter ([elimination in any order](#prop:network-response-elimination)).

Order enters only through one further hypothesis. The network is *passive* when $R$ is an ordered field $K$ and $c(x,y) \ge 0$ for all $x, y$. A passive network is *Liouville* if $\Delta\varphi = 0$ forces $\varphi$ to be constant, and a finite passive network is Liouville exactly when its graph of positive conductances is connected. On a Liouville network, $\Delta\varphi = J$ has a solution if and only if $\sum_x J(x) = 0$, and the solution is unique up to a constant. So on a Liouville network $R(a,b)$ is defined for every pair $a, b$ ([properties of passive networks](#rem:electrical-network-passive-properties)).
