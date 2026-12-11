The four parts are read off three explicit objects: the four amplitudes of the [Toffoli transfer matrix](#prop:toffoli-transfer-matrix) at $z = q^3/(q^2+1)$, the Gram matrix $G(q)$, and the coordinate vector $\vec t$ of $T_q$. Signs and zeros of the amplitudes come from factoring them, the radical vector from a direct multiplication, and the cone condition from the one row of $G\vec t$ that is not visibly positive.

**Part 1 (Amplitudes and antisymmetry defect).** Evaluating the [Toffoli transfer matrix](#prop:toffoli-transfer-matrix) formulas at $z = q^3/(q^2+1)$ gives $P_{7,7}(q) = q^3(q^4+1)/(q^2+1)^2$ and $P_{6,6}(q) = (q^4+1)(q^4+q^2+2)/(4q(q^2+1)^2)$. Every term in both numerators and denominators is strictly positive for $q > 0$, so neither diagonal amplitude has a positive root. For the off-diagonal channels,

$$
  P_{7,6}(q) = -\frac{(q-1)(q+1)(q^6+q^4+2q^2+1)}{2q(q^2+1)^2},
  \qquad
  P_{6,7}(q) = \frac{(q-1)(q+1)(2q^6+q^4+q^2+1)}{2q(q^2+1)^2}.
$$

Since $q^6+q^4+2q^2+1 \geq 1$, $2q^6+q^4+q^2+1 \geq 1$, and $q+1 > 1$ on $(0,\infty)$, both off-diagonal amplitudes vanish on $(0,\infty)$ if and only if $q = 1$, with $P_{7,6}(q) < 0 < P_{6,7}(q)$ for $q > 1$ and $P_{7,6}(q) > 0 > P_{6,7}(q)$ for $0 < q < 1$. Adding the two fractions yields $P_{6,7}(q) + P_{7,6}(q) = q(q-1)^2(q+1)^2/(2(q^2+1))$, which vanishes on $(0,\infty)$ only at $q = 1$.

**Part 2 (Operator threshold).** Combining the sign and zero analyses of Part 1 shows that $q = 1$ is the unique positive root among all four amplitudes, where $P_{7,7}(1) = 1/2$ and $P_{7,6}(1) = P_{6,7}(1) = 0$.

**Part 3 (Radical and spectrum).** At $z = q^3/(q^2+1)$, the vector $v_{\mathrm{rad}}(q) = (1, -q^{-1}, -q^{-1}, q^{-2}, q^{-2}, -q^{-3})$ satisfies $G(q)\,v_{\mathrm{rad}}(q) = 0$ for every $q \neq 0$, reflecting the vanishing three-row Ocneanu weight $y_{(1^3)} = 0$ at $N = 2$. To check it, clear denominators on both sides. Every entry of $G$ is a polynomial in $z$ and $\hbar_\times$ of degree at most $2$ in $z$, so multiplying by $(q^2+1)^2$ removes the denominators of $z$, and the negative powers of $q$ coming from $\hbar_\times = q - q^{-1}$ cancel: the cleared matrix $(q^2+1)^2 G(q)$ has entries in $\mathbb{Z}[q]$. Likewise $q^3 v_{\mathrm{rad}}(q) = (q^3, -q^2, -q^2, q, q, -1)$. Each row of the cleared matrix times this vector is a polynomial in $q$ that cancels to $0$, and dividing by the unit $q^3(q^2+1)^2$ gives $G(q)\,v_{\mathrm{rad}}(q) = 0$. Translation invariance $G(\vec{t} + c\,v_{\mathrm{rad}}) = G\vec{t}$ follows from [LP-dual stability](#prop:lp-dual-stability).

For the spectrum, rather than factor the characteristic polynomial, one writes down a full eigenbasis and checks it. Take the six columns $-q^3 v_{\mathrm{rad}}(q) = (-q^3, q^2, q^2, -q, -q, 1)$ (eigenvalue $0$); the coordinate vector of $b_5 - b_4 = \sigma_1\sigma_0 - \sigma_0\sigma_1$ (eigenvalue $-a$); three vectors with entries in $\mathbb{Z}[q, q^{-1}]$, among them that of $b_3 - b_2 = \sigma_1 - \sigma_0$ (eigenvalue $a$); and $(q^{-3}, q^{-2}, q^{-2}, q^{-1}, q^{-1}, 1)$ (eigenvalue $b$). Let $P(q)$ be the matrix with these columns and $D = \mathrm{diag}(0, -a, a, a, a, b)$. The identity $G(q)P(q) = P(q)D$ is checked entry by entry, again by clearing the denominators $q^3$ and $(q^2+1)^2$. For invertibility, $q^3P(q)$ is a polynomial matrix, and an explicit polynomial matrix $N(q)$ satisfies $N(q)\cdot q^3P(q) = 2q^3(q^2+1)(q^4+q^2+1)\,I$. For $q > 0$ the scalar on the right is a unit, so $P(q)$ is invertible and $G(q) = P(q)DP(q)^{-1}$. This gives the spectrum $\{0, -a, a, a, a, b\}$ with multiplicities. For $q > 0$ both $a$ and $b$ are positive, so $0$ occurs exactly once. A vector $x$ with $G(q)x = 0$ then has coordinates $c = P(q)^{-1}x$ with $Dc = 0$. This forces $c_1 = \dots = c_5 = 0$, so $x = c_0 \cdot (-q^3 v_{\mathrm{rad}}(q))$, and the radical is the line through $v_{\mathrm{rad}}(q)$. Finally, $(q^2+1)^2(b - a) = q^{10}+2q^8+3q^6+2q^4+q^2$, which is positive for $q > 0$, so $a \leq b$. The non-zero eigenvalues have moduli $a$ (four times) and $b$, so $\kappa_{\mathrm{quot}} = b/a$, and $b/a$ simplifies to the displayed quotient.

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

so $p$ is strictly increasing on $[0,\infty)$, and so is the numerator $p(q^2)$ of row $5$ as a function of $q > 0$. Because $p(1/4) = -815/1024 < 0 < 340194401/10000000000 = p(81/100)$ (where $(9/10)^2 = 81/100$ and $p(1) = 1$), the intermediate value theorem gives a root $q_c \in (1/2, 9/10)$, monotonicity makes it the only positive root, and $(G\vec{t})_5(q) \geq 0$ exactly when $q \geq q_c$; in particular $(G\vec{t})_5(q) > 0$ for every $q \geq 9/10$. Rows $1$ and $4$ never bind before row $5$ does: since $p(u) = u^2(u^3 + u - 1) + (u - 1)$, if $u^3 + u - 1 \leq 0$ then $u < 1$ (at $u \geq 1$ the cubic is at least $1$), and so $p(u) \leq u - 1 < 0$. Thus $p(q^2) \geq 0$ forces $q^6 + q^2 - 1 > 0$, and on the all-proton ordering every row of $G\vec t(q)$ is non-negative exactly when $q \geq q_c$: the threshold is set by row $5$ alone.

For the other seven orderings, $T_q$ is again the reduced product $(a_0\sigma_0 + b_0)(a_1\sigma_1 + b_1)$ of the two chain elements, now with the crossing coefficients $(c,d) \in \{(1,0), (1, -\hbar_\times/2), (1, -\hbar_\times)\}$ of item 1 of the [Toffoli transfer matrix](#prop:toffoli-transfer-matrix), so $\vec t$ is supported on $1, \sigma_0, \sigma_1, \sigma_0\sigma_1$ with coordinates polynomial in $\hbar_\times$. Clear denominators as in Part 3: the cleared matrix is $(q^2+1)^2 G$, and the cleared vector is $8q^3\vec t$ (the coordinates of $8\vec t$ are polynomials in $\hbar_\times$ of degree at most $3$, and $q^3\hbar_\times^k = q^{3-k}(q^2-1)^k$ for $k \leq 3$), so the cleared cone vector is $8q^3(q^2+1)^2\,G\vec t$, a positive multiple of $G\vec t$ for $q > 0$. Writing $q = 1 + u$, each of its $8 \times 6$ components becomes a polynomial in $u$ with non-negative coefficients and positive constant term. Each is therefore strictly positive for every $q > 1$, and so is the corresponding component of $G\vec t$, after division by $8q^3(q^2+1)^2 > 0$. This range contains the aether; the values at $q_0$ in Table 2 are instances of this.

Meanwhile $W_{\mathrm{std}}(q) = (q^2+1)^2/(q^4+4q^2+1) > 0$ and $P_{7,7}(q)W_{\mathrm{std}}(q) > 0$ for all $q > 0$, while $P_{7,6}(q) = -\hbar_\times(q^6+q^4+2q^2+1)/(2(q^2+1)^2)$ satisfies $P_{7,6}(q)\,\hbar_\times \leq 0$ everywhere on $(0,\infty)$ and, by Part 1, is strictly positive on $(0, 1)$, which contains $[1/2, 9/10]$. A product $c\,(P_{7,7}W_{\mathrm{std}})^a P_{7,6}^b$ with $c \neq 0$ is therefore non-zero at $q_c$, where $(G\vec t)_5$ vanishes, so the two cannot agree on $[1/2, 9/10]$. Clearing the common denominator $q^6(q^2+1)^4$ verifies directly both the degree-2 polynomial identity in $(M_{00}, M_{33}, M_{44}, P_{7,7})$ and the degree-4 curve identity $\hbar_\times^3 z - \hbar_\times^2 z^2 + 4\hbar_\times z - 4z^2 + 1 = 0$. $\square$
