*Let $K$ be a commutative ring, $E$ a $K$-algebra with four elements $e_{ij}$ ($i, j \in \{0, 1\}$) satisfying $e_{ij}e_{kl} = \delta_{jk}e_{il}$, and $I = e_{00} + e_{11}$. Let $\ell, u, \beta, g_\ell, g_s \in K$ with $\beta^2 = (\ell - u)(\ell + u + 1)$, and put $2m = 2u + 1$. Writing $\sum_{ij} a_{ij}e_{ij}$ as the array $(a_{ij})$, set*

$$
  D = \begin{pmatrix} u & \beta \\ \beta & -(u+1) \end{pmatrix},
  \qquad
  M = \begin{pmatrix} 2g_\ell u + g_s & 0 \\ 0 & 2 g_\ell (u+1) - g_s \end{pmatrix},
  \qquad
  Q_+ = D + (\ell + 1)I, \quad Q_- = D - \ell I .
$$

*Then:*

1. ***Spin–orbit split.*** *$Q_+ Q_- = Q_- Q_+ = 0$, $Q_+ - Q_- = (2\ell+1)I$, $Q_+^2 = (2\ell+1) Q_+$, $Q_-^2 = -(2\ell+1) Q_-$, $DQ_+ = \ell\,Q_+$ and $DQ_- = -(\ell+1)\,Q_-$. So, when $2\ell + 1$ is a unit, $Q_+/(2\ell+1)$ and $-Q_-/(2\ell+1)$ are complementary orthogonal idempotents, on which $D$ acts as $\ell$ and as $-(\ell+1)$.*
2. ***Landé factors.*** *$Q_+ M Q_+ = 2m\,(2\ell g_\ell + g_s)\, Q_+$ and $Q_- M Q_- = -2m\,((2\ell+2) g_\ell - g_s)\, Q_-$. If $g_+ \in K$ satisfies $(2\ell+1) g_+ = 2\ell g_\ell + g_s$, then with $J = 2\ell + 1$*
$$
  2J(J+2)\, g_+ = g_\ell\,\bigl(J(J+2) + 4\ell(\ell+1) - 3\bigr) + g_s\,\bigl(J(J+2) - 4\ell(\ell+1) + 3\bigr),
$$
*and if $g_- \in K$ satisfies $(2\ell+1) g_- = (2\ell+2) g_\ell - g_s$, the same identity holds for $g_-$ with $J = 2\ell - 1$.*
3. ***Normal Zeeman effect.*** *If $g_s = g_\ell$ then $M = g_\ell\,(2m)\,I$.*

**Physical reading (not part of the statement).** Take $\ell \in \tfrac12\mathbb{N}$ and $-\ell \le u \le \ell - 1$. The weight block of $V_\ell \otimes V_{1/2}$ with magnetic number $m = u + \tfrac12$ is spanned by $|m_\ell = u, \uparrow\rangle$ and $|m_\ell = u+1, \downarrow\rangle$, and the $e_{ij}$ are its canonical transition units in $\operatorname{End}(V_\ell \otimes V_{1/2})$. On it $D = 2\,\mathbf{L}\cdot\mathbf{S}$, with $\beta$ the ladder element, and $M = 2\mu_z$ for $\mu_z = g_\ell L_z + g_s S_z$. The two idempotents of item 1 project onto the multiplets $j = \ell + \tfrac12$ and $j = \ell - \tfrac12$. Item 2 says that the projected (weak-field) moment on them is $g_\pm m$, and the displayed identity is Landé's formula $2j(j+1)g_J = g_\ell(j(j+1) + \ell(\ell+1) - s(s+1)) + g_s(j(j+1) - \ell(\ell+1) + s(s+1))$ at $s = \tfrac12$, multiplied by $4$ and written with $J = 2j$. Item 3 is the normal Zeeman effect \cite{zeeman1897}: the splitting does not depend on $j$. At $g_\ell = 1$, $g_s = 2$, item 2 gives $g_+ = (2\ell+2)/(2\ell+1)$ and $g_- = 2\ell/(2\ell+1)$, the anomalous Zeeman pattern of hydrogen's fine-structure doublets \cite{lande1921}.

**Proof.** By $e_{ij}e_{kl} = \delta_{jk}e_{il}$, the product of $\sum a_{ij}e_{ij}$ and $\sum b_{kl}e_{kl}$ is $\sum_{i,l}\bigl(\sum_j a_{ij}b_{jl}\bigr)e_{il}$: block operators multiply by the rule for $2 \times 2$ coefficient arrays, with $I$ as the identity, and no frame of the ambient space is used. Everything is then a computation with those arrays, in which $\beta$ appears only through $\beta^2$, which the hypothesis replaces by $(\ell - u)(\ell + u + 1)$.

*Split.* $D$ has trace $u - (u+1) = -1$ and second characteristic invariant $-u(u+1) - \beta^2 = -\ell(\ell+1)$, so by Cayley–Hamilton $D^2 + D - \ell(\ell+1) = 0$, which factors as $(D + (\ell + 1)I)(D - \ell I) = 0$. That is $Q_+Q_- = 0$. Writing $Q_+ = Q_- + (2\ell + 1)I$ gives $Q_+^2 = Q_+Q_- + (2\ell+1)Q_+ = (2\ell+1)Q_+$, and likewise $Q_-^2 = -(2\ell+1)Q_-$. The two factors are polynomials in $D$, so $Q_-Q_+ = Q_+Q_- = 0$, and $Q_+ - Q_- = (2\ell+1)I$ by definition. Finally $DQ_+ = (Q_- + \ell I)Q_+ = \ell Q_+$ and $DQ_- = (Q_+ - (\ell+1)I)Q_- = -(\ell+1)Q_-$. In the physical reading, $J^2 = L^2 + S^2 + 2\mathbf{L}\cdot\mathbf{S}$, so the two values of $D$ are $j(j+1) - \ell(\ell+1) - \tfrac34$ at $j = \ell + \tfrac12$ and at $j = \ell - \tfrac12$.

*Landé factors.* A rank-one idempotent $P$ among the block operators satisfies $PMP = \operatorname{tr}(PM)\,P$, so the moment on each multiplet is a multiple of the projector, and the multiple is the expectation of $M$. Expanding $Q_+ M Q_+$ entry by entry and replacing $\beta^2$ gives $(2u+1)(2\ell g_\ell + g_s)\,Q_+$; the same for $Q_-$ gives the second factor. In the displayed identity at $J = 2\ell + 1$, the difference of the two sides is $2(2\ell+3)$ times the relation $(2\ell+1)g_+ - (2\ell g_\ell + g_s)$, so it vanishes; at $J = 2\ell - 1$ it is $2(2\ell-1)$ times the relation for $g_-$.

*Normal effect.* With $g_s = g_\ell$ the two diagonal entries of $M$ are both $g_\ell(2u+1)$. $\square$
