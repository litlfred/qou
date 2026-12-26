Write $\mathbf{e}(x) = \exp(2\pi i x)$. All functions below are complex functions of $(z, u, \tau) \in \mathbb{C}^3$; put $t = \mathbf{e}(z)$, $\lambda = \mathbf{e}(u)$, $r = \mathbf{e}(\tau/4)$ and $q = r^4 = \mathbf{e}(\tau)$. Let
$$
  \theta(x; p) = \sum_{k \in \mathbb{Z}} (-1)^k p^{k(k+1)/2} x^k, \qquad
  \theta'(x; p) = \sum_{k \in \mathbb{Z}} k\,(-1)^k p^{k(k+1)/2} x^k ,
$$
$(x; q)_k = \prod_{i<k} (1 - x q^i)$, $(q; q)_\infty = \prod_{i \ge 0} (1 - q^{i+1})$, $E_1(q) = 1 - 4 \sum_{j \ge 1} q^j/(1 - q^j)$, $c_k = \sum_{\ell=0}^{k} \bigl((q;q)_\ell (q;q)_{k-\ell}\bigr)^{-1}$ and $h_k = \sum_{j=1}^{k} (1 + q^j)/(1 - q^j)$. Divisions by $0$ give $0$, and the inverse of a singular matrix is $0$, as in the formal statement.

