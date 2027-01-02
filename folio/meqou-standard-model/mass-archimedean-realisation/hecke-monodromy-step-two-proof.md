A loop in $\mathbb{C} \setminus \Delta$ moves the three roots of the colour cubic and brings them back as
a set. So it is a braid, and the parallel transport along the motion of the roots depends only on this
braid. What has to be computed is the braid of a small loop around a point of $\Delta$.

We use the connection $d - 2\kappa\sum_{i<j} P_{ij}\, d\log(X_i - X_j)$ with $q = e^{2\pi i\kappa}$, where
$P_{ij}$ exchanges the tensor factors $i$ and $j$. Since $\Omega = P - \tfrac12$, it is the connection of
the text with $\lambda = 2\kappa$, after the twist by a flat line bundle.

**Step 1: the roots move.** The pairs $(X, z)$ with $P(X,z) = 0$ and $z \notin \Delta$ cover
$\mathbb{C}\setminus\Delta$ three times: no two roots meet there, so the inverse function theorem
gives each root as a function of $z$ nearby, and the roots stay bounded while $z$ does. Hence along a path $\gamma$
the ordered triple $x$ of roots moves along a path $\Gamma$ of configurations, and homotopic paths
give homotopic motions. If $\gamma$ is a loop, $\Gamma$ ends at $x \circ \pi$ for a permutation $\pi$.
Put $\Theta(\gamma) = P(\pi)\,T(\Gamma)$, with $T$ the parallel transport. It depends only on the class of
$\gamma$ because the connection is [flat](#prop:kz-flat-every-n).

It is multiplicative because relabelling the points relabels the connection:
$T(\Gamma\circ\pi) = P(\pi)^{-1}T(\Gamma)P(\pi)$. On a straight segment both sides solve the same linear
equation, and every path is homotopic to a chain of segments. So $\Theta$ is the monodromy
representation of the pulled-back bundle.

**Step 2: every motion is a braid.** The half turns of neighbouring points, together with the relabellings,
generate all motions of three points up to homotopy. This is Artin's theorem. So there is a braid $b$
with permutation $\pi$ such that $\Theta(\gamma) = g\,\theta(b)\,g^{-1}$. Here $\theta$ is the representation
of $B_3$ with $\sigma_j$ acting as the half turn, and $g$ is the transport from a fixed base
configuration to $x$, the same for all loops. Each half turn satisfies $(\theta(\sigma_j) - q)(\theta(\sigma_j)+q^{-1}) = 0$:
near the meeting of the two points only the term $2\kappa P_{ij}\,d\log(X_i - X_j)$ is singular, and it
gives $P e^{2\pi i \kappa P}$ up to conjugation, with $P = P_{ij}$. This is $q$ where $P = 1$ and $-q^{-1}$ where $P = -1$.
So $\theta$ factors through $H_3(q)$, and item 1 follows.

**Step 3: the small loop is a half turn.** Let $\Delta$ vanish at $z_0$. Two roots meet there at a point
$x_0$, with $\partial_X P = 0$, while $\partial_X^2 P \neq 0$ and $\partial_z P \ne 0$. Put $z = z_0 + w^2$ and
$X = x_0 + wy$. Then $P(X,z) = w^2F(w,y)$ for a polynomial $F$ with

$$
  F(0,y) = \tfrac12\partial_X^2P\; y^2 + \partial_z P .
$$

This has a simple root $y_0 \neq 0$, and the implicit function theorem continues it to a root $y(w)$ of
$F(w, \cdot)$. So the two roots that meet are $x_0 + w\,y(w)$ and $x_0 - w\,y(-w)$. When $z$ runs once
around $z_0$, $w$ runs through a half circle from $w$ to $-w$, and the two formulas change places. The
difference of the two roots is $w\,(y(w) + y(-w))$, and its second factor stays close to $2y_0$, so the
difference makes a half turn. The third root stays away.

To see that this motion is the standard half turn, describe a configuration by the midpoint $m$ of the two
points, and by numbers $v, u$ with third point $m + e^{v}$ and difference of the two points $e^{v+u}$. The
configurations with $\operatorname{Re} u < \ln 2$ are allowed, and these $(m, v, u)$ form a convex set, so two paths with the same ends are homotopic. The motion
adds $\pi i$ to the last coordinate, as the half turn does. So a path from the base point to $z_0$, the small circle, and the way back
act by $h\,\theta(\sigma_1)\,h^{-1}$ for an invertible $h$. This is item 2.

**Step 4: the value at $q = 1$.** Here $\kappa = 0$, the connection is $d$, and every transport is the
identity. Then $\Theta(\gamma) = P(\pi)$, and for the small loop $\pi$ is the exchange $(i\,j)$ of the two roots that
meet at $z_0$: on the circle of radius $\varepsilon^2$ their distance is at most $C\varepsilon$.
This is item 3.

**What is formal.** All four steps are proved in Lean, with Artin's theorem and the flatness of the
connection. The Lean statement is for any representation of the symmetric group $S_3$ in a complete normed algebra
and for every complex $\kappa$. That the monodromy of this connection on three points factors through the Hecke
algebra is due to Kohno \cite{kohno1987}.
