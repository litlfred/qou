A loop in $\mathbb{C} \setminus \Delta$ moves the three roots of the colour cubic and brings them back as
a set. So it is a braid, and the parallel transport along the motion of the roots depends only on this
braid. What has to be computed is the braid of a small loop around a point of $\Delta$.

We use the connection $d - 2\kappa\sum_{i<j} P_{ij}\, d\log(X_i - X_j)$ with
$\kappa = \ln q/(2\pi i)$, so that $q = e^{2\pi i\kappa}$. Here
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
(The conjugation is clear when $4\kappa$ is not a nonzero integer, and here $\kappa$ is imaginary. The quadratic
relation then holds for every complex $\kappa$, since both sides are analytic in $\kappa$.) So $\theta$ factors
through $H_3(q)$.

**Step 3: the braid is unique.** The braid $b$ is the same for all $\kappa$. For $q > 1$ the representation
$\theta$ is equivalent to the action of $B_3$ on $(\mathbb{C}^2)^{\otimes 3}$ by the $R$-matrix, by the
[theorem of Drinfeld and Kohno](#meqou-geometry-and-mass:prop:drinfeld-kohno-theorem). Take $q$
transcendental. Then a braid that acts trivially is trivial. Indeed $e_1 \otimes e_1 \otimes e_1$ is multiplied by
$q$ at each crossing and by $q^{-1}$ at each inverse crossing, so the exponent sum is $0$. The braid also acts
trivially on the two-dimensional block, and [these two facts](#meqou-foundations:prop:hecke-braid-three-faithful)
leave only the identity. So for this $q$ the map $\theta$ is injective, while
$\theta(b) = g^{-1}\Theta(\gamma)g$ is multiplicative in $\gamma$. Hence $b$ depends only on $\gamma$, and
$\gamma \mapsto b$ is a homomorphism $\beta\colon \pi_1(\mathbb{C}\setminus\Delta) \to B_3$. For every $\kappa$ we get
$\Theta = g\,(\theta\circ\beta)\,g^{-1}$, which is item 1.

**Step 4: the small loop is a half turn.** Let $\Delta$ vanish at $z_0$. Two roots meet there at a point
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
act by $h\,\theta(\sigma_1)\,h^{-1}$. Here $h$ is the transport along a motion from the base configuration to $x$, with a
relabelling. So $g^{-1}h$ belongs to a motion that brings the base configuration back as a set, and by Step 2 it is
$\theta(b')$ for a braid $b'$. Hence the braid $\beta$ of this loop has $\theta(\beta) = \theta(b'\sigma_1 b'^{-1})$. Since
$\theta$ is injective for the $q$ of Step 3, $\beta = b'\sigma_1b'^{-1}$ in $B_3$. This gives item 2.

**Step 5: the value at $q = 1$.** Here $\kappa = 0$, the connection is $d$, and every transport is the
identity. Then $\Theta(\gamma) = P(\pi)$, and for the small loop $\pi$ is the exchange $(i\,j)$ of the two roots that
meet at $z_0$: on the circle of radius $\varepsilon^2$ their distance is at most $C\varepsilon$.
This is item 3.

**What is formal.** All five steps are proved in Lean, with the flatness of the connection and with the part of
Artin's theorem that is used, that the half turns generate the motions. In the Lean theorem $\beta$ has the
permutation of the roots, and $\theta\circ\beta$ is, up to the fixed conjugation, the transport along the motion of the
roots for every $\kappa$. The Lean statement is for any representation of the symmetric group $S_3$ in a complete normed algebra
and for every complex $\kappa$. That the monodromy of this connection on three points factors through the Hecke
algebra is due to Kohno \cite{kohno1987}.
