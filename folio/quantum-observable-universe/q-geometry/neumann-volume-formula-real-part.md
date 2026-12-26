**The real part of Neumann's formula**

Neumann writes the volume and the Chern–Simons invariant of a hyperbolic Dehn surgery on an ideally triangulated manifold as one complex number, a sum of Rogers dilogarithms of the shape parameters plus a correction from a solution $c$ of Neumann's combinatorial equation $(\ast)$ below \cite[Theorem 1]{neumann-cspaper}. The proposition below is the real part of that formula, equation (3.6) of the source. The Chern–Simons part of Theorem 1 is not formalised here.

*Setting.* Let $G$ be a well-formed gluing of $n$ ideal tetrahedra (faces paired by an involution, gluing maps odd permutations, as in the first sentence of the setting of Proposition \ref{prop:futer-gueritaud-volume-maximization}); edges glued to themselves reversed are not excluded. For a shape parameter $z$ the *log-parameters* of its three edge pairs are
$$
  \operatorname{Log} z, \qquad -\operatorname{Log}(1 - z), \qquad \operatorname{Log}(1 - z) - \operatorname{Log} z + \pi i ,
$$
with $\operatorname{Log}$ the principal logarithm. Their sum is $\pi i$.

- *Cusp curves.* For each cusp $j$ of a finite index set, $l_j$ and $m_j$ are closed curves in the link of cusp $j$ that together form a symplectic basis of the homology with complex coefficients. That is, a closed cochain on the vertex links with zero periods on every $l_j$ and $m_j$ has zero periods on every closed curve; $l_j$ crosses $m_j$ once, from left to right (intersection number $+1$, so $\{l_j, m_j\}$ is an oriented basis; exchanging $l_j$ and $m_j$ changes the sign of $u_j \bar v_j - v_j \bar u_j$ in the proof); and all the other intersection numbers among the curves are $0$.
- *Hyperbolic Dehn surgery.* This is a countable subgroup $\Gamma \subset \mathrm{SL}_2(\mathbb{C})$ acting freely on $\mathbb{H}^3$, with $n$ ideal tetrahedra of shapes $z_1, \ldots, z_n$, all with $\operatorname{Im} z_\nu > 0$. The tetrahedra are pairwise almost disjoint, their union is a fundamental domain for $\Gamma$, and their faces are paired by elements of $\Gamma$ as $G$ prescribes. The log-parameters sum to $2\pi i$ round every edge. Write $u_j$ and $v_j$ for the signed sums (holonomies) of the log-parameters along $m_j$ and $l_j$, each corner counted $+$ or $-$ according to the side of the curve it lies on. At each cusp, either $u_j = v_j = \lambda_j = 0$ (the cusp is complete), or there are integers $p, q, r, s$ with $ps - qr = 1$, $p u_j + q v_j = 2\pi i$ and $\lambda_j = r u_j + s v_j$, with $\operatorname{Re} \lambda_j > 0$. In the second case $\lambda_j$ is, by definition, $r u_j + s v_j$; geometrically it is the complex length of the geodesic added at cusp $j$ \cite[§3]{neumann-cspaper}, which is not used here.
- *Neumann's equation $(\ast)$.* A pair $c = (c', c'') \in \mathbb{C}^n \times \mathbb{C}^n$ solves $(\ast)$ if the numbers $c'_\nu$, $-c''_\nu$, $c''_\nu - c'_\nu + 1$, placed on the three edge pairs of tetrahedron $\nu$, sum to $2$ round every edge and have signed sum $0$ along every $l_j$ and $m_j$, counted as for $u_j$ and $v_j$. This is the system $U c = d$ of the source \cite[Proposition 2.3]{neumann-cspaper}.

Let $R(z) = \tfrac12 \operatorname{Log} z \, \operatorname{Log}(1 - z) + \mathrm{Li}_2(z)$ be the Rogers dilogarithm, with the principal branch $\mathrm{Li}_2(z) = -\int_0^1 \operatorname{Log}(1 - z t)\,\frac{dt}{t}$. Let
$$
  \alpha_0(c) \;=\; \frac{\pi^2}{2} \sum_{\nu} \operatorname{Im}\bigl(\overline{c'_\nu}\, c''_\nu\bigr) .
$$

*Let $\Gamma$ be a hyperbolic Dehn surgery on $G$ with shapes $z_\nu$ and core lengths $\lambda_j$, and let $c = (c', c'')$ solve $(\ast)$. Then*
$$
  \operatorname{Vol}(\mathbb{H}^3/\Gamma) + \frac{\pi}{2} \sum_j \operatorname{Re} \lambda_j
  \;=\; \alpha_0(c) + \operatorname{Re}\Bigl(-i \sum_\nu \Bigl(R(z_\nu) - \frac{i\pi}{2}\bigl(c'_\nu \operatorname{Log}(1 - z_\nu) - c''_\nu \operatorname{Log} z_\nu\bigr)\Bigr)\Bigr),
$$
*where $\operatorname{Vol}(\mathbb{H}^3/\Gamma)$ is the hyperbolic volume of a fundamental domain.*

The constant $\alpha_0(c)$ depends on $c$ alone. If $c$ is real, then $\overline{c'_\nu} c''_\nu$ is real and $\alpha_0(c) = 0$; this follows at once from the formula for $\alpha_0$. For non-real $c$ the constant has the opposite sign to the one printed in the source. The two agree if the sum in equation (3.4) of the source is read with $\bar c$ in place of $c$. Theorem 1 uses only that the constant depends on $c$ alone and vanishes for real $c$.
