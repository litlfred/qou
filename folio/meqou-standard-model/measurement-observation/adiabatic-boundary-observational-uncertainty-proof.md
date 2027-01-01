The four parts follow in order, keeping every ring identity free of denominators so that the statements hold prior to passing to fraction fields.

**(1) Discrete Abel--Kato telescoping.** For $k = 0$, substituting $\lambda u_t = u_{t+1} - u_t$ into each summand gives the discrete product identity

$$
  V_t\,\lambda u_t \;=\; V_t(u_{t+1} - u_t) \;=\;
  \bigl(V_{t+1} u_{t+1} - V_t u_t\bigr) \;-\; (V_{t+1} - V_t) u_{t+1}.
$$

Summing over $0 \le t < N$ telescopes the first bracket to $V_N u_N - V_0 u_0$ and leaves $-\sum_{t=0}^{N-1} (\Delta V)_t u_{t+1}$, establishing the $k = 0$ formula (and yielding $c(u_N - u_0)$ when $V_t \equiv c$). Suppose the identity holds for $k = m$. Multiplying both sides by $\lambda$ promotes $\lambda^{m-r}$ to $\lambda^{m+1-r}$ in the boundary sum for $0 \le r \le m$, while on the bulk remainder the shifted sequence $\tilde{u}_t = u_{t+m+1}$ satisfies the same phase-step relation $\tilde{u}_{t+1} - \tilde{u}_t = \lambda \tilde{u}_t$. Applying the $k = 0$ identity to $W = \Delta^{m+1} V$ and $\tilde{u}$ extracts $(-1)^{m+1}(\Delta^{m+1} V_N\, u_{N+m+1} - \Delta^{m+1} V_0\, u_{m+1})$ as the $r = m + 1$ boundary term and leaves $(-1)^{m+2}\sum_{t=0}^{N-1} (\Delta^{m+2} V)_t u_{t+m+2}$. When $\Delta^r V_0 = \Delta^r V_N = 0$ for all $0 \le r \le k$, every summand in the boundary defect sum is zero.

**(2) Window saturation and the binomial envelope.** For any base index $a \in \mathbb{N}$, induction on $k$ shows that $\Delta^r V_a = 0$ for all $0 \le r \le k$ if and only if $V_{a+s} = 0$ for all $0 \le s \le k$: the base $k = 0$ is immediate, and for $k = m + 1$ the identity $\Delta^{r+1} V_a = \Delta^r V_{a+1} - \Delta^r V_a$ transfers vanishing from $a$ to $a + 1$. Setting $a = 0$ gives $(\forall r \le k,\; \Delta^r V_0 = 0) \iff (\forall t \le k,\; V_t = 0)$. Similarly, for $k \le N$, induction on $k$ proves $(\forall r \le k,\; \Delta^r V_{N-r} = 0) \iff (\forall s \le k,\; V_{N-s} = 0)$: once $V_{N-s} = 0$ holds for $0 \le s \le m$, all interior points of $\{N - m - 1, \dots, N\}$ except the left endpoint vanish, so $\Delta^{m+1} V_{N-m-1} = (-1)^{m+1} V_{N-m-1}$; multiplying by $(-1)^{m+1}$ forces $V_{N-m-1} = 0$.

Now suppose $2(k + 1) > N$ and both endpoint conditions hold. Take any $0 \le t \le N$. If $t \le k$, the initial condition gives $V_t = 0$. If $t \ge k + 1$, then $k < t \le N$ implies $k \le N$ and $s := N - t \le (2k + 1) - (k + 1) = k$, so $V_t = V_{N-s} = 0$ by the terminal condition. Conversely, when $2(k + 1) \le N$, the binomial pulse $V_{N,k}(t) = \binom{t}{k+1}\binom{N-t}{k+1}$ vanishes for $t \le k$ because $\binom{t}{k+1} = 0$, vanishes for $N - k \le t \le N$ because $\binom{N-t}{k+1} = 0$, and vanishes for $t > N$ by definition. At $t = k + 1 < 2(k + 1) \le N$, the factors satisfy $\binom{k+1}{k+1} = 1$ and $N - (k + 1) \ge k + 1$, so $\binom{N - k - 1}{k+1} \ge 1 > 0$, with equality at $N = 2(k + 1)$.

