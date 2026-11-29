**Part 1 (Amplitudes and antisymmetry defect).** Evaluating the [Toffoli transfer matrix](#prop:toffoli-transfer-matrix) formulas at $z = q^3/(q^2+1)$ gives $P_{7,7}(q) = q^3(q^4+1)/(q^2+1)^2$ and $P_{6,6}(q) = (q^4+1)(q^4+q^2+2)/(4q(q^2+1)^2)$. Every term in both numerators and denominators is strictly positive for $q > 0$, so neither diagonal amplitude has a positive root. For the off-diagonal channels,

$$
  P_{7,6}(q) = -\frac{(q-1)(q+1)(q^6+q^4+2q^2+1)}{2q(q^2+1)^2},
  \qquad
  P_{6,7}(q) = \frac{(q-1)(q+1)(2q^6+q^4+q^2+1)}{2q(q^2+1)^2}.
$$

Since $q^6+q^4+2q^2+1 \geq 1$, $2q^6+q^4+q^2+1 \geq 1$, and $q+1 > 1$ on $(0,\infty)$, both off-diagonal amplitudes vanish on $(0,\infty)$ if and only if $q = 1$, with $P_{7,6}(q) < 0 < P_{6,7}(q)$ for $q > 1$ and $P_{7,6}(q) > 0 > P_{6,7}(q)$ for $0 < q < 1$. Adding the two fractions yields $P_{6,7}(q) + P_{7,6}(q) = q(q-1)^2(q+1)^2/(2(q^2+1))$, which vanishes on $(0,\infty)$ only at $q = 1$.

**Part 2 (Operator threshold).** Combining the sign and zero analyses of Part 1 shows that $q = 1$ is the unique positive root among all four amplitudes, where $P_{7,7}(1) = 1/2$ and $P_{7,6}(1) = P_{6,7}(1) = 0$.

**Part 3 (Radical-quotient spectrum).** At $z = q^3/(q^2+1)$, the vector $v_{\mathrm{rad}}(q) = (1, -q^{-1}, -q^{-1}, q^{-2}, q^{-2}, -q^{-3})$ satisfies $G(q)\,v_{\mathrm{rad}}(q) = 0$ identically, reflecting the vanishing three-row Ocneanu weight $y_{(1^3)} = 0$ at $N = 2$. Factoring the characteristic polynomial of $G(q)$ gives eigenvalues $0$, $-(q^4+q^2+1)/(q^2+1)^2$ (multiplicity $1$, equal to $-0.75270211$ at $q_0$), $+(q^4+q^2+1)/(q^2+1)^2$ (multiplicity $3$), and $(q^8+q^6+2q^4+q^2+1)/(q^2+1)$ (multiplicity $1$, equal to $+4.23033923$ at $q_0$). On the five-dimensional quotient $H_3(q)/\ker G(q)$, taking the ratio $\lambda_{\max}/\min_{\lambda \neq 0}|\lambda|$ yields $\kappa_{\mathrm{quot}}(G(q)) = (q^2+1)(q^8+q^6+2q^4+q^2+1)/(q^4+q^2+1)$ (whereas on the Hecke $*$-pairing $S_{ij} = \mathrm{tr}_M(b_i b_j^*)$ with $T_w^* = T_{w^{-1}}$ the five nonzero eigenvalues are strictly positive with signature $(5,0,1)$; see also [confinement reading](#rem:lp-dual-stability-confinement-reading)). Translation invariance $G(\vec{t} + c\,v_{\mathrm{rad}}) = G\vec{t}$ follows from [LP-dual stability](#prop:lp-dual-stability).

**Part 4 (Cone constraint, threshold separation, and polynomial subrings).** Reducing $(a_0\sigma_0 + b_0)(a_1\sigma_1 + b_1)$ by $\sigma_i^2 = \hbar_\times\sigma_i + 1$ for $(c,d) = (1,0)$ on the all-proton ordering $(1,1,1)$ gives $T_q = (\hbar_\times\sigma_0 + 1)\sigma_1 = \sigma_1 + \hbar_\times\sigma_0\sigma_1$, hence $\vec{t} = (0,0,1,\hbar_\times,0,0)$. Multiplying by $G(q)$ yields strictly positive rational functions on $(0,\infty)$ in rows $0$ through $4$, and in row $5$ ($b_6 = \sigma_0\sigma_1\sigma_0$):

$$
  (G\vec{t})_5(q)
  \;=\;
  \mathrm{tr}_M(\sigma_0\sigma_1\sigma_0\cdot\sigma_1) + \hbar_\times\,\mathrm{tr}_M(\sigma_0\sigma_1\sigma_0\cdot\sigma_0\sigma_1)
  \;=\;
  z^2 + 2\hbar_\times z + 3\hbar_\times^2 z^2 + \hbar_\times^3 z + \hbar_\times^4 z^2
  \;=\;
  \frac{q^{10}+q^6-q^{4}+q^2-1}{(q^2+1)^2}.
$$

Writing $u = q^2 \geq 0$, the numerator is $p(u) = u^5 + u^3 - u^2 + u - 1$. For $0 \leq a < b$,

$$
  p(b) - p(a)
  \;=\;
  (b - a)\Bigl[(b^4 + b^3 a + b^2 a^2 + b a^3 + a^4) + \tfrac{1}{2}\bigl((a-1)^2 + (b-1)^2 + (a+b)^2\bigr)\Bigr]
  \;>\; 0,
$$

so $p$ is strictly increasing on $[0,\infty)$. Because $p(1/4) = -815/1024 < 0 < 238259/1000000 = p(81/100)$ (where $(9/10)^2 = 81/100$ and $p(1) = 1$), $(G\vec{t})_5(q)$ has a unique positive root $q_c \in (1/2, 9/10)$ ($q_c \approx 0.8944802929$) and satisfies $(G\vec{t})_5(q) > 0$ for every $q \geq 9/10$, including $q_0 > 1$, where all eight strand-type orderings satisfy $G\vec{t}_k(q_0) > 0$.

Meanwhile $W_{\mathrm{std}}(q) = (q^2+1)^2/(q^4+4q^2+1) > 0$ and $P_{7,7}(q)W_{\mathrm{std}}(q) > 0$ for all $q > 0$, while $P_{7,6}(q) = -\hbar_\times(q^6+q^4+2q^2+1)/(2(q^2+1)^2)$ satisfies $P_{7,6}(q)\,\hbar_\times \leq 0$ everywhere on $(0,\infty)$ and remains strictly positive at both $q = 1/2$ and $q = 9/10$. No monomial product of $P_{7,7}W_{\mathrm{std}}$ with a sign determined by $P_{7,6}$ can vanish at $q_c \neq 1$. Clearing the common denominator $q^6(q^2+1)^4$ verifies directly both the degree-2 polynomial identity in $(M_{00}, M_{33}, M_{44}, P_{7,7})$ and the degree-4 curve identity $\hbar_\times^3 z - \hbar_\times^2 z^2 + 4\hbar_\times z - 4z^2 + 1 = 0$.

**Physical consequence.**
The :refterm[aether deformation parameter]{#aether-parameter} $q_0 \approx 1.1100$ lies strictly above both the cone threshold $q_c \approx 0.8945$ and the :refterm[classical limit]{#classical-limit-functor} $q = 1$: at $q_0$, all eight strand-type orderings satisfy $G\vec{t}_k(q_0) > 0$, the diagonal amplitudes are strictly positive ($P_{7,7}(q_0) \approx 0.6912$), and the q-AND flip amplitude is strictly nonzero ($P_{7,6}(q_0) \approx -0.1438$). $\square$
