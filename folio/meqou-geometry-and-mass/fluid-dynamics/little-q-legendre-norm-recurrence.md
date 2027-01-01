*Let $K$ be a commutative ring, $q \in K^\times$ a unit, $x = q^2$ and $[n]_y = 1 + y + \cdots + y^{n-1}$. Suppose that every $[n]_x$, $n \ge 1$, is a unit. In $\mathcal{O}_q(\mathrm{SU}(2))$ let $\zeta = \beta\gamma$, $L = X_+X_-$ and $h$ the Haar functional. For $n \ge 0$ let $P_n \in K[\zeta]$ be the monic polynomial of degree $n$ with $LP_n = \lambda_nP_n$, where $\lambda_n = [n]_{x^{-1}}[n+1]_{x}$. If every $q^n - 1$ is a unit too, it is the weight-zero eigenvector of [the eigenbasis](#prop:oq-su2-q-laplacian-eigenbasis). Put $H_n = h(P_n^2)$ and*
$$
  N_k = \frac{x^{2k+2}\,[k+1]_x^4}{[2k+1]_x\,[2k+2]_x^2\,[2k+3]_x} .
$$

*(a) $h(P_mP_n) = 0$ for $m \ne n$, and $H_n = N_0N_1\cdots N_{n-1}$. These are units. If $K$ is ordered and $q > 0$, every $H_n$ is positive.*

*(b) $\zeta P_n = P_{n+1} + b_nP_n + N_{n-1}P_{n-1}$ for $n \ge 1$ and $\zeta P_0 = P_1 + b_0P_0$, where $b_n = t_n - t_{n+1}$ with $t_n = \dfrac{q\,[n]_x}{x^n+1}$ for $n \geq 1$ and $t_0 = 0$. For $n \ge 1$, $b_n = \dfrac{-2q\,x^n}{(x^n+1)(x^{n+1}+1)}$, and this holds for $n = 0$ if $2$ is a unit in $K$.*

*(c) $h\bigl(P_n \cdot \beta\delta \cdot X_+P_r\bigr) = 0$ for $n \ge r + 2$, and for $s \ge 0$, with $\kappa_s = q^{-1}x^{-s}[s+1]_x$,*
$$
  h\bigl(P_{s+2}\cdot\beta\delta\cdot X_+P_{s+1}\bigr)^2 = q^{-2}\kappa_s^2\,N_{s+1}\,H_{s+2}\,H_{s+1} .
$$

The $P_n$ are the little $q$-Legendre polynomials, the zonal spherical functions of quantum $\mathrm{SU}(2)$ \cite{koornwinder1990}, \cite{gasper-rahman-2004}; the formulas here are for the Haar functional over a commutative ring. If $K$ is a field, the hypothesis holds when $x$ is not a root of unity. It also holds for $q = \pm 1$ in a ring that contains $\mathbb{Q}$. There $[n]_x = n$, and $P_n$ is, up to a sign, the monic shifted Legendre polynomial in $-q\zeta$. Part (c) is a triad: the velocity mode $\beta\delta$ has spin one and moves energy from the mode $P_r$ to $P_n$ along $X_+$. It raises the degree by at most one, and the size of the one raising coupling is given by the norms and the explicit factor $q^{-1}\kappa_s$. The weights satisfy the condition $a + m = 0$ of [the selection rule](#prop:triad-weight-selection-twisted-skew), so $h(P_n\,\beta\delta\cdot X_+P_r) = -h\bigl(P_r\cdot X_+(P_n\,\beta\delta)\bigr)$ with no power of $q$. This is not skewness between $P_n$ and $P_r$, because $X_+$ also acts on $\beta\delta$: for instance $h(P_1\,\beta\delta\cdot X_+P_0) = 0$ while $h(P_0\,\beta\delta\cdot X_+P_1) \ne 0$. How the coupling behaves as $q \to 1$ is [a separate result](#prop:raising-coupling-range-near-one).
