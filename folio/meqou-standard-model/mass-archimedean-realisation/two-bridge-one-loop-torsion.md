**The $1$-loop invariant of a $2$-bridge knot is the inverse adjoint torsion**

Let $D$ be the standard alternating diagram of a $2$-bridge knot, with crossings $0, 1, \ldots, n$ from top to bottom. Let $\ell_i \in \{0, 1\}$ say whether the crossing $i$ joins the two left or the two right columns of the three moving strands, and suppose that $\ell_1, \ldots, \ell_{n-1}$ are not all equal. Let $\mathcal{T}_D$ be the collapsed octahedral triangulation of $D$. Write $G, G', G''$ for the matrices of its gluing equations, with one edge equation replaced by the meridian equation, and put $\zeta = z^{-1}$, $\zeta' = (1-z)^{-1}$ and $\zeta'' = (z(z-1))^{-1}$ for the shape parameter $z$ of a tetrahedron. A *flattening* is a choice of integers $f_j, f_j', f_j''$ with sum $1$ on each tetrahedron $j$ and with sum $2$ around each edge.

*Let $R$ be a commutative ring, and let the shape parameters solve the gluing equations and the meridian equation of $\mathcal{T}_D$, with $z$ and $1 - z$ units of $R$ for every tetrahedron.*

1. *There are units $x_1, \ldots, x_{n-2}$ of $R$, one for each segment of $D$ between two consecutive inner crossings, such that every shape parameter is $x_i^{\pm 1}$ or $(x_i/x_{i-1})^{\pm 1}$. They define a representation $\rho$ of the knot group in $\mathrm{SL}_2(R)$ that sends the meridian to $\begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$.*
2. *Let $\tau$ be the torsion of the adjoint complex of $\rho$, with the bases given by the meridian and the boundary torus. For every flattening $f$,*
$$
  \det\bigl(G \operatorname{diag}\zeta + G' \operatorname{diag}\zeta' + G'' \operatorname{diag}\zeta''\bigr) \;=\; \pm\,\frac{2}{\tau}\,\prod_j \zeta_j^{f_j}\,\zeta_j'^{\,f_j'}\,\zeta_j''^{\,f_j''} .
$$

The value $2/\tau$ is defined without division, by a determinant identity that holds for all test data. Where $2$ is invertible, the statement says that the $1$-loop invariant of $\mathcal{T}_D$ is $\pm 1/\tau$.

Garoufalidis and Yoon prove this over the complex numbers \cite[Theorem 1.1]{garoufalidis-yoon-2024}, from a theorem of Ohtsuki and Takata \cite[Theorem 1.1]{ohtsuki-takata-2015}.
