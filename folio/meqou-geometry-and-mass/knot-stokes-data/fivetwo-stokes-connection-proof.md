**Idea.** Both integrals can be closed to the left and become sums over residues. The poles form a lattice $-mb - nb^{-1}$, so each sum factors into a series in $q = e^{2\pi i b^2}$ and a series in $\tilde q = e^{-2\pi i/b^2}$. The step from $b$ to $i/b$ exchanges $q$ and $\tilde q$. So both integrals are built from the same three functions of $q$, and their coefficients are two sets of solutions of one $q$-difference equation of order three in $\tilde q$. The matrix $S^{+}$ turns one set into the other.

Both integrals are cases of
$$
  J_{A,D}(b; \zeta) = \int \varphi_b(w)^3\, e^{-A\pi i(w^2 - Qw)}\, e^{2\pi i \zeta w}\, dy, \qquad A + D = 3,
$$
with $J = J_{2,1}$ and $J' = J_{1,2}$. Steps 1 to 3 treat all of them together.

**Step 1: the integral is the sum of its residues**

The integrand $K(w)$ has poles of order three at $w = -mb - nb^{-1}$, $m, n \ge 0$. Let $k(s) = s^3 K(s)$, which is holomorphic near $0$. By the functional equations of $\varphi_b$, the function $s^3 K(s - mb - nb^{-1})$ is $k(s)$ times a factor that depends on $m$ and $q$ only and a factor that depends on $n$ and $\tilde q$ only. The sum over all $m$ and $n$ is
$$
  F(s) = k(s) \cdot \sum_{m \ge 0} X^m \prod_{j=1}^m \frac{(-z)^D q^{jD}}{(1 - q^j z)^3} \cdot \sum_{n \ge 0} \tilde X^n \prod_{j=1}^n \frac{(-\tilde z)^A \tilde q^{\,jA}}{(1 - \tilde q^{\,j} \tilde z)^3},
$$
with $X = e^{-2\pi i \zeta b}$, $z = e^{-2\pi i s b}$, $\tilde X = e^{-2\pi i \zeta/b}$, $\tilde z = e^{2\pi i s/b}$. Both series converge for all $\zeta$, because the exponent of $q$ in the $m$-th term grows like $m^2$. The claim is
$$
  J_{A,D}(b; \zeta) = 2\pi\, [s^2]\, F(s),
$$
where $[s^2]$ is the coefficient of $s^2$ in the Taylor series at $0$.

The integrals over far left lines do not obviously tend to $0$, so we argue with difference equations. Shift the line of integration by $b$. This changes $\varphi_b(w)^3$ by $(1 - e^{2\pi i bw})^3$, and expanding the cube gives an equation of order three in $\zeta$ with step $b$. In the same way there is one with step $b^{-1}$. The right side satisfies the same two equations, term by term. Let $\Delta(\zeta)$ be the difference of the two sides. Take $|b| = 1$ with $b$ near $e^{\pi i/4}$. Then $b$ and $b^{-1}$ have the same real part, so $\zeta + k(b^{-1} - b)$ stays in the strip for all $k$, and along these points $20^k \Delta \to 0$. The two equations determine all values $\Delta(\zeta + mb^{-1} - nb)$ from a finite block of them, with bounded coefficients, and a solution that decays this fast is $0$. So $\Delta = 0$ on a small strip. Both sides are holomorphic in $\zeta$, so $\Delta = 0$ on the whole strip. For general $b$ let $\zeta(b) = cQ + iy$ with fixed real $c$ and $y$. This curve stays in the strip of convergence. Both sides are holomorphic in $b$ on the quadrant and agree on an arc, so they agree everywhere.

This proves part 2, because $[s^2] F$ is an entire function of $\zeta$.

**Step 2: Taylor coefficients**

