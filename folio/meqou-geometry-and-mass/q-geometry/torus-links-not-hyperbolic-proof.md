The complement of a torus link has a circle action. A circle action on a quotient of $H^3$ lifts to a motion of $H^3$, and the end of the motion is an isometry that commutes with the whole deck group. Isometries that commute with a fixed isometry have
little freedom, so the deck group is too small for a finite volume.

**Step 1: the lifted motion.** Let $q \colon H^3 \to X$ be a covering whose fibres are the orbits of the isometries over $X$, and let $\Phi_t$ be a motion of $X$ with $\Phi_0 = \Phi_{2\pi} = \mathrm{id}$. Since $\mathbb{R} \times H^3$ is simply connected, the map $(t, y) \mapsto \Phi_t(q(y))$
lifts to $G \colon \mathbb{R} \times H^3 \to H^3$ with $G_0 = \mathrm{id}$. Put $T = G_{2\pi}$. It is a map over $X$, so it is one of the isometries over $X$, because two lifts of $q$ that agree at one point are equal. If $\gamma$ is an isometry over $X$, then $\gamma \circ G_t$ and
$G_t \circ \gamma$ lift the same map and agree at $t = 0$. So they are equal, and $T$ commutes with $\gamma$.

**Step 2: $T$ is not the identity, and $T^2$ has no fixed point.** In item 2 let $X$ be the complement and
$\Phi_t(z, w) = (e^{iat} z, e^{ibt} w)$. The function $u = f / \lvert f \rvert \colon X \to S^1$ satisfies $u \circ \Phi_t = e^{idt} u$. As $H^3$ is simply connected, $u \circ q = e^{i\theta}$ for a continuous $\theta \colon H^3 \to \mathbb{R}$. Then $\theta(G_t(y)) = \theta(y) + d\,t$, since both sides
have the same exponential and agree at $t = 0$. So $\theta(T y) = \theta(y) + 2\pi d \neq \theta(y)$, and $T \neq 1$. In item 3 the spaces $E$ and $H^3$ are simply connected coverings of $X$. Such a covering is unique: the map $E \to X$ lifts through $q$ to a homeomorphism $E \to H^3$ over $X$. So $G$ also acts on $H^3$, freely, with the fibres of $q$ as orbits. Let $T$ be the action of a central
element $c \neq 1$. It commutes with the deck group.

An isometry over $X$ with a fixed point is the identity. Suppose that $T^2$ has a fixed point. Then $T^2 = 1$, so $T$ exchanges $p$ and $T p$ for every $p$ and fixes the midpoint between them. Then $T = 1$, a contradiction.

**Step 3: normal form.** The square of an isometry of $H^3$ is a Möbius map of $SL_2(\mathbb{C})$. After a change of coordinates by a Möbius map, $K = T^2$ is $(z, t) \mapsto (m z + c, \lvert m \rvert\, t)$ with $m = 1$ or $c = 0$. If $\lvert m \rvert = 1$ and $c = 0$, then $K$ fixes $(0, 1)$, which is excluded. So
$K$ is a translation, $m = 1$ and $c \neq 0$, or a dilation, $c = 0$ and $\lvert m \rvert \neq 1$. Every $\gamma$ in the deck group $\Gamma$ commutes with $K$, so $d(\gamma y, K \gamma y) = d(y, K y)$. Distances are given by
$$
  \cosh d\bigl((z, t), (z', t')\bigr) = 1 + \frac{\lvert z - z' \rvert^2 + (t - t')^2}{2 t t'} .
$$

**Step 4: translations.** Here $\cosh d(y, K y) = 1 + \lvert c \rvert^2 / (2 t^2)$, so $\gamma$ keeps the height $t$. Two points with the same $z$ and the heights $s, t$ go to two points with the heights $s, t$ at the same distance, and by the formula these again have the same $z$. So $\gamma(z, t) = (\bar\gamma(z), t)$ with one map
$\bar\gamma$ for all heights. The covering is injective near $(0, 1)$. So there is a disc $B$ around $0$ such that $B \times \{1\}$ is disjoint from its images under all $\gamma \neq 1$, and then $B \times (0, \infty)$ is disjoint from its images too. Its volume is
$\operatorname{area}(B) \int_0^\infty t^{-3}\, dt = \infty$.

**Step 5: dilations.** Here $\cosh d(y, K y)$ is smallest exactly on the axis $z = 0$, so $\gamma$ maps the axis to itself. Let $\gamma(0, 1) = (0, a)$. Since $\gamma$ commutes with $K$, also $\gamma(0, \lvert m \rvert) = (0, a \lvert m \rvert)$. Comparing the distances of a point $(z, t)$ to $(0, 1)$ and to
$(0, \lvert m \rvert)$ before and after $\gamma$ shows that $\gamma$ multiplies the height of every point by $a$. The covering is injective near $(0, 1)$, so there is an $r > 0$ with $a \notin (e^{-r}, e^r)$ for all $\gamma \neq 1$. So the slab $1 \leq t < e^r$ is disjoint from its images. Its
volume is infinite, because the plane has infinite area.

**Step 6: volume.** The deck group is countable, because a fibre of $q$ is a discrete subset of $H^3$. A set that meets every orbit is at least as large as a set that is disjoint from its images. So a set of $H^3$ that covers $X$ has infinite volume. This proves items 2 and 3. Item 1 is item 2 for
$f = z^p - w^q$ with $a = q$, $b = p$ and $d = pq$. $\square$
