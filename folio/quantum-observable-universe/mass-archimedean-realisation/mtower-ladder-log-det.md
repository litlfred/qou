Let $J$ be the Jacobi matrix (ladder) of the measure $\sum_k (1-p)\,p^k\,\delta_{p^k}$, $p = q^{-2}$, the Jackson measure of the $SU_q(2)$ Haar state on $\zeta = \gamma^*\gamma$. Its recurrence coefficients are those of the little $q$-Jacobi polynomials with $a = b = 1$. The moment problem is determinate, so $J$ is multiplication by $\zeta$, with spectrum $\{p^k\}$. Hence

$$
  F(x) = h\,\ln\det\bigl(1 + xJ/q\bigr),
$$

with $F$ as in [the radial trace-log proposition](#prop:mtower-radial-trace-log). Truncations to $60$ rungs agree with $F$ to $10^{-5}$.

The $q$-difference step $F(qx) - F(x/q) = h\ln(1+x)$ is not a Kron (star–mesh) rung of this ladder. Eliminating the input node gives $1/Z(x)$, the inverse Stieltjes transform of the measure, not $1 + x$. A ladder whose input ratio is exactly $1 + x$ is disconnected at its input node. The step removes the top eigenvalue instead (a Christoffel step). Equivalently, it is the one-site shift of the half-line exclusion gas with site energies $q^{-(2y+1)}$:

$$
  \prod_{y=0}^{N}\bigl(1 + qx\,q^{-(2y+1)}\bigr) = (1 + x)\prod_{y=0}^{N-1}\bigl(1 + (x/q)\,q^{-(2y+1)}\bigr).
$$

In Kirchhoff form, the gauged ladder has negative shunts, so it is not a passive network.
