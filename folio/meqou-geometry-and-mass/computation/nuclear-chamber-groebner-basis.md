Let $R$ be a linearly ordered additive commutative group, and consider the matrix

$$
  A_0 \;=\; \begin{pmatrix}
    1 & 0 & 1 & 1 & 2 & 2 \\
    0 & 1 & 1 & 2 & 1 & 2
  \end{pmatrix} \in \mathbb{Z}^{2 \times 6}
$$

with six commuting variables $(x_p, x_n, x_d, x_t, x_h, x_\alpha)$, one for each column. The subscripts are only labels of the columns; a monomial $x^u$ has degree $(Z, N) = A_0 u$. Let $I_{A_0} = \langle x^{g^+} - x^{g^-} : A_0 g = 0 \rangle$ denote the associated toric ideal \cite{conti-traverso1991,sturmfels-thomas1997}, and write $c = (0, 0, -B_d, -B_t, -B_h, -B_\alpha) \in R^6$ for a cost vector reduced modulo the row span of $A_0$; the four numbers $B$ are arbitrary.

1. **The chamber $\mathcal{C}_{\mathrm{phys}}$ and the eleven rules $\mathcal{G}_{\mathrm{phys}}$.** Let $\mathcal{C}_{\mathrm{phys}}$ be the set of $(B_d, B_t, B_h, B_\alpha) \in R^4$ that satisfy the five irredundant facet inequalities

$$
  0 < B_d, \qquad
  B_d < B_h, \qquad
  B_d < B_t, \qquad
  2 B_t < B_\alpha, \qquad
  2 B_h < B_\alpha.
$$

For every point of $\mathcal{C}_{\mathrm{phys}}$, each of the eleven binomials $\mathcal{G}_{\mathrm{phys}}$ below lies in the toric ideal ($A_0 g = 0$), and all eleven are simultaneously strictly cost-decreasing ($c \cdot g > 0$):

$$
  \begin{aligned}
    x_p x_n &\to x_d, &
    x_p x_d &\to x_h, &
    x_n x_d &\to x_t, &
    x_p x_t &\to x_\alpha, \\
    x_n x_h &\to x_\alpha, &
    x_d^2 &\to x_\alpha, &
    x_d x_t &\to x_n x_\alpha, &
    x_d x_h &\to x_p x_\alpha, \\
    x_t x_h &\to x_d x_\alpha, &
    x_t^2 &\to x_n^2 x_\alpha, &
    x_h^2 &\to x_p^2 x_\alpha . &
  \end{aligned}
$$

2. **Reduction of six-variable monomials.** Reduction modulo $\mathcal{G}_{\mathrm{phys}}$, firing at each step the first applicable rule in the order listed, gives

$$
  x_p^2 x_n^3 \mapsto x_\alpha x_n, \quad
  x_p^6 x_n^6 \mapsto x_\alpha^3, \quad
  x_p^7 x_n^7 \mapsto x_d x_\alpha^3, \quad
  x_p^4 x_n^5 \mapsto x_n x_\alpha^2, \quad
  x_p^5 x_n^4 \mapsto x_p x_\alpha^2 ,
$$

and each of these results is irreducible modulo $\mathcal{G}_{\mathrm{phys}}$.

3. **A degree-$3$ rule and capacitated shells.** For the one-row matrix $(4, 8, 12)$ with variables $y_1, y_2, y_3$ and costs $c_1, c_2, c_3$, the binomials $y_2 \to y_1^2$ and $y_1^3 \to y_3$ preserve the degree, and the inequalities $2 c_1 < c_2$ and $c_3 < 3 c_1$ make both strictly cost-decreasing. For seven shells with occupation and hole variables $u_s + w_s = C_s$ and capacities $C_s \in \{2, 6, 12, 8, 22, 32, 44\}$, the cumulative capacities are $(2, 8, 20, 28, 50, 82, 126)$, and $C_s \ge 1$ gives $u_s > 0$ or $w_s > 0$ in every shell, so the $S - 1$ adjacent single-shell promotions $u_{s+1} w_s \to u_s w_{s+1}$ are never blocked by a shell that is both empty and full.

4. **Reduced Gröbner basis.** For every cost $c$ with $(B_d, B_t, B_h, B_\alpha) \in \mathcal{C}_{\mathrm{phys}}$, $\mathcal{G}_{\mathrm{phys}}$ is the minimal reduced Gröbner basis of $I_{A_0}$ with respect to $c$: each fiber $\{u \in \mathbb{N}^6 : A_0 u = (Z, N)\}$ contains exactly one monomial divisible by no leading monomial of $\mathcal{G}_{\mathrm{phys}}$ (one of $x_\alpha^k x_p^a$, $x_\alpha^k x_n^a$, $x_\alpha^k x_d$, $x_\alpha^k x_t x_n^a$, $x_\alpha^k x_h x_p^a$), that monomial is the strict unique cost minimum of its fiber, and a monomial is divisible by a leading monomial of $\mathcal{G}_{\mathrm{phys}}$ exactly when its fiber contains a monomial of strictly smaller cost; no leading monomial divides another, and no trailing monomial is divisible by a leading monomial.

5. **Shell confluence.** On the capacitated shell fibers $u_s + w_s = C_s$ with every $C_s \ge 1$, the $S - 1$ adjacent single-shell promotions $u_{s+1} w_s \to u_s w_{s+1}$ are globally confluent: any two reducts of one occupation have a common reduct, and each total occupation has exactly one normal form, the bottom-up filling.

The Graver basis, circuits, universal Gröbner basis and Gröbner fan of $\ker_{\mathbb{Z}}(A_0)$ are enumerated in [the chamber enumeration proposition](#prop:nuclear-chamber-graver-enumeration).