Put $u = 2\pi i s$ and, for a series in $q$, $L_1 = \sum_{j \ge 1} q^j/(1 - q^j)$ and $L_2 = \sum_{j \ge 1} q^j/(1 - q^j)^2$. The logarithm of $(q e^x; q)_\infty/(q;q)_\infty$ is $-L_1 x - \tfrac12 L_2 x^2 + O(x^3)$. Near its pole, $\varphi_b$ is a quotient of two such products and $e^{bu} - 1$. So for $s\varphi_b(s) = r\, e^{\alpha u + \beta u^2/2 + \cdots}$ one has
$$
  \alpha = b L_1 - b^{-1} \tilde L_1 - \tfrac{b}{2}, \qquad
  \beta = b^2 L_2 - b^{-2} \tilde L_2 - \tfrac{b^2}{12},
$$
where $\tilde L_1, \tilde L_2$ are the values at $\tilde q$. The two sums over $m$ and $n$ have Taylor coefficients of the same kind, with finite sums $\sum_{j \le m}$ in place of the infinite ones.

**Step 3: the bilinear formula**

Let $\zeta = cb^{-1} - db$. For a series with exponent $a \in \{1, 2\}$ and shift $c$ let
$$
  h_0 = \sum_n X^n P_n, \qquad h_1 = \sum_n X^n P_n\, \ell_n, \qquad
  h_2 = \sum_n X^n P_n \bigl( \ell_n^2 - 3 E_2^{(n)} - \tfrac{a}{12} E_2 \bigr),
