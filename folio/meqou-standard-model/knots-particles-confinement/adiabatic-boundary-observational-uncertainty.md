An [observation](#meqou-foundations:def:observation) executed over a finite window of $N$ discrete steps turns the probe coupling on at $t = 0$ and off at $t = N$. Two distinct sources of observational error govern this interaction: a *dynamical switching residual* produced by abrupt endpoint derivatives of the temporal envelope, and a *geometric holonomy floor* produced by the non-commutativity of independent probe directions in the [two-observer parallelogram](#meqou-foundations:rem:two-observer-parallelogram). Smoothing the switching boundaries suppresses the dynamical leakage up to a sharp finite-tick saturation horizon, while leaving the geometric curvature floor untouched.

Recall from the [sorting colour energy](#meqou-foundations:prop:sorting-color-energy) that an R-matrix crossing separates the symmetric and antisymmetric channels by the eigenvalue gap $q + q^{-1}$. For a constant rectangular envelope $V_t \equiv c$ acting across $0 \le t < N$ against a phase-evolving eigenmode $u_{t+1} - u_t = \lambda u_t$, telescoping the finite sum immediately isolates the abrupt endpoint jump $\lambda \sum_{t=0}^{N-1} c\,u_t = c(u_N - u_0)$. Iterating discrete summation by parts generalises this boundary mechanism to arbitrary order over any commutative ring.

*Let $R$ be a commutative ring, write $(\Delta V)_t = V_{t+1} - V_t$ and $\Delta^r V$ for the iterated forward difference of an envelope $V \colon \mathbb{N} \to R$, and let $u \colon \mathbb{N} \to R$ satisfy $u_{t+1} - u_t = \lambda u_t$ for all $t \in \mathbb{N}$ with gap scalar $\lambda \in R$. Then for every integer $k \ge 0$ and step budget $N \ge 1$:*

1. **(Discrete Abel--Kato telescoping and boundary cancellation.)** *The $(k+1)$-fold gap-weighted transition sum satisfies the exact identity*

   $$
     \lambda^{k+1} \sum_{t=0}^{N-1} V_t u_t \;=\;
     \sum_{r=0}^{k} (-1)^r \lambda^{k-r}
       \bigl(\Delta^r V_N\, u_{N+r} - \Delta^r V_0\, u_r\bigr) \;+\;
     (-1)^{k+1} \sum_{t=0}^{N-1} (\Delta^{k+1} V)_t\, u_{t+k+1}.
   $$

   *In particular, whenever $\Delta^r V_0 = 0$ and $\Delta^r V_N = 0$ for all $0 \le r \le k$, the boundary defect sum vanishes identically.*

2. **(Finite-tick super-adiabatic window saturation and optimal binomial pulse.)** *On the $N$-step interval $\{0, 1, \dots, N\}$, requiring $\Delta^r V_0 = 0$ and $\Delta^r V_{N-r} = 0$ for all $0 \le r \le k$ when $2(k + 1) > N$ forces $V_t = 0$ for every $0 \le t \le N$. Conversely, whenever $2(k + 1) \le N$, the discrete binomial envelope*

   $$
     V_{N,k}(t) \;=\; \binom{t}{k+1}\binom{N - t}{k+1} \qquad (0 \le t \le N)
   $$

   *(extended by $0$ for $t > N$) satisfies $\Delta^r V_{N,k}(0) = \Delta^r V_{N,k}(N - r) = \Delta^r V_{N,k}(N) = 0$ for all $0 \le r \le k$ while taking a strictly positive interior value at $t = k + 1 < N$, with $V_{2(k+1),\,k}(k + 1) = 1$.*

3. **(Factorial optimal truncation.)** *For any integer action budget $0 < \Lambda \le M$ over a strict ordered commutative ring $R$, the cleared super-adiabatic remainder sequence $T_{\Lambda,M}(k) = k!\,\Lambda^{M-k}$ ($0 \le k \le M$) decreases strictly for $k + 1 < \Lambda$, attains a strictly positive global minimum across $0 \le k \le M$ at $k_* = \Lambda - 1$ (with $T_{\Lambda,M}(\Lambda) = T_{\Lambda,M}(\Lambda - 1)$), and increases strictly for $k + 1 > \Lambda$.*

4. **(Non-abelian parallelogram holonomy and dynamical--Berry uncertainty split.)** *Over any associative ring $A$, in the second-order jet ring $A[\varepsilon]/(\varepsilon^3)$, the doubled truncated exponentials $E_+(X) = 2 + 2X\varepsilon + X^2\varepsilon^2$ and $E_-(X) = 2 - 2X\varepsilon + X^2\varepsilon^2$ satisfy $E_+(X)E_-(X) = 4$ and*

   $$
     E_+(X_1)\,E_+(X_2)\,E_-(X_1)\,E_-(X_2) \;=\;
     16 \;+\; 16\,(X_1 X_2 - X_2 X_1)\,\varepsilon^2.
   $$

   *For probe directions $w_i = h M_i$ ($h = q - q^{-1}$) on $2 \times 2$ matrices over a commutative ring, $[w_1, w_2] = h^2 [M_1, M_2]$ vanishes on the elementary pair $(E_{00}, E_{01})$ if and only if $h^2 = 0$, which in a reduced ring says $h = 0$. In the two-dimensional irreducible representation of $H_3(q)$ over a strict ordered commutative ring with $1 < q$, written in its orthogonal seminormal form ($\rho(\sigma_0) = \mathrm{diag}(q, -q^{-1})$ and $\rho(\sigma_1) = [2]_q^{-1}\begin{pmatrix} -q^{-2} & \beta \\ \beta & q^{2} \end{pmatrix}$ with $\beta^2 = [3]_q$; the Frobenius norm is not invariant under change of basis), the squared Frobenius norm of $[h\rho(\sigma_0), h\rho(\sigma_1)]$ equals $2(q - q^{-1})^4(q^2 + 1 + q^{-2}) > 0$. Consequently, for any non-negative dynamical boundary error $\mathcal{E}_{\mathrm{dyn}}(N)$ non-increasing in $N$ and any non-negative Berry curvature floor $\mathcal{B}(q) \ge 0$, the total squared uncertainty $\mathcal{U}(N) = \mathcal{E}_{\mathrm{dyn}}(N) + \mathcal{B}(q)$ satisfies $\mathcal{U}(M) \le \mathcal{U}(N)$ for $N \le M$, $\mathcal{U}(N) \ge \mathcal{B}(q)$ for all $N$, and $\mathcal{U}(N) = \mathcal{B}(q)$ if and only if $\mathcal{E}_{\mathrm{dyn}}(N) = 0$.*
