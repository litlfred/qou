*Let $K$ be a commutative ring in which $2$ is a unit and $\ell, u, \beta, g_\ell, g_s \in K$ with $\beta^2 = (\ell - u)(\ell + u + 1)$. On the weight block of $V_\ell \otimes V_{1/2}$ with magnetic number $m = u + \tfrac12$, for $-\ell \le u \le \ell - 1$, spanned by $|m_\ell = u, \uparrow\rangle$ and $|m_\ell = u+1, \downarrow\rangle$, twice the spin–orbit operator and twice the magnetic moment $\mu_z = g_\ell L_z + g_s S_z$ are, written in the four matrix units $e_{ij}$ of the block ($e_{ij}e_{kl} = \delta_{jk}e_{il}$, in any $K$-algebra),*

$$
  D = 2\,\mathbf{L}\cdot\mathbf{S} = \begin{pmatrix} u & \beta \\ \beta & -(u+1) \end{pmatrix},
  \qquad
  M = 2\mu_z = \begin{pmatrix} 2g_\ell u + g_s & 0 \\ 0 & 2 g_\ell (u+1) - g_s \end{pmatrix}.
$$

*Put $Q_+ = D + (\ell + 1)I$ and $Q_- = D - \ell I$, with $I = e_{00} + e_{11}$. Then:*

1. ***Spin–orbit split.*** *$Q_+ Q_- = 0$, $Q_+^2 = (2\ell+1) Q_+$ and $Q_-^2 = -(2\ell+1) Q_-$. So $2\mathbf{L}\cdot\mathbf{S}$ takes the values $\ell$ and $-(\ell+1)$, the two multiplets $j = \ell \pm \tfrac12$, and when $2\ell + 1$ is a unit, $Q_+/(2\ell+1)$ and $-Q_-/(2\ell+1)$ are their projectors.*
2. ***Landé factors.*** *$Q_+ M Q_+ = 2m\,(2\ell g_\ell + g_s)\, Q_+$ and $Q_- M Q_- = -2m\,((2\ell+2) g_\ell - g_s)\, Q_-$. So, when $2\ell + 1$ is a unit, the projected (weak-field) moment on $j = \ell + \tfrac12$ is $g_+ m$ with $(2\ell+1) g_+ = 2\ell g_\ell + g_s$, and on $j = \ell - \tfrac12$ it is $g_- m$ with $(2\ell+1) g_- = (2\ell+2) g_\ell - g_s$. Both satisfy Landé's formula at $s = \tfrac12$, written with $J = 2j$ and cleared of denominators: $2J(J+2)\, g_J = g_\ell\,(J(J+2) + 4\ell(\ell+1) - 3) + g_s\,(J(J+2) - 4\ell(\ell+1) + 3)$.*
3. ***Normal Zeeman effect.*** *If $g_s = g_\ell$ then $M = g_\ell\,(2m)\,I$ on the whole block, whatever $j$.*

*At $g_\ell = 1$, $g_s = 2$ the factors are $g_+ = (2\ell+2)/(2\ell+1)$ and $g_- = 2\ell/(2\ell+1)$, the anomalous Zeeman pattern of hydrogen's fine-structure doublets.*

**Proof.** By $e_{ij}e_{kl} = \delta_{jk}e_{il}$, the product of $\sum a_{ij}e_{ij}$ and $\sum b_{kl}e_{kl}$ is $\sum_{i,l}\bigl(\sum_j a_{ij}b_{jl}\bigr)e_{il}$: block operators multiply by the rule for $2 \times 2$ coefficient arrays, with $I$ as the identity, and no basis of the ambient space is used. Everything is then a computation with those arrays, in which $\beta$ appears only through $\beta^2$, which the hypothesis replaces by $(\ell - u)(\ell + u + 1)$.

*Split.* $D$ has trace $u - (u+1) = -1$ and determinant $-u(u+1) - \beta^2 = -\ell(\ell+1)$, so by Cayley–Hamilton $D^2 + D - \ell(\ell+1) = 0$, which factors as $(D + (\ell + 1)I)(D - \ell I) = 0$. That is $Q_+Q_- = 0$. Writing $Q_+ = Q_- + (2\ell + 1)I$ gives $Q_+^2 = Q_+Q_- + (2\ell+1)Q_+ = (2\ell+1)Q_+$, and likewise $Q_-^2 = -(2\ell+1)Q_-$. Since $J^2 = L^2 + S^2 + 2\mathbf{L}\cdot\mathbf{S}$, the two values of $D$ are the two values of $j(j+1)$.

*Landé factors.* A rank-one idempotent $P$ among the block operators satisfies $PMP = \operatorname{tr}(PM)\,P$, so the moment on each multiplet is a multiple of the projector, and the multiple is the expectation of $M$. Expanding $Q_+ M Q_+$ entry by entry and replacing $\beta^2$ gives $(2u+1)(2\ell g_\ell + g_s)\,Q_+$; the same for $Q_-$ gives the second factor. With $2m = 2u + 1$ these are the stated moments. In Landé's cleared formula at $J = 2\ell + 1$, the difference of the two sides is $2(2\ell+3)$ times the relation $(2\ell+1)g_+ = 2\ell g_\ell + g_s$, so it vanishes; at $J = 2\ell - 1$ it is $2(2\ell-1)$ times the relation for $g_-$.

*Normal effect.* With $g_s = g_\ell$ the two diagonal entries of $M$ are both $g_\ell(2u+1)$. $\square$
