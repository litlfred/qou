The proof separates algebra from combinatorics. The algebra is three identities for the two entries of $\bar D$ in one row, which fix every block of $\bar D^{*}\bar D$ up to a signed incidence count. The combinatorics is that the count for a vertex and a face vanishes, because the rotation $\sigma$ permutes the darts at each vertex.

*Three identities per edge.* Using $\alpha_e^{*}\alpha_e = 1$, $\iota^{*}\iota = 1$, $s_e^{*} = s_e$, $s_e'^{*} = s'_e$ and commutativity,
$$
  u(e)^{*}u(e) = s_e \alpha_e^{*}\alpha_e s_e = s_e^2, \qquad
  t(e)^{*}t(e) = s'_e \alpha_e^{*}\iota^{*}\iota\,\alpha_e s'_e = s_e'^2, \qquad
  u(e)^{*}t(e) = s_e \alpha_e^{*}\iota\,\alpha_e s'_e = \iota\, s_e s'_e = \iota .
$$
Also $s_e^2 s_e'^2 = (s_e s'_e)^2 = 1$, so the two conductances are mutually inverse. Kenyon's entries \cite{kenyon2002} $\alpha\sqrt{\tan\theta}$ and $i\alpha/\sqrt{\tan\theta}$ are the case $s = \sqrt{\tan\theta}$, $\iota = i$; only these three identities are used below.

*The vertex block.* The signs $\varepsilon_v(e)$ are integers, so they are fixed by the involution, and
$$
  \bar D^{*}\bar D(v, v') = \sum_e \varepsilon_v(e)\varepsilon_{v'}(e)\, u(e)^{*}u(e) = \sum_e s_e^2\, \varepsilon_v(e)\, \varepsilon_{v'}(e) .
$$
This incidence product is the Laplacian. For an edge that is not a loop, $\varepsilon_v(e)\varepsilon_{v'}(e)$ is $1$ when $v = v'$ is an endpoint, $-1$ when $\{v, v'\}$ are its two ends, and $0$ otherwise. For a loop, $\varepsilon_v(e) = 1 - 1 = 0$ at its vertex, so loops contribute nothing, as in the definition of $\Delta_G$. Summing over $e$ gives $\Delta^{s^2}_G(v, v')$.

*The face block.* The same computation with $t$ in place of $u$ and $\varepsilon_f$ in place of $\varepsilon_v$ gives $\sum_e s_e'^2\, \varepsilon_f(e)\varepsilon_{f'}(e)$. Since $\varepsilon_f(e)$ is exactly the vertex incidence of $f$ in the dual graph (an edge of $G^{*}$ runs from the left face to the right face), this is $\Delta^{s'^2}_{G^{*}}(f, f')$.

*The vertex–face block is $\iota$ times a corner count.* By the third identity,
$$
  \bar D^{*}\bar D(v, f) = \sum_e \varepsilon_v(e)\varepsilon_f(e)\, u(e)^{*}t(e) = \iota \sum_e \varepsilon_v(e)\, \varepsilon_f(e) .
$$
So it vanishes as soon as the integer $N(v, f) = \sum_e \varepsilon_v(e)\varepsilon_f(e)$ is $0$; call this *corner balance*. It is a genuine condition: a single edge from vertex $0$ to vertex $1$, with face $0$ on its left and face $1$ on its right, has $N(0, 0) = 1$. The face–vertex block is the involution of the vertex–face block, $\bar D^{*}\bar D(f, v) = \bigl(\bar D^{*}\bar D(v, f)\bigr)^{*}$, so it vanishes too.

*Every rotation system is corner balanced.* Fix $v$ and $f$. Each edge has two darts, and the contribution of $e$ to $N(v, f)$ splits as $g(e, +) + g(e, -)$, where
$$
  g(x) = [\mathrm{vert}(x) = v] \cdot \bigl([\mathrm{lf}(x) = f] - [\mathrm{lf}(\bar x) = f]\bigr) ;
$$
one checks this by cases from the definitions of tail, head, left and right face. So $N(v, f) = \sum_x g(x)$ over all darts. By the two axioms, $[\mathrm{vert}(x) = v]\,[\mathrm{lf}(\bar x) = f] = [\mathrm{vert}(\sigma x) = v]\,[\mathrm{lf}(\sigma x) = f]$. Hence
$$
  N(v, f) = \sum_x [\mathrm{vert}(x) = v]\,[\mathrm{lf}(x) = f] - \sum_x [\mathrm{vert}(\sigma x) = v]\,[\mathrm{lf}(\sigma x) = f] = 0 ,
$$
because $\sigma$ is a permutation of the darts and the second sum is the first one reindexed. Geometrically: around a vertex, each corner $(v, f)$ is entered by one dart with $f$ on its left and left by the next dart with $f$ on its right, and the two contributions cancel. Nothing here uses planarity, simple edges or the genus of the surface.

Combining corner balance with the three blocks gives the statement. In the example, corner balance of the triangular torus is checked directly: around each corner the twelve signed incidence terms cancel in pairs as formal symbols, before any coincidence of positions is used, which is why every $n \ge 1$ works.
