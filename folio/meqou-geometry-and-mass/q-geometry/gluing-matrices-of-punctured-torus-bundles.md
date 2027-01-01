*Let $a \ge 3$. Let $e_0, \dots, e_a$ be the standard basis of $\mathbb Z^{a+1}$, and let $A$ and $B$ be the matrices with the following rows, $0 \le k \le a$.*

| $k$ | row of $A$ | row of $B$ |
|---|---|---|
| $0$ | $-2e_0 + 2e_{a-1} - 2e_a$ | $2e_0 - 2e_{a-1} - 2e_a$ |
| $1$ | $-e_0 - e_{a-2}$ | $e_0 + e_{a-2} - 2e_{a-1} - 2e_a$ |
| $2$ | $-e_1 - e_a$ | $-2e_0 + e_1 + e_a$ |
| $3, \dots, a$ | $-e_{k-3} - e_{k-1}$ | $e_{k-3} - 2e_{k-2} + e_{k-1}$ |

*(a) $AB^{\mathsf T}$ is symmetric and $|\det B| = 2(a - 2)$. So every solution $z_0, \dots, z_a$ of the equations $\prod_jz_j^{A_{kj}}(1 - z_j)^{B_{kj}} = 1$ in units $z_j$, $1 - z_j$ of a nontrivial commutative ring $F$ satisfies*
$$
  2(a - 2)\,\sum_{j=0}^a\,[z_j] \in \mathcal B(F) .
$$

*(b) There is an integer matrix $N$ with $A + BN = 0$ if and only if $a = 3$ or $a = 4$.*

*(c) There are real numbers $\alpha_j, \beta_j > 0$ with $\alpha_j + \beta_j < \pi$ and $\sum_j(A_{kj}\alpha_j - B_{kj}\beta_j) = 0$ for all $k$.*

*(d) The factor $a - 2$ in (a) is not needed: $2\sum_{j=0}^a[z_j] \in \mathcal B(F)$ for every solution as in (a). This also holds for $a = 2$, with the rows $0, 1, 2$ of the table.*

The matrices come from the layered triangulation, by $a + 1$ tetrahedra, of the bundle over the circle whose fibre is a torus with one puncture and whose monodromy is $R^aL$, with $R = \begin{pmatrix}1&1\\0&1\end{pmatrix}$ and $L = \begin{pmatrix}1&0\\1&1\end{pmatrix}$ \cite{gueritaud2006}. A program compared the table with the gluing equations of this triangulation for $a \le 12$. For larger $a$ this was not checked, and it is not proved here. The statements are about the matrices in the table.

If $N$ exists and the units $z_j$ solve $1 - z_i = \prod_jz_j^{N_{ij}}$, they also solve the equations above. By (b) this simpler form, with integer exponents, these parameters and the row $0$ above, stops at $a = 4$. With another curve around the cusp in place of the row $0$ it also exists for [$a = 6$](#prop:shapes-of-two-punctured-torus-bundles). Parts (a) and (d) do not use it and have no upper limit on $a$.

The determinant enters in (a) because the equations are solved there for $1 - z_j$. The proof of (d) writes the squares $z_j^2$ in terms of the quotients $(1 - z_j)/z_j$ instead. The factor $2$ cannot be removed in general. For $a = 4$ and $F = \mathbb Q$ the numbers $\bigl(\tfrac12, 2, \tfrac12, 2, 2\bigr)$ solve the equations. Here $\delta[\tfrac12] = 0$ and $\delta[2] = 2\wedge(-1)$, so the sum of the classes goes to $3\,\bigl(2\wedge(-1)\bigr) = 2\wedge(-1)$. This is not zero: the sign and the power of two of a rational number, both modulo $2$, give an alternating form with the value $1$ on it. For [two families of solutions with $a = 4$ and $a = 6$](#prop:shapes-of-two-punctured-torus-bundles), which contain the shapes of the hyperbolic structures, the factor can be removed.

If all $z_j$ have a positive imaginary part, then $\alpha_j = \arg z_j$ and $\beta_j = -\arg(1 - z_j)$ are two angles of a Euclidean triangle, and the sum in (c) is the argument of the left side of the equation. So (c) says that the arguments of the equations, with the sum $0$, can be satisfied with positive angles. Such an angle structure is the starting point for finding the hyperbolic structure by maximising the volume, if the maximum is at positive angles \cite{futer-gueritaud-angled}. This last step is not done here.
