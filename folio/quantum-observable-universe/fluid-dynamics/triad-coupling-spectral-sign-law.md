*Let $K$, $q$, $\zeta$, $L$, $h$, $P_n$ and $\lambda_n$ be as in [the norm and recurrence result](#prop:little-q-legendre-norm-recurrence). For $a, b \in \mathcal{O}_q(\mathrm{SU}(2))$ put*
$$
  \Gamma(a,b) = X_-a \cdot X_+b + q^2\,X_+a \cdot X_-b .
$$

*(a) $L(ab) = (La)\,b + \Gamma(a,b) + a\,(Lb)$ for $a, b \in K[\zeta]$.*

*(b) $h\bigl(P_k\,\Gamma(P_m,P_n)\bigr) = (\lambda_k - \lambda_m - \lambda_n)\,h(P_kP_mP_n)$, and both sides are $0$ unless $|m-n| \le k \le m+n$.*

*(c) $h(X_+P_n \cdot X_-P_n) = -q^{-2}\lambda_n\,h(P_n^2)$, which is nonzero for $n \ge 1$.*

*Let $K$ moreover be ordered and $q > 0$. Then:*

*(d) $h(P_kP_mP_n) \ge 0$ for all $k, m, n$.*

*(e) $h(P_k\Gamma(P_m,P_n))$ is $\le 0$ if $\lambda_k \le \lambda_m + \lambda_n$ and $\ge 0$ if $\lambda_k \ge \lambda_m + \lambda_n$. If it is positive, then $m < k$ and $n < k$. For any $k, m, n$ the three numbers obtained by letting each mode of the triad play the role of $k$ add to $-(\lambda_k + \lambda_m + \lambda_n)\,h(P_kP_mP_n) \le 0$.*

*(f) Let $\Lambda \in K$ and $\lambda_k < \Lambda$. If $h(P_k\Gamma(P_m,P_n)) > 0$, then $\lambda_m + \lambda_n < \Lambda$.*

$\Gamma$ measures how far $L$ is from a derivation; at $q = 1$, where $L = -\Delta$ on the unit sphere, it becomes $-2\nabla a\cdot\nabla b$. Part (d) says that a product of two little $q$-Legendre polynomials expands in little $q$-Legendre polynomials with nonnegative coefficients. This is known from the Clebsch–Gordan decomposition, where the coefficients are squares \cite{koornwinder1990}; the proof below does not use that decomposition.

By (e) and (f) every positive entry of the coupling sits at the top of its triad, and across any eigenvalue cut a mode below the cut receives a positive entry only from pairs below it. The coupling is not one-way in the index $k$: for $m \ge n \ge 1$ and $k = m-n$ the product $P_kP_n$ is monic of degree $m$, so $h(P_kP_mP_n) = h(P_m^2) > 0$, and by (b) the entry is negative. This describes the coefficients. What they do to a flow depends also on the signs of the amplitudes. The last sentence of (e) shows that the three coefficients of a triad do not cancel unless $h(P_kP_mP_n) = 0$ or $k = m = n = 0$. So $\Gamma$ does not conserve energy triad by triad and is not an energy-conserving advection; whether a triad gains or loses energy depends on the sign of the product of its three amplitudes. Nothing here bounds the enstrophy in [Part A of the regularity-breakdown conjecture](#conj:regularity-breakdown).