**(3) Optimal truncation.** For $k + 1 \le M$, writing $M - k = (M - k - 1) + 1$ factors consecutive terms as

$$
  T_{\Lambda,M}(k) \;=\; \bigl(k!\,\Lambda^{M-k-1}\bigr)\,\Lambda, \qquad
  T_{\Lambda,M}(k + 1) \;=\; \bigl(k!\,\Lambda^{M-k-1}\bigr)\,(k + 1).
$$

Since $k!\,\Lambda^{M-k-1} > 0$ for $\Lambda > 0$, comparing the right-hand factors $\Lambda$ and $k + 1$ yields $T_{\Lambda,M}(k + 1) < T_{\Lambda,M}(k)$ for $k + 1 < \Lambda$, $T_{\Lambda,M}(\Lambda) = T_{\Lambda,M}(\Lambda - 1)$ at $k = \Lambda - 1$, and $T_{\Lambda,M}(k) < T_{\Lambda,M}(k + 1)$ for $k + 1 > \Lambda$. Descending from $\Lambda - 1$ and ascending from $\Lambda$ establishes $0 < T_{\Lambda,M}(\Lambda - 1) \le T_{\Lambda,M}(k)$ for every $0 \le k \le M$.

**(4) Parallelogram holonomy and uncertainty decomposition.** In $A[\varepsilon]/(\varepsilon^3)$, expanding the product gives

$$
  E_+(X_1)E_+(X_2) \;=\; 4 + 4(X_1 + X_2)\varepsilon + \bigl(2X_1^2 + 4X_1 X_2 + 2X_2^2\bigr)\varepsilon^2,
$$

and $E_-(X_1)E_-(X_2)$ differs only by negating the coefficient of $\varepsilon$. Multiplying the two expressions cancels the linear term $16(X_1 + X_2) - 16(X_1 + X_2) = 0$ and leaves the quadratic coefficient

$$
  8\bigl(2X_1^2 + 4X_1 X_2 + 2X_2^2\bigr) \;-\; 16(X_1 + X_2)^2 \;=\; 16(X_1 X_2 - X_2 X_1).
$$

Setting $X_2 = 0$ (or multiplying $E_+(X)E_-(X)$ directly) gives $E_+(X)E_-(X) = 4$. On $2 \times 2$ matrices, bilinearity gives $[hM_1, hM_2] = h^2[M_1, M_2]$, and $[E_{00}, E_{01}] = E_{01}$, so $[hE_{00}, hE_{01}] = h^2 E_{01}$, which vanishes if and only if $h^2 = 0$.

For the two-dimensional standard representation of $H_3(q)$ ([observation](#meqou-foundations:def:observation)),

$$
  \rho(\sigma_0) \;=\;
  \begin{pmatrix} q & 0 \\ 0 & -q^{-1} \end{pmatrix}, \qquad
  \rho(\sigma_1) \;=\; \frac{1}{q + q^{-1}}
  \begin{pmatrix} -q^{-2} & \beta \\ \beta & q^2 \end{pmatrix}, \qquad
  \beta^2 \;=\; q^2 + 1 + q^{-2},
$$

computing the commutator cancels the denominator $q + q^{-1}$ identically:

$$
  [\rho(\sigma_0), \rho(\sigma_1)] \;=\;
  \begin{pmatrix} 0 & \beta \\ -\beta & 0 \end{pmatrix}, \qquad
  \bigl\|[h\rho(\sigma_0),\, h\rho(\sigma_1)]\bigr\|_F^2 \;=\;
  2(q - q^{-1})^4\bigl(q^2 + 1 + q^{-2}\bigr).
$$

When $1 < q$, the inverse satisfies $q^{-1} < 1 < q$, so $q - q^{-1} > 0$ and $q^2 + 1 + q^{-2} > 0$, making the Berry curvature floor strictly positive. Finally, adding the constant $\mathcal{B}(q) \ge 0$ to $\mathcal{E}_{\mathrm{dyn}}(N) \ge 0$ preserves monotonicity in $N$, enforces $\mathcal{U}(N) \ge \mathcal{B}(q)$, and gives equality if and only if $\mathcal{E}_{\mathrm{dyn}}(N) = 0$. $\square$
