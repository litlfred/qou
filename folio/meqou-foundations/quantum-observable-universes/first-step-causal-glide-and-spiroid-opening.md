*Over any [aether algebra](#def:aether-parameter) $R$ (with $q, q^{-1} \in R$ satisfying $q \cdot q^{-1} = 1$), let $s := \hbar_q = 1 - q^{-1}$ be the deformation coordinate given by the [quantum Planck constant](#def:quantum-planck-constant) of the [aether deformation parameter](#def:aether-parameter). On the two-dimensional $(2, 1)$ irreducible summand of the three-strand Hecke algebra (projecting out the one-dimensional $[3]$ and $[1^3]$ summands), let*

$$
  B_1(q) := \begin{pmatrix} -q & 1 \\ 0 & 1 \end{pmatrix}, \qquad
  B_2(q) := \begin{pmatrix} 1 & 0 \\ q & -q \end{pmatrix}, \qquad
  V(q, q^{-1}) := B_1(q)\,B_2(q)^{-1} = \begin{pmatrix} 1 - q & -q^{-1} \\ 1 & -q^{-1} \end{pmatrix}
$$

*denote the reduced Burau generators at quadratic skein parameter $q$ satisfying $(B_i(q) + q I_2)(B_i(q) - I_2) = 0$ (matching asymmetric Hecke $(T_i - q)(T_i + 1) = 0$, or $q = q_{1/2}^2$ under symmetric Hecke $(T_i - q_{1/2})(T_i + q_{1/2}^{-1}) = 0$) and the chiral transfer step of $\sigma_1 \sigma_2^{-1}$. Then:*

1. **Multiplicative formal-group glide.** *Under the [aether-parameter formal group law](#prop:aether-parameter-formal-group) $F(s, \varepsilon) := s + \varepsilon - s\varepsilon$, the multiplicative complement satisfies $1 - F(s, \varepsilon) = (1 - s)(1 - \varepsilon)$ and the step increment satisfies $F(s, \varepsilon) - s = \varepsilon(1 - s)$, with $F(0, 0) = 0$ and $F(0, \varepsilon) = \varepsilon$. At the first step $s_1 = F(0, \varepsilon) = \varepsilon$, any $q_1 \in R$ with $(1 - \varepsilon) q_1 = 1$ satisfies $q_1 - 1 = q_1 \varepsilon$ (so $q_1 \neq 1$ whenever $\varepsilon \neq 0$), and the $n$-step iterate $s_n$ starting from $s_0 = 0$ along increments $\varepsilon_0, \dots, \varepsilon_{n-1} \in R$ satisfies*
   $$
     1 - s_n \;=\; \prod_{k=0}^{n-1} (1 - \varepsilon_k).
   $$

2. **Chiral Burau period-$3$ unlocking.** *With $Q_{\mathrm{bulk}}(q, q^{-1}) := 2 - (q + q^{-1}) = -q(1 - q^{-1})^2$, the chiral transfer matrix $V(q, q^{-1}) \in \mathrm{SL}_2(R)$ satisfies the exact $2 \times 2$ matrix identity*
   $$
     V(q, q^{-1})^3 - I_2 \;=\; Q_{\mathrm{bulk}}(q, q^{-1})\Bigl(\bigl(Q_{\mathrm{bulk}}(q, q^{-1}) - 2\bigr)\,V(q, q^{-1}) - I_2\Bigr)
   $$
   *and lower-left entry identity $\bigl(V(q, q^{-1})^3 - I_2\bigr)_{1, 0} = (1 - q^{-1})^2(q^2 + 1)$. If $q^2 + 1$ is not a zero divisor in $R$, the period-$3$ cycle condition satisfies $V(q, q^{-1})^3 = I_2 \iff (1 - q^{-1})^2 = 0 \iff (q - 1)^2 = 0$. In a reduced ring, for example an integral domain, this says $q = 1$.*

3. **Division-free causal cone opening.** *The homogeneous quadratic causal cone form $\mathcal{C}_q(\omega, u) := \omega^2 - (q - 1)^2 u^2 \in R$ factors via the forward [$q$-step](#def:q-step) $q - 1 = q(1 - q^{-1})$ as*
   $$
     \mathcal{C}_q(\omega, u) \;=\; \bigl(\omega - (q - 1)u\bigr)\bigl(\omega + (q - 1)u\bigr) \;=\; \omega^2 - \bigl(q(1 - q^{-1})\bigr)^2 u^2.
   $$
   *At the classical origin $q = 1$, $\mathcal{C}_1(\omega, u) = \omega^2$ degenerates to a doubled line independent of $u$; at the first causal step $(1 - \varepsilon) q_1 = 1$, the two linear factors differ by $2 q_1 \varepsilon u$ and therefore split into distinct null branches whenever $2 q_1 \varepsilon u \neq 0$.*

4. **Ordered-cut irreversibility into the elliptic $q$-spiroid window.** *Over any strictly ordered commutative ring $L$, if $0 \le s < 1$ and $0 < \varepsilon < 1$, then $0 < F(s, \varepsilon)$ and $s < F(s, \varepsilon) < 1$: every sub-horizon causal step strictly increases $s$ toward the horizon $s = 1$ without reaching $1$. Whenever $2 < q + q^{-1} < 3$ (the open interval $1 < q < \varphi^2$ on an ordered cut with $q > 1$ and $\varphi^2 + \varphi^{-2} = 3$), the characteristic discriminant satisfies*
   $$
     \bigl(\operatorname{tr} V(q, q^{-1})\bigr)^2 - 4 \;=\; (q + q^{-1} + 1)(q + q^{-1} - 3) \;<\; 0
   $$
   *and $V(q, q^{-1})^3 \neq I_2$, placing $V(q, q^{-1})$ strictly inside the unlocked elliptic $q$-spiroid bounded-rotation regime.*

While clause (4) establishes algebraically that any sub-horizon step from $q = 1$ enters the open elliptic $q$-spiroid window $2 < q + q^{-1} < 3$, the specific numerical location $q_0$ inside $(1, \varphi^2)$ at the empirical comparison boundary is determined by the $\mathrm{Cal}_q$ calibration anchor rather than by the formal-group identity alone.