$$
with $P_n = (-1)^{an} q^{an(n+1)/2}/(q;q)_n^3$, $\ell_n = \tfrac a2 + an + c - 3E_1^{(n)}$ and $E_1^{(n)}, E_2^{(n)}, E_2$ as in the definition of [the series $H^{\pm}$](#prop:fivetwo-stokes-unimodular). For $a = 2$ and $X = q^c$ these are the series $H^{+}_{k,c}$. For $a = 1$ and $X = 1$, $c = 0$ they are $H^{-}_{k,0}$. Let $h_k$ be the series in $q$ with exponent $D$ and shift $d$, and $\tilde h_k$ the series in $\tilde q$ with exponent $A$ and shift $c$. Then
$$
  [s^2] F = \tfrac12 (2\pi i)^2\, r^3 \bigl( b^2\, h_2 \tilde h_0 - 2 h_1 \tilde h_1 + b^{-2}\, h_0 \tilde h_2 \bigr) .
$$
To see this, multiply the Taylor series of Step 2. The coefficient of $u$ in the exponent is $3\alpha + \tfrac A2 Q + \zeta$, and it splits into $-b\,(\tfrac D2 + d - 3L_1)$ and $b^{-1}(\tfrac A2 + c - 3\tilde L_1)$. This gives all terms with $\ell_n$. In the coefficient of $u^2$ the two sides differ by
$$
  A \Bigl( b^2 L_2 - b^{-2} \tilde L_2 - \frac{b^2 - b^{-2}}{24} - \frac{1}{4\pi i} \Bigr) .
$$
The last term comes from the Gaussian $e^{-A\pi i s^2}$. The bracket is $0$: with $E_2 = 1 - 24 L_2$ and $\tau = b^2$ it is the transformation law
$$
  \tau^{-1} E_2(-1/\tau) = \tau E_2(\tau) + \frac{6}{\pi i}
$$
of the Eisenstein series of weight two. So the factor $\tfrac{a}{12} E_2$ in $H^{\pm}_{2}$ is what the Gaussian requires. The law itself follows by taking the logarithmic derivative of the transformation law of $(q;q)_\infty^3$.

**Step 4: the two integrals in terms of the same functions**

For $\zeta = mb^{-1}$ with $m = -1, 0, 1$ the formula for $J(b; \zeta)$ contains $H^{-}_{k,0}(q)$ and $H^{+}_{k,m}(\tilde q)$. For $J'$ at $b' = i/b$ and $\zeta = -mb'$ the roles of $q$ and $\tilde q$ are exchanged, and it contains $H^{+}_{k,m}(\tilde q)$ and $H^{-}_{k,0}(q)$. Since $b'^2 = -b^{-2}$, the first and the last term change sign relative to the middle one:
$$
\begin{aligned}
  J(b; mb^{-1}) &= \kappa\, \bigl( b^2 H^{-}_2 H^{+}_{0,m} - 2 H^{-}_1 H^{+}_{1,m} + b^{-2} H^{-}_0 H^{+}_{2,m} \bigr), \\
  J'(b'; -mb') &= \kappa' \bigl( b^2 H^{-}_2 H^{+}_{0,m} + 2 H^{-}_1 H^{+}_{1,m} + b^{-2} H^{-}_0 H^{+}_{2,m} \bigr) .
\end{aligned}
$$
The constants are $\kappa = -4\pi^3 r^3$ and $\kappa' = 4\pi^3 r'^3$, where $r = -(\tilde q; \tilde q)_\infty / \bigl( 2\pi i b\, (q;q)_\infty \bigr)$ is the leading coefficient at $b$ and $r'$ is the one at $b'$. By the transformation law of $(q;q)_\infty^3$, applied twice, $\kappa' = e^{-\pi i(b - b^{-1})^2/2}\, \kappa$.

So with the row vectors $H^{+}_{\cdot,m} = (H^{+}_{0,m}, H^{+}_{1,m}, H^{+}_{2,m})$ the mirror integral is the same linear function as $J$, applied to $H^{+}_{\cdot,m}\, \mathrm{diag}(1,-1,1)$ instead of $H^{+}_{\cdot,m}$.

**Step 5: the matrix $S^{+}$**

Let $W = W_{-1}(q)$ be the matrix with rows $H^{+}_{\cdot,m}$, $m = -1, 0, 1$. What remains is the identity of formal power series
$$
  (T S^{+})^{\mathsf T}\, W = R^{\mathsf T}\, W\, \mathrm{diag}(1, -1, 1) .
$$
In the notation of [the proof of unimodularity](#prf:fivetwo-stokes-unimodular), Step 6, $S^{+} = L_{+} P B_0 F A_0^{\mathsf T} R$, where $A_0$ is $W$ in the integral basis. The product of the outer factors is $P^{\mathsf T} L_{+}^{\mathsf T} T^{\mathsf T} = M_0^{\mathsf T}$, so
$$
  (T S^{+})^{\mathsf T} A_0 = R^{\mathsf T} A_0\, F\, \bigl( B_0^{\mathsf T} M_0^{\mathsf T} A_0 \bigr) = R^{\mathsf T} A_0\, F K^{\mathsf T},
  \qquad
  F K^{\mathsf T} = \begin{pmatrix} 1 & 0 & 0 \\ 0 & -1 & 1 \\ 0 & 0 & 1 \end{pmatrix} .
$$
The middle step is the constancy of the pairing. In the basis $H^{+}_0, H^{+}_1, H^{+}_2$ the last matrix is $\mathrm{diag}(1, -1, 1)$, because $H^{+}_2 = 2y^2 + y^1 + (\cdots)\, y^0$.

All series converge for $|q| < 1$. The $n$-th terms are bounded by a constant times $|q|^{n(n-1)/2} C^n (n+1)^2$, so sums and products may be evaluated term by term, and the identity holds for the values at $\tilde q$. Together with Step 4 this is part 3.

**Step 6: real $b$**

Let $b > 0$ and $\gamma(w) = \tfrac12 \pi i\, \bigl( w^2 - Qw + (b^2 + b^{-2} + 3)/6 \bigr)$. The square of $\psi(w) = \varphi_b(w)\, e^{-\gamma(w)}$ is $\exp$ of an integral of $\sinh(\theta x)$ against a real function, with $\theta = 2bw - 1 - b^2$. Hence $\overline{\psi(\bar w)}^{\,2} = \psi(w)^2$. The functions $\overline{\psi(\bar w)}$ and $\psi(w)$ are continuous without zeros in the strip $0 < \operatorname{Re} w < Q$, and at $w = Q/2$ both are equal to the same real number $\pm 1$. So they agree in the strip. The integrand of $J$ is $\psi^3$ times $e^{-\pi i(w^2 - Qw)/2}$ and a constant, and that of $J'$ is $\psi^3$ times $e^{+\pi i(w^2 - Qw)/2}$ and the same constant $e^{\pi i(b^2 + b^{-2} + 3)/4}$. Conjugation exchanges the two exponentials and reverses the line of integration. This gives part 1.
$\blacksquare$
