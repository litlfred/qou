The four parts are read off three explicit objects: the four amplitudes of the [Toffoli transfer matrix](#prop:toffoli-transfer-matrix) at $z = q^3/(q^2+1)$, the Gram matrix $G(q)$, and the coordinate vector $\vec t$ of $T_q$. Signs and zeros of the amplitudes come from factoring them, the radical and condition number from the spectrum of $G(q)$, and the cone condition from the one row of $G\vec t$ that is not visibly positive.

**Part 1 (Amplitudes and antisymmetry defect).** Evaluating the [Toffoli transfer matrix](#prop:toffoli-transfer-matrix) formulas at $z = q^3/(q^2+1)$ gives $P_{7,7}(q) = q^3(q^4+1)/(q^2+1)^2$ and $P_{6,6}(q) = (q^4+1)(q^4+q^2+2)/(4q(q^2+1)^2)$. Every term in both numerators and denominators is strictly positive for $q > 0$, so neither diagonal amplitude has a positive root. For the off-diagonal channels,

$$
  P_{7,6}(q) = -\frac{(q-1)(q+1)(q^6+q^4+2q^2+1)}{2q(q^2+1)^2},
  \qquad
  P_{6,7}(q) = \frac{(q-1)(q+1)(2q^6+q^4+q^2+1)}{2q(q^2+1)^2}.
$$

Since $q^6+q^4+2q^2+1 \geq 1$, $2q^6+q^4+q^2+1 \geq 1$, and $q+1 > 1$ on $(0,\infty)$, both off-diagonal amplitudes vanish on $(0,\infty)$ if and only if $q = 1$, with $P_{7,6}(q) < 0 < P_{6,7}(q)$ for $q > 1$ and $P_{7,6}(q) > 0 > P_{6,7}(q)$ for $0 < q < 1$. Adding the two fractions yields $P_{6,7}(q) + P_{7,6}(q) = q(q-1)^2(q+1)^2/(2(q^2+1))$, which vanishes on $(0,\infty)$ only at $q = 1$.

**Part 2 (Operator threshold).** Combining the sign and zero analyses of Part 1 shows that $q = 1$ is the unique positive root among all four amplitudes, where $P_{7,7}(1) = 1/2$ and $P_{7,6}(1) = P_{6,7}(1) = 0$.

**Part 3 (Radical-quotient spectrum).** At $z = q^3/(q^2+1)$, the vector $v_{\mathrm{rad}}(q) = (1, -q^{-1}, -q^{-1}, q^{-2}, q^{-2}, -q^{-3})$ satisfies $G(q)\,v_{\mathrm{rad}}(q) = 0$ identically, reflecting the vanishing three-row Ocneanu weight $y_{(1^3)} = 0$ at $N = 2$. The whole spectrum comes from an explicit eigenbasis. Write $a = (q^4+q^2+1)/(q^2+1)^2$ and $b = (q^8+q^6+2q^4+q^2+1)/(q^2+1)$. The swap vector $(0,0,0,-1,1,0)$, which exchanges $\sigma_0\sigma_1$ and $\sigma_1\sigma_0$, has eigenvalue $-a$; the three vectors $(0,-1,1,0,0,0)$, $(-2, -2\hbar_\times, 0, 1, 1, 0)$ and $(-\hbar_\times, -(q^4-q^2+1)/q^2, 0, 0, 0, 1)$ have eigenvalue $a$; and $(q^{-3}, q^{-2}, q^{-2}, q^{-1}, q^{-1}, 1)$ has eigenvalue $b$. Together with $v_{\mathrm{rad}}$ these six vectors form a basis whenever $q^4+q^2+1 \ne 0$: the matrix they form has an explicit inverse. So the eigenvalues are $0$ (once), $-a$ (once), $a$ (three times) and $b$ (once). For $q > 0$ both $a$ and $b$ are positive, so the kernel of $G(q)$ is exactly the line through $v_{\mathrm{rad}}$: writing any null vector in the eigenbasis, its coordinates along the five eigenvectors with nonzero eigenvalue must vanish. On the five-dimensional quotient $H_3(q)/\ker G(q)$ the nonzero eigenvalues have moduli $a$ and $b$, with $a \le b$ for $q > 0$, so the ratio $\lambda_{\max}/\min_{\lambda \neq 0}|\lambda| = b/a$ yields $\kappa_{\mathrm{quot}}(G(q)) = (q^2+1)(q^8+q^6+2q^4+q^2+1)/(q^4+q^2+1)$ (whereas on the Hecke $*$-pairing $S_{ij} = \mathrm{tr}_M(b_i b_j^*)$ with $T_w^* = T_{w^{-1}}$ the five nonzero eigenvalues are strictly positive with signature $(5,0,1)$; see also [confinement reading](#rem:lp-dual-stability-confinement-reading)). Translation invariance $G(\vec{t} + c\,v_{\mathrm{rad}}) = G\vec{t}$ follows from [LP-dual stability](#prop:lp-dual-stability).

**Part 4 (Cone constraint, threshold separation, and polynomial subrings).** Reducing $(a_0\sigma_0 + b_0)(a_1\sigma_1 + b_1)$ by $\sigma_i^2 = \hbar_\times\sigma_i + 1$ for $(c,d) = (1,0)$ on the all-proton ordering $(1,1,1)$ gives $T_q = (\hbar_\times\sigma_0 + 1)\sigma_1 = \sigma_1 + \hbar_\times\sigma_0\sigma_1$, hence $\vec{t} = (0,0,1,\hbar_\times,0,0)$. Multiplying by $G(q)$ gives, over the common denominator $(q^2+1)^2$, the numerators $q^3(q^4+1)$, $(q^4+1)^2$ and $q(q^8+q^4-q^2+1)$ in rows $0$, $2$ and $3$, each strictly positive on $(0,\infty)$ (the last because $q^4 - q^2 + 1 > 0$). Rows $1$ and $4$ are $q^2(q^6+q^2-1)/(q^2+1)^2$ and $(q^4+1)(q^6+q^2-1)/\bigl(q(q^2+1)^2\bigr)$. Their common factor $u^3 + u - 1$, with $u = q^2$, is strictly increasing and positive at $u = 81/100$, so rows $1$ and $4$ are positive for every $q \geq 9/10$, while at $q = 1/2$ both are negative. They are therefore not positive on all of $(0,\infty)$. Row $5$ ($b_6 = \sigma_0\sigma_1\sigma_0$) is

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

so $p$ is strictly increasing on $[0,\infty)$. Because $p(1/4) = -815/1024 < 0 < 340194401/10000000000 = p(81/100)$ (where $(9/10)^2 = 81/100$ and $p(1) = 1$), $(G\vec{t})_5(q)$ has a unique positive root $q_c \in (1/2, 9/10)$ ($q_c \approx 0.8944802929$) and satisfies $(G\vec{t})_5(q) > 0$ for every $q \geq 9/10$. The root of $u^3 + u - 1$ lies at $q \approx 0.826 < q_c$, so on the all-proton ordering every row of $G\vec t(q)$ is non-negative exactly when $q \geq q_c$, and the threshold is set by row $5$ alone.

For the other seven orderings, $T_q$ is again the reduced product $(a_0\sigma_0 + b_0)(a_1\sigma_1 + b_1)$ of the two chain elements, now with the crossing coefficients $(c,d) \in \{(1,0), (1, -\hbar_\times/2), (1, -\hbar_\times)\}$ of item 1 of the [Toffoli transfer matrix](#prop:toffoli-transfer-matrix), so $\vec t$ is supported on $1, \sigma_0, \sigma_1, \sigma_0\sigma_1$ with coordinates polynomial in $\hbar_\times$. Clearing the denominator $8q^3(q^2+1)^2$ and writing $q = 1 + u$, each of the $8 \times 6$ components of $G\vec t$ becomes a polynomial in $u$ with non-negative coefficients and positive constant term. Each is therefore strictly positive for every $q > 1$, which contains the aether; the values at $q_0$ in Table 2 are instances of this.

Meanwhile $W_{\mathrm{std}}(q) = (q^2+1)^2/(q^4+4q^2+1) > 0$ and $P_{7,7}(q)W_{\mathrm{std}}(q) > 0$ for all $q > 0$, while $P_{7,6}(q) = -\hbar_\times(q^6+q^4+2q^2+1)/(2(q^2+1)^2)$ satisfies $P_{7,6}(q)\,\hbar_\times \leq 0$ everywhere on $(0,\infty)$ and remains strictly positive at both $q = 1/2$ and $q = 9/10$. No monomial product of $P_{7,7}W_{\mathrm{std}}$ with a sign determined by $P_{7,6}$ can vanish at $q_c \neq 1$. Clearing the common denominator $q^6(q^2+1)^4$ verifies directly both the degree-2 polynomial identity in $(M_{00}, M_{33}, M_{44}, P_{7,7})$ and the degree-4 curve identity $\hbar_\times^3 z - \hbar_\times^2 z^2 + 4\hbar_\times z - 4z^2 + 1 = 0$. $\square$
