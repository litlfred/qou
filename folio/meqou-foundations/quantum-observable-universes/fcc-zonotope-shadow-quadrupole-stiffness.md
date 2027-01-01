Let $\Lambda$ be the face-centred cubic lattice with its six nearest-neighbour unit-axis lines $d$ along $(1, \pm 1, 0)$, $(1, 0, \pm 1)$, and $(0, 1, \pm 1)$. For a bounded convex body $\Omega \subset \mathbb{R}^3$, let $P(\Omega, d)$ denote the planar area of the orthogonal projection of $\Omega$ onto $d^\perp$, and define the six-axis Cauchy--Matheron shadow sum
$$
  F(\Omega) \;:=\; \sum_{d} P(\Omega, d),
$$
which governs the leading broken-bond surface functional $h(\nu) = \sum_d |d \cdot \nu|$ \cite{mackenzie-moore-nicholas1962,matheron1975,schneider2014}. Using the Cauchy support-function shadow formula $\tfrac{1}{2}\oint (h^2 - h_\theta^2)\,d\theta$ with $h = R(1 + \varphi + \tfrac{1}{2}|\nabla\varphi|^2)$ to second order, the zonotope Wulff identity $W = \sum_d [-d, d]$ with planar shadow $\sum_{i < j} |\det(g_i, g_j, \hat{v})|$ \cite{schneider2014}, and one-sided absolute-value slopes at $\alpha = 0$, let $u = (u_x, u_y, u_z)$ be a unit axis and set $K_4(u) := u_x^4 + u_y^4 + u_z^4 - \tfrac{3}{5}$. Then:

1. *(Anisotropic stiffness about the ball.)* For the volume-preserving deformed body
   $$
     r(x) \;=\; R\Bigl(1 - \tfrac{1}{5}\alpha^2 + \alpha\,P_2(u \cdot x) + \alpha^2\bigl(e_2 P_2(u \cdot x) + e_4 P_4(u \cdot x)\bigr)\Bigr),
   $$
   $F(\Omega_\alpha)$ has zero linear term in $\alpha$ for every axis $u$, and
   $$
     F(\Omega_\alpha) \;=\; F(\Omega_0)\bigl(1 + \tfrac{1}{2}\kappa(u)\,\alpha^2 + O(\alpha^3)\bigr),
     \qquad
     \kappa(u) \;=\; \frac{4}{5} + \frac{39 - 35e_4}{64}\,K_4(u).
   $$
2. *(Principal-axis values and Lebedev-26 isotropic mean.)* At $e_2 = e_4 = 0$ \cite{bohr-wheeler1939}, $\kappa(u)$ takes values $\tfrac{167}{160}$, $\tfrac{473}{640}$, and $\tfrac{51}{80}$ along $\langle 100 \rangle$, $\langle 110 \rangle$, and $\langle 111 \rangle$ (making $\langle 111 \rangle$ the softest axis), while the $26$-point Lebedev average equals $\tfrac{4}{5}$ identically for every $e_4$. For the exact volume-preserving spheroid, $e_4 = \tfrac{27}{35}$ and $\kappa(u) = \tfrac{4}{5} + \tfrac{3}{16}K_4(u)$; $\kappa(u)$ is isotropic if and only if $e_4 = \tfrac{39}{35}$.
3. *(First-order cusp at the truncated-octahedron Wulff zonotope.)* Under the volume-preserving axial stretch $T_\alpha$ scaling by $e^\alpha$ along $u$ and $e^{-\alpha/2}$ orthogonal to $u$ on the Wulff zonotope $W = \sum_d [-d, d]$, the smooth linear variation vanishes and
   $$
     F(T_\alpha W) \;=\; F(W)\bigl(1 + s(u)\,|\alpha| + O(\alpha^2)\bigr),
     \qquad
     s(u) = \tfrac{3}{8},\; \tfrac{1}{4},\; \tfrac{1}{4} \text{ along } \langle 100 \rangle,\; \langle 110 \rangle,\; \langle 111 \rangle.
   $$

*Scope.* The statement rests on the cited convex-geometric premises (Matheron's covariogram identity, Cauchy's planar shadow formula and second-order support function, the zonotope Wulff shape and shadow formula, and the one-sided slopes of $|\cdot|$), and the isotropic average in Item 2 is specifically the $26$-point Lebedev quadrature rule.
