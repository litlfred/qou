**Idea.** The proof for [the figure-eight knot](#thm:figure-eight-borel-all-singularities) uses one function on three sectors around $\tau = 0$. Neighbouring sectors differ by exponentially small terms, and each term gives one singular point. For $5_2$ the same works with several functions at once. The difference between neighbouring sectors for one saddle point contains the functions of the other two. The new work is to find these differences exactly and to bound all functions near $\tau = 0$.

Write $\tau = b^2$ and
$$
  g_m(\tau) = N(\sqrt\tau)\, J(\sqrt\tau; m/\sqrt\tau), \qquad g'_m(\tau) = N(\sqrt\tau)\, J'(\sqrt\tau; m/\sqrt\tau) \qquad (\operatorname{Re}\tau \ge 0,\ \tau \neq 0) .
$$
These functions exist up to and on the imaginary axis, because the $q$-difference equation in $\zeta$ continues the integrals to all $\zeta$ for $\operatorname{Re} b > 0$, $|b| < 1$.

**Step 1: three sectors for each saddle point**

For the complex saddle point of the mirror image put
$$
  L_1(\tau) = g'_0(-\tau)\, e^{e_0/\tau}, \qquad U_1(\tau) = (3 g_0 - g_1)(\tau)\, e^{e_0/\tau}, \qquad D_1(\tau) = -(g_0 + g_1)(\tau)\, e^{e_0/\tau}
$$
on the left half plane, on the upper right quadrant and on the lower right quadrant. Then $F_1(t) = L_1(-t)$. On the positive real axis
$$
  (U_1 - D_1)(t) = 4\, g_0(t)\, e^{e_0/t} = 4\, e^{-a/t}\, F_2(t) .
$$
This is where the constant $4$ comes from. For the real saddle point of the knot put
$$
  L_3(\tau) = g_{-1}(-\tau)\, e^{is/\tau}, \qquad U_3(\tau) = D_3(\tau) = -g'_1(\tau)\, e^{is/\tau} .
$$
Here one function serves for the whole right half plane, so there is no singular point on the positive real axis. The functions for $F_2$ and $F_4$ are the complex conjugates: $L_2(\tau) = \overline{L_1(\bar\tau)}$ and so on.

**Step 2: the differences on the imaginary axis**

Let $\tau = it$ with $t > 0$ and $\tilde q = e^{-2\pi i/\tau} = e^{-2\pi/t}$. The [connection formula](#thm:fivetwo-stokes-connection) expresses the values at $-\tau$ through the values at $\tau$. Its first and third columns are
$$
\begin{aligned}
  g'_0(-\tau) &= S^{+}_{31}\, g_{-1} - (S^{+}_{21} - 3 S^{+}_{11})\, g_0 - S^{+}_{11}\, g_1, \\
  g'_1(-\tau) &= -S^{+}_{33}\, g_{-1} + (S^{+}_{23} - 3 S^{+}_{13})\, g_0 + S^{+}_{13}\, g_1,
\end{aligned}
$$
where the entries are evaluated at $\tilde q$ and the functions on the right at $\tau$. The factor in front of the connection formula has become part of $N$. There is a second pair of formulas, with $S^{-}$, for the exchanged roles of the knot and its mirror image.

*The complex saddle point.* The first formula contains $S^{+}_{11}(3 g_0 - g_1)$. Solve for this combination and subtract:
$$
  g'_0(-\tau) - (3 g_0 - g_1) = \Bigl( 1 - \frac{1}{S^{+}_{11}} \Bigr)\, g'_0(-\tau) + \frac{S^{+}_{31}}{S^{+}_{11}}\, g_{-1} - \frac{S^{+}_{21}}{S^{+}_{11}}\, g_0 .
$$
The three coefficients are the series with the integers $p_n$, $k_n$, $l_n$. For $\tau = it$ we have $g'_0(-\tau) = \overline{g_0(\tau)}$, by conjugation of the integral. So all three functions on the right are, up to exponential factors, boundary values of $L_1$, $L_3$ and $L_2$.

*The real saddle point.* The second formula and the first one contain the same combination $3 g_0 - g_1$. Eliminate it. The result expresses $g'_1(-\tau) + g_{-1}$ through $g_{-1}$, $g'_0(-\tau)$ and $g_0$, with the coefficients
$$
  \frac{S^{+}_{11} (1 - S^{+}_{33}) + S^{+}_{13} S^{+}_{31}}{S^{+}_{11}}, \qquad -\frac{S^{+}_{13}}{S^{+}_{11}}, \qquad
  \frac{S^{+}_{23} S^{+}_{11} - S^{+}_{13} S^{+}_{21}}{S^{+}_{11}} .
$$
The same formulas with $S^{-}$ belong to $L_3$.

**Step 3: relations between the integers**

The definitions of $S^{+}$ and $S^{-}$ use the same rows of the same two matrices, with a symmetric form between them. This gives
$$
  S^{-}_{22} = S^{+}_{11}, \qquad S^{-}_{23} = S^{+}_{31}, \qquad S^{-}_{32} = S^{+}_{13} .
$$
Moreover $(S^{+})^{\mathsf T} S^{-} = I$ and both determinants are $1$. So each matrix consists of the cofactors of the other one. The entry $S^{-}_{22}$ is the cofactor $S^{+}_{11} S^{+}_{33} - S^{+}_{13} S^{+}_{31}$, and it is also $S^{+}_{11}$. Hence the first numerator above vanishes: the real saddle point does not appear in its own difference. The third numerator is $-S^{-}_{32}$, again a cofactor, so the third coefficient equals the second. For $S^{-}$ one finds in the same way the coefficients $0$, $-S^{+}_{31}/S^{+}_{11}$ and $-S^{+}_{31}/S^{+}_{11}$. All this holds for formal power series over any commutative ring.

The series converge for small $\tilde q$, since the $n$-th terms of the defining $q$-series start at an order that grows quadratically in $n$, and the denominators have constant term $1$.

**Step 4: the size of the functions**

The theorem on several saddle points needs that each function grows at most like a power of $1/|\tau|$ in its closed sector.

*Real $\tau$.* The integrand at $\tau = b^2$ is $e^{S(u)/b^2}$ up to a bounded factor, where $S$ is the action in the variable $u = 2bx - 1 - b^2$ for the argument $x$. On the vertical line through the critical point $z$ the real part of $S$ has its maximum at $z$, because the second derivative of $\operatorname{Re} S$ along the line is negative. So $g'_0(t)\, e^{-e_0/t}$ is bounded. For the real saddle point the critical point lies on the boundary $\operatorname{Re} u = -1$ of the strip. There the integrand has absolute value about $1$. The line $\operatorname{Re} x = \tfrac{23}{48} b$, close to the boundary $\operatorname{Re} x = \tfrac12 b$, gives a bound by a power of $1/b$.

*Imaginary $\tau$.* The integral along the line is not small enough. Instead one uses the formulas of Step 2, which express the function on the imaginary axis through itself and the others, and the exponents satisfy the inequality $s + \operatorname{Im} e_0 < 0$.

*Between the axes.* By the residue formula each integral is a bilinear expression in $q$-series and $\tilde q$-series, and this gives a crude bound $e^{C/|\tau|}$ in the whole quadrant. In the variable $1/\tau$ the crude bound is of exponential order one in an angle of $\pi/2$. By the theorem of Phragmén and Lindelöf the bound on the two axes then holds in the quadrant.

**Step 5: from the differences to the singular points**

Define $\Phi_j$ for $\operatorname{Re}\zeta > 0$ and a small $r > 0$ by
$$
  \Phi_j(\zeta) = \int_0^{r} F_j(t)\, e^{-\zeta/t}\, \frac{dt}{t^2} .
$$
As for the figure-eight knot, the ray of integration may be turned by a quarter turn in both directions, so $\Phi_j$ extends to $\mathbb{C} \smallsetminus (-\infty, 0]$. Its behaviour at $0$ is $c_{j,0}/\zeta + B_j(\zeta) \log\zeta$ plus a holomorphic function. This is part 3.

The Cauchy integral of the triple $L, U, D$ over the boundaries of the three sectors gives the function $L$ up to a function that is holomorphic at $0$. Expand the Cauchy kernel. This gives the asymptotic series, and its coefficients are the moments of the three differences. Since the differences are $O(e^{-\delta/|\tau|})$, the Borel transform converges for $|\zeta| < \delta$, and $2\pi i\, B$ is a sum of integrals of $e^{\pm\zeta/t}$ against the differences.

Insert Step 2. A term $x\, \tilde q^{\,n} L_j$ in the difference on the positive imaginary axis gives $\pm x\, \Phi_j$, shifted by $2\pi i n$ and by the difference of the two exponents. The four exponents are $e_0$, $\bar e_0$, $is$ and $-is$, so for $B_1$ the shifts are $0$, $w$ and $a$. The term is a function of $\zeta$ if the boundary value of $L_j$ is taken at $\tau$, and of $-\zeta$ if it is taken at $-\tau$. This explains the arguments $\zeta - 2\pi i n$ and $w + 2\pi i n - \zeta$. The difference on the positive real axis gives $\pm 4\, \Phi(a - \zeta)$. The remainder after $M$ terms gives a function that is holomorphic for $\operatorname{Im}\zeta < 2\pi M$, and the negative imaginary axis gives one that is holomorphic for $\operatorname{Im}\zeta > -\delta$. This is part 4. The coefficients of the conjugate functions are conjugate, since a function has only one asymptotic series. This completes part 1.

**Step 6: the leading coefficient at the complex saddle point**

By part 1, $c_{1,0} = \lim_{t \to 0} F_1(t)$. Take the integral over the line through the critical point $z$, and let $y$ be the parameter on it, so that $u = z + 2iby$. After division by its value at $y = 0$ the integrand tends to $e^{-2 S''(z) y^2}$. Indeed the square of the quotient is $\exp\bigl(2(S(u) - S(z))/b^2 + O(b^2)\bigr)$, and $S(u) - S(z) = -2 S''(z)\, b^2 y^2 + o(b^2)$ because $S'(z) = 0$. The sign of the root is $+1$ at $y = 0$ and does not change along the line, by continuity. The bound of Step 4 is an integrable majorant, so the integrals converge to
$$
  \int_{-\infty}^{\infty} e^{-2 S''(z) y^2}\, dy = \Bigl( \frac{\pi}{2 S''(z)} \Bigr)^{1/2} .
$$
Here $\operatorname{Re} S''(z) > 0$. The square of the value at $y = 0$, multiplied by $N^2 e^{-2e_0/b^2}$, tends to $-i$. So $c_{1,0}^2 = -\pi i/(2 S''(z))$.

Now $S'(z) = 0$ says $3 \log \xi = \pi i z$ for $\xi = 1 + e^{\pi i z}$. Hence $\xi^3 = e^{\pi i z} = \xi - 1$. The second derivative is
$$
  S''(z) = -\frac{3\pi}{4} \tan\frac{\pi z}{2} + \frac{\pi i}{4} = \frac{\pi i}{2} \cdot \frac{2 e^{\pi i z} - 1}{e^{\pi i z} + 1} = \frac{\pi i}{2} \cdot \frac{2\xi - 3}{\xi} .
$$
This gives $c_{1,0}^2 = \xi/(3 - 2\xi)$. If $c_{1,0}$ were $0$, then $\xi = 0$, and this contradicts $\xi^3 = \xi - 1$.

**Step 7: the leading coefficient at the real saddle point**

On the real axis the integral for $F_3$ has its critical point on the boundary of the strip, and Step 6 does not apply there. On the imaginary axis it does. So we compute the limit of $F_3$ there, and then show that it is the limit on the real axis too.

*The imaginary axis.* Let $b^2 = it$ with $t \to 0^+$, and use the variable $u = 2bx - 1 - b^2$. In the upper half plane the integrand of $J(b; -1/b)$ is $e^{\varphi(u)/t + O(t)}$, uniformly for $\operatorname{Im} u \ge \varepsilon > 0$ and $\operatorname{Re} u \le 0$, with
$$
  \varphi(u) = \frac{3}{2\pi}\, \mathrm{Li}_2(-e^{\pi i u}) - \frac{\pi}{2}(u^2 - 1) - \pi (1 + u) .
$$
The critical point is $\rho = -1 + ic$ with $c = \tfrac{3}{\pi} \log p$. Here $e^{\pi i \rho} = -p^{-3}$, the value $\varphi(\rho) = s + \tfrac{\pi}{4}$ is real, and
$$
  \varphi''(\rho) = -\frac{\pi (2p + 3)}{2p} < 0 .
$$
So the direction of steepest descent at $\rho$ is horizontal. The difference equation gives $J(b; -1/b)$ as an integral over a broken path. In the variable $u$ this path reaches $\rho$ in the direction $-1 + i$ and leaves it in the direction $-1 - i$. Along both sides $\operatorname{Re}\varphi$ falls strictly with the distance from $\rho$. Hence the parts of the path outside a neighbourhood of $\rho$ are exponentially small compared with $e^{\varphi(\rho)/t}$. Inside the neighbourhood the integrand is holomorphic, and by Cauchy's theorem the corner can be replaced by a horizontal segment and two short edges, which are exponentially small again. On the segment $\operatorname{Re}\varphi(\rho + v) \le \varphi(\rho) - \kappa v^2$ with some $\kappa > 0$. Put $v = \sqrt t\, y$. By dominated convergence the integral over the segment, divided by $\sqrt t\, e^{\varphi(\rho)/t}$, tends to
$$
  \int_{-\infty}^{\infty} e^{\varphi''(\rho) y^2/2}\, dy = \sqrt{\frac{2\pi}{-\varphi''(\rho)}} = 2 \sqrt{\frac{p}{2p + 3}} .
$$
The factor $N(b)$ is $e^{\pi t/4 - \pi/(4t) - 3\pi i/4}$, and $dx = du/(2b)$ with $b = \sqrt{t/2}\,(1 + i)$. Together the constants give
$$
  \lim_{t \to 0^+} g_{-1}(it)\, e^{-s/t} = -i \sqrt{\frac{p}{2p + 3}} .
$$

*The two limits agree.* Put $g(\tau) = g_{-1}(\tau)\, e^{-is/\tau}$, so that $F_3(t) = g(t)$. The function $g$ has the limit $A = c_{3,0}$ on the positive real axis and the limit $B$ just found on the positive imaginary axis. So it is bounded on both axes near $0$, and by the argument of Step 4 it is bounded by a constant $C$ in the quadrant near $0$. Apply Cauchy's theorem to $g(\tau)\, d\tau/\tau$ on the region $\varepsilon \le |\tau| \le \varepsilon_0$ of the quadrant. The two arcs contribute at most $\pi C$ together, so
$$
  \Bigl| \int_{\varepsilon}^{\varepsilon_0} \bigl( g(t) - g(it) \bigr)\, \frac{dt}{t} \Bigr| \le \pi C \qquad \text{for all } \varepsilon < \varepsilon_0 .
$$
The integrand is $(A - B + o(1))/t$. If $A \ne B$, the integral grows like $|A - B| \log(1/\varepsilon)$, a contradiction. So $A = B$, and this is part 2 for $c_{3,0}$.

The other two coefficients are the complex conjugates.

**Step 8: the volume**

Integrate $\log(2\cos\tfrac{\pi u}{2}) = \log(1 + e^{\pi i u}) - \tfrac{\pi i u}{2}$ from $0$ to $z$. The first term gives a dilogarithm, and with $\mathrm{Li}_2(-1) = -\tfrac{\pi^2}{12}$ one finds
$$
  e_0 = -\frac{\pi i}{4} z^2 + \frac{3i}{2\pi}\, \mathrm{Li}_2(-e^{\pi i z}), \qquad
  \operatorname{Re} e_0 = \frac{\pi}{2} \operatorname{Re} z \operatorname{Im} z - \frac{3}{2\pi} \operatorname{Im} \mathrm{Li}_2(-e^{\pi i z}) .
$$
Put $y = -e^{\pi i z} = 1 - \xi$. The Bloch-Wigner function is $D(y) = \operatorname{Im}\mathrm{Li}_2(y) + \log|y| \arg(1 - y)$. Here $\log|y| = -\pi \operatorname{Im} z$, and the critical equation $3\log\xi = \pi i z$ gives $\arg(1 - y) = \arg \xi = \tfrac{\pi}{3} \operatorname{Re} z$. The two terms with $\operatorname{Re} z \operatorname{Im} z$ cancel, and
$$
  -2 \operatorname{Re} e_0 = \frac{3}{\pi}\, D(1 - \xi) .
$$
It remains to compare with $V = 3 D(y_1)$, where $y_1$ is the root of $X^3 - 2X^2 + 3X - 1$ in the upper half plane. The number $1 - \overline{\xi}^{\,-2}$ lies in the upper half plane, and it is a root of this polynomial because $\xi^3 = \xi - 1$. So it is $y_1$. The function $D$ changes sign under $x \mapsto \bar x$ and under $x \mapsto 1 - x$, and it is invariant under $x \mapsto 1 - 1/x$. Hence $D(y_1) = D(\xi^{-2})$. Moreover $1 - 1/\xi^{-2} = 1 - \xi^2 = 1/\xi$ and $1 - 1/(1/\xi) = 1 - \xi$. So $D(y_1) = D(1 - \xi)$, and $a = V/\pi$.
$\blacksquare$
