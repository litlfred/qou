> *General Volume 0 foundation:* The model-independent statement holds in general as [#meqou-foundations:prop:fcc-zonotope-shadow-quadrupole-stiffness](#meqou-foundations:prop:fcc-zonotope-shadow-quadrupole-stiffness); here we record its Standard Model nuclear-sector specialisation.

Let $\Lambda$ be the face-centred cubic lattice, with its twelve nearest-neighbour vectors $\pm e$ along the six axes $d$ (the unit vectors along $(1, \pm 1, 0)$, $(1, 0, \pm 1)$, $(0, 1, \pm 1)$). For a bounded body $\Omega$, let $\langle M\rangle(\Omega)$ be the number of missing bonds, that is, of pairs $(x, e)$ with $x \in \Omega \cap (\Lambda + t)$ and $x + e \notin \Omega$, averaged over the offset $t$ in a cell of $\Lambda$. Write $P(\Omega, d)$ for the area of the shadow of $\Omega$ on the plane $d^{\perp}$ and
$$
F(\Omega) = \sum_{d} P(\Omega, d).
$$
Assume the classical facts that (i) $\langle M\rangle(\Omega) = \rho \sum_{e} \operatorname{vol}\bigl(\Omega \setminus (\Omega - e)\bigr)$ with $\rho$ the site density, and (ii) for a convex body, $\operatorname{vol}(\Omega \setminus (\Omega - e)) = |e|\,P(\Omega, e/|e|) - \int_0^{|e|} S(t)\,dt$, where $S(t)$ is the area of the part of the shadow over which the chord of $\Omega$ along $e$ has length at most $t$ [@matheron1975]; for a smooth body of size $R$ the area $S(t)$ is $O(t^2)$ with a constant that does not depend on $R$ (for the ball $S(t) = \pi t^2/4$ and the integral is exactly $\pi|e|^3/12$), so that $\langle M\rangle$ is proportional to $F$ up to a relative error $O(R^{-2})$; and (iii) the shadow of a body with support function $h$ on a plane has area $\tfrac12\oint (h^2 - h_\theta^2)\,d\theta$, where a drop of radius $R(1 + \varphi)$ has $h = R(1 + \varphi + \tfrac12 |\nabla\varphi|^2)$ to second order [@schneider2014]. For item 3 assume also (iv) that the Wulff shape of the support function of a convex body is that body, so the Wulff shape of $\sum_d |d\cdot\nu|$ is the zonotope $\sum_d[-d, d]$, and that the shadow of a zonotope with generators $g_i$ on the plane $\hat v^{\perp}$ has area $\sum_{i<j}|\det(g_i, g_j, \hat v)|$ [@schneider2014]; and (v) that $|a + b\alpha + O(\alpha^2)|$ has one-sided slopes $\pm\operatorname{sign}(a)\,b$ at $\alpha = 0$ if $a \neq 0$ and $|b|$ on both sides if $a = 0$. The function $h(\nu) = \sum_d |d\cdot\nu|$ is the broken-bond surface energy of the lattice [@mackenzie-moore-nicholas1962]. Let $u$ be a unit axis and $K_4(u) = u_x^4 + u_y^4 + u_z^4 - \tfrac35$. Then:

1. (About the ball.) For the drop
$$
r(x) = R\Bigl(1 - \tfrac15\alpha^2 + \alpha P_2(u\cdot x) + \alpha^2\bigl(e_2 P_2(u\cdot x) + e_4 P_4(u\cdot x)\bigr)\Bigr),
$$
whose volume is that of the ball to second order, $F$ has no term linear in $\alpha$ for any axis $u$, and
$$
F(\Omega_\alpha) = F(\Omega_0)\bigl(1 + \tfrac12\kappa(u)\,\alpha^2 + O(\alpha^3)\bigr), \qquad \kappa(u) = \frac45 + \frac{39 - 35e_4}{64}\,K_4(u).
$$
2. (The two standard families.) For the Bohr--Wheeler drop ($e_2 = e_4 = 0$) [@bohr-wheeler1939], $\kappa = \tfrac{167}{160}$, $\tfrac{473}{640}$, $\tfrac{51}{80}$ along $\langle 100\rangle$, $\langle 110\rangle$, $\langle 111\rangle$, so a body diagonal is the softest axis; and the average over axes by the Lebedev rule with 26 points gives $\tfrac45$, the isotropic stiffness of Bohr and Wheeler, for every $e_4$. For the volume-preserving spheroid, $e_4 = \tfrac{27}{35}$ and $\kappa = \tfrac45 + \tfrac{3}{16}K_4(u)$. The stiffness is isotropic exactly when $e_4 = \tfrac{39}{35}$.
3. (About the Wulff shape.) By (iv) the Wulff shape of $h$ is the truncated octahedron $W = \sum_d [-d, d]$. Let $T_\alpha$ stretch by $e^{\alpha}$ along $u$ and by $e^{-\alpha/2}$ across it. The first variation of $F$ at $W$ has no smooth part, and
$$
F(T_\alpha W) = F(W)\bigl(1 + s(u)\,|\alpha| + O(\alpha^2)\bigr), \qquad s = \tfrac38,\ \tfrac14,\ \tfrac14 \text{ along } \langle 100\rangle,\ \langle 110\rangle,\ \langle 111\rangle .
$$