*The solutions.* Put $w_k = (-1)^k q^{k(k+1)/2} (q;q)_k^{-2}\, t^{-1-k}$ and
$$
\begin{aligned}
  f^{(-1)} &= \frac{(q;q)_\infty^2}{\theta(q^{-1}t; q)} \sum_{k \ge 0} (-1)^{k+1} q^{k(k+1)/2} c_k\, t^k, \qquad
  g^{(0,0)} = \sum_{k \ge 0} w_k, \\
  g^{(0,1)} &= \sum_{k \ge 0} \Bigl( \tfrac12 E_1(q) - \tfrac12 - \frac{\theta'(t^{-1}; q)}{\theta(t^{-1}; q)} + h_k \Bigr) w_k .
\end{aligned}
$$
For the Borel–Laplace solution, let $b_k = \sum_{\ell=0}^{k} (-1)^k r^{k(k+1) + 4\ell^2 - 4\ell k} \bigl((q;q)_\ell (q;q)_{k-\ell}\bigr)^{-1}$ and $B_0(\xi) = \sum_{k \ge 0} b_k \xi^k$; let $B_{n+1}(\xi) = B_0(\xi)$ if $|\xi| < 1$ and otherwise
$$
  B_{n+1}(\xi) = \frac{B_n(q\xi) - 2 r^2 \xi\, B_n(r^2 \xi)}{1 - r^2 \xi^2} ,
$$
and let $B(\xi) = \lim_{n} B_n(\xi)$ (the sequence $B_n(\xi)$ is eventually constant: each application of the functional equation multiplies the arguments by $q$ or $r^2$, so after finitely many steps every argument lies in the unit disc). Put $\ell_n = (-1)^n r^{n(n+1)} \lambda^n B(r^{2n} \lambda t)$ for $n \in \mathbb{Z}$ and
$$
  f^{(1)} = \frac{\theta(t; q)}{(q;q)_\infty^2\, \theta(\lambda; r^2)} \sum_{n \in \mathbb{Z}} \ell_n .
$$
Let $U$ and $V$ be the $2 \times 2$ matrices with first rows $\bigl(f^{(1)}, f^{(-1)}\bigr)$ and $\bigl(g^{(0,0)}, g^{(0,1)}\bigr)$ at $(z, u, \tau)$ and second rows the same functions at $(z + \tau, u, \tau)$.

*The connection matrix.* Let
$$
  M_{21} = \frac{\theta(qt)\,\theta(t\lambda)\,\theta(t\lambda r^{-2})\,\theta(t\lambda^2 r^{-2})}
  {\theta(t\lambda r)\,\theta(-t\lambda r)\,\theta(t\lambda r^{-1})\,\theta(-t\lambda r^{-1})\,\theta(q^{-1}\lambda)\,\theta(r^{-6}\lambda)}, \qquad
  M = \begin{pmatrix} -1 & 0 \\ M_{21} & 1 \end{pmatrix},
$$
where $\theta(\cdot)$ means $\theta(\cdot\,; q)$, and write $\mathrm{Den}(z, u, \tau)$ for the denominator of $M_{21}$.

*The action.* For $\gamma = \begin{pmatrix} a & b \\ c & d \end{pmatrix} \in \mathrm{SL}(2, \mathbb{Z})$ put $j = c\tau + d$, $\gamma(z, u, \tau) = (z/j, u/j, (a\tau + b)/j)$, weights $\kappa = (0, 1)$, $\Delta_\gamma = \mathrm{diag}(j^{\kappa_1}, j^{\kappa_2})$ and, for a matrix function $F$,
$$
  (F|\gamma)(z, u, \tau) = F(\gamma(z, u, \tau))\, \mathrm{diag}(j^{-\kappa_1}, j^{-\kappa_2}), \qquad
  \Omega_{F, \gamma} = (F|\gamma)\, F^{-1} .
$$
$M$ *satisfies the monodromy law at $\gamma$* at a point if $\Delta_\gamma\, (M|\gamma) = M$ there. A cocycle $\Omega$ is *modular* on a validity condition if for every $\gamma$ and $u$ there are a finite set $\Sigma \subset \mathbb{C}$ and a function $F(z, \tau)$ such that $F = \Omega_\gamma(z, u, \tau)$ at valid points with $z \notin \Sigma + \mathbb{Z} + \tau\mathbb{Z}$, $F$ is analytic in $(z, \tau)$ at every such $z$ with $\tau$ in the cut plane $C_\gamma$, and $F(\cdot, \tau)$ is meromorphic on $\mathbb{C}$ for $\tau \in C_\gamma$. Here $C_\gamma$ is $\mathbb{C} \setminus (-\infty, -d/c]$ if $c > 0$, $\mathbb{C} \setminus [-d/c, \infty)$ if $c < 0$, and $\mathbb{C} \setminus \mathbb{R}$ if $c = 0$.

*Validity.* $(z, u, \tau)$ is *valid* if $\operatorname{Im}\tau > 0$, $\mathrm{Den} \ne 0$ at $(z, u, \tau)$ and at $(z + \tau, u, \tau)$, $\theta(t^{-1}) \ne 0$, $\theta((qt)^{-1}) \ne 0$, $\theta(\lambda; r^2) \ne 0$, both Laplace series $\sum_n \ell_n$ (at $z$ and at $z + \tau$) are summable, and $\det V \ne 0$. $(z, \tau)$ is *$V$-valid* if $\operatorname{Im}\tau > 0$, $\theta(t^{-1}) \ne 0$, $\theta((qt)^{-1}) \ne 0$ and $\det V(z, \cdot, \tau) \ne 0$ ($V$ does not depend on $u$). With $T = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$, $S = \begin{pmatrix} 0 & -1 \\ 1 & 0 \end{pmatrix}$, put
$$
  \mathrm{Av}(M) = \tfrac13 \bigl( M + \Delta_T (M|T) + \Delta_S (M|S) \bigr), \qquad \mathrm{Av}(U) = V\, \mathrm{Av}(M) ,
$$
and call $(\gamma, z, u, \tau)$ *cocycle-valid* if $(z, \tau)$ and the $(z, \tau)$-part of $\gamma(z, u, \tau)$ are $V$-valid, $\det \mathrm{Av}(U) \ne 0$, and $\mathrm{Den} \ne 0$ at $\delta(z, u, \tau)$ and at $\delta(\gamma(z, u, \tau))$ for $\delta \in \{1, T, S\}$.

Then:

1. *(Theorem 1.7(a).)* At every valid point, $V^{-1} U = M$. For $\gamma \in \{T^2, STS, TST\}$ and every $(z, u, \tau)$ with $\operatorname{Im}\tau > 0$ and $\mathrm{Den} \ne 0$ at $(z, u, \tau)$ and at $\gamma(z, u, \tau)$, $M$ satisfies the monodromy law at $\gamma$.
2. *(Theorem 1.7(b).)* At every cocycle-valid $(\gamma, z, u, \tau)$, $\Omega_{\mathrm{Av}(U), \gamma} = \Omega_{V, \gamma}$. The cocycle $\Omega_{\mathrm{Av}(U)}$ is modular on cocycle-validity, and $\Omega_V$ is modular on the condition that $(z, \tau)$ and the $(z, \tau)$-part of $\gamma(z, u, \tau)$ are $V$-valid.

As an immediate consequence, $\Omega_{\mathrm{Av}(U), \gamma}$ does not depend on $\lambda$ where it is cocycle-valid, since $\Omega_V$ does not involve $u$.

This is Theorem 1.7 of Garoufalidis and Wheeler \cite{garoufalidis-wheeler-modular} for the $q$-difference equation $tq\, f(qt) + (1 - 2t)\, f(t) + tq^{-1} f(q^{-1}t) = 0$ of the figure-eight knot: $f^{(\pm 1)}$ are its solutions near $t = 0$, $g^{(0,0)}, g^{(0,1)}$ its solutions near $t = \infty$, and $M$ is the connection matrix. It is stated under three readings of the source that differ from the printed text and are unconfirmed until the source is checked: the middle coefficient of the functional equation of $B$ is $2r^2\xi$ (printed: $2\xi$), the sign in $f^{(-1)}$ is $(-1)^{k+1}$ (printed: $(-1)^k$), and the weights are $\kappa = (0, 1)$ (printed: $(1, 0)$). The source's further clause that the cocycle is given by elementary functions times state integrals is not stated here.
