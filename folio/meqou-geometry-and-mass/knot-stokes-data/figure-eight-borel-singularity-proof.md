**Idea.** A power series with factorially growing coefficients is the shadow of a function with different analytic continuations in different sectors. Its Borel singularities record the differences between them. We find three functions, on three sectors around $0$, that have the same asymptotic series, and compute how neighbours differ. Two differences are smaller than the volume scale. The third is exactly $3$ times the function we started from.

Put $\tau = b^2$, $q = e^{2\pi i \tau}$ and $\tilde q = e^{-2\pi i/\tau}$. Let $J(b; \zeta)$ be the integral that defines $J(b)$ with the extra factor $e^{2\pi i \zeta w}$, continued analytically to all $\zeta$. Put
$$
  J_0 = J(b; 0) = J(b), \qquad J_{1} = J(b; b^{-1}), \qquad J_{-1} = J(b; -b^{-1}).
$$
The continuation exists and is unique. It satisfies a second-order difference equation in $\zeta$, which steps from the strip where the integral converges to the whole plane, and two analytic functions that agree on a strip are equal.

**Step 1: three relations between the values**

*(i)* The difference equation in $\zeta$ at the symmetric point $\zeta = 0$ reads $J_1 + J_{-1} = J_0$. Its middle coefficient is $2 - e^{-2\pi i \zeta / b}$, which is $1$ at $\zeta = 0$.

*(ii)* For $b > 0$ the integral has the symmetry $\overline{J(b; \zeta)} = J(b; -\bar\zeta)$: conjugation reverses the line of integration. The phase in front of the integral was chosen so that no other factor appears. So $J_0$ is real, and $\overline{J_{-1}} = J_{1}$.

*(iii)* The integrand is symmetric under $b \mapsto b^{-1}$, so $J(b^{-1}) = J(b)$.

**Step 2: the size on the real axis is the volume**

Let $0 < b \le 1$. For $\theta = 2bw - 1 - \tau$ the normalised integrand at $\zeta = 0$ is
$$
  \exp\left( -\int_0^\infty \left( \frac{\sinh \theta s}{s\, \sinh \tau s\, \sinh s} - \frac{\theta}{\tau s^2} \right) ds \right).
$$
For small $\tau$ one has $\sinh \tau s \approx \tau s$, so the exponent is $-1/\tau$ times $\int_0^\infty (\sinh(\theta s)/\sinh s - \theta)\, s^{-2}\, ds$. Its derivative in $\theta$ vanishes at $\theta = -2/3$, because
$$
  \int_0^\infty \left( 1 - \frac{s \cosh(2s/3)}{\sinh s} \right) \frac{ds}{s^2} = 0 ,
  \qquad\text{and}\qquad
  \int_0^\infty \left( \frac23 - \frac{\sinh(2s/3)}{\sinh s} \right) \frac{ds}{s^2} = \frac{\mathrm{Cl}_2(\pi/3)}{\pi} = \frac{V}{2\pi} .
$$
The first identity follows from $2\cosh 2r / \sinh 3r = 1/\sinh r - 1/\sinh 3r$ and a change of scale. The second is a case of a formula for $\int_0^\infty (x - \sinh(xs)/\sinh s)\, s^{-2} ds$ in terms of $\mathrm{Cl}_2$.

So the line $\operatorname{Re}\theta = -2/3$ passes through the saddle point, and there the integrand is $e^{-V/(2\pi\tau)}$ up to a bounded factor. On this line $\sinh(\theta s)$ becomes $-\sinh(2s/3)\cos(\omega s)$ plus an imaginary part. The cosine only lowers the size, and it lowers it enough on a short interval of $s$ to give exponential decay along the line, uniformly in $b$. Therefore
$$
  |J_0| \le 60\, e^{-V/(2\pi b^2)} \qquad (0 < b \le 1).
$$

For $J_{\pm 1}$ the integral does not converge when $b$ is small. For $J_{-1}$, move the upper half of the line to the left by $1/b$. The path then has two vertical halves joined by a horizontal segment. On the vertical halves the integrand is as small as before. On the segment it is at most of the size of the other saddle, $\theta = 2/3$. This gives $|J_{-1}| \le C\, b^{-1} e^{V/(2\pi b^2)}$, and the same for $J_1$ by (ii).

**Step 3: the state integral off the real axis is a sum of products of $q$-series**

For $\operatorname{Im} \tau > 0$ close the contour and sum the residues. With
$$
  g(q) = \sum_{n \ge 0} \frac{(-1)^n q^{n(n+1)/2}}{(q;q)_n^2}
$$
and $W(q)$ the second solution of the same $q$-difference equation at the symmetric point, the result is
$$
  J_0 = -ib \left( g(\tilde q)\, W(q) - \tau^{-1} g(q)\, W(\tilde q) \right).
$$
There is a similar formula for $J_{-1}$, with the series in $\tilde q$ taken at $\tilde q^{-1}$ in place of $1$. The series converge for $|q| < 1$ and $|\tilde q| < 1$, and explicit bounds for them give $|J_0|, |J_{-1}| \le e^{C/\operatorname{Im}\tau}$ near $\tau = 0$ and a power of $1/|\tau|$ on the imaginary axis.

**Step 4: the three sectors**

Put, for small $\tau$,
$$
\begin{aligned}
  L(\tau) &= J_0(\sqrt{-\tau})\, e^{-V/(2\pi\tau)} && \text{for } \operatorname{Re}\tau \le 0, \\
  U(\tau) &= i\,(J_0 + J_{-1})(\sqrt{\tau})\, e^{-V/(2\pi\tau)} && \text{for } \operatorname{Re}\tau \ge 0,\ \operatorname{Im}\tau \ge 0, \\
  D(\tau) &= \overline{U(\bar\tau)} && \text{for } \operatorname{Re}\tau \ge 0,\ \operatorname{Im}\tau \le 0 .
\end{aligned}
$$

*On the imaginary axis.* Let $\tau = it$ with $t > 0$, so that $|\tilde q| = e^{-2\pi/t}$. By (iii), $J_0(\sqrt{-\tau})$ equals $J_0$ at the inverse argument, whose square is $-1/\tau$. There the formula of Step 3 applies with $q$ and $\tilde q$ exchanged, so it contains the same series as $i(J_0 + J_{-1})(\sqrt\tau)$. In both, replace each series in $\tilde q$ by its constant term. What remains is the same expression. Every other term has a factor $\tilde q$. Hence $|L - U| \le C\, t^{-2} e^{-2\pi/t}$, up to a factor of absolute value $1$. By conjugation the same holds for $D$ and $L$ on the negative imaginary axis.

*On the positive real axis.* By (ii), $D = -i\,(J_0 + J_1)\, e^{-V/(2\pi t)}$. By (i),
$$
  U(t) - D(t) = i\,\bigl( 2J_0 + J_1 + J_{-1} \bigr)(\sqrt t\,)\, e^{-V/(2\pi t)} = 3i\, J_0(\sqrt t\,)\, e^{-V/(2\pi t)} .
$$
This is where the $3$ comes from. Two copies of $J_0$ come from the two sectors, and the third from the difference equation. Since $L(-t) = J_0(\sqrt t\,)\, e^{V/(2\pi t)}$, the relation is
$$
  U(t) - D(t) = 3i\, e^{-V/(\pi t)}\, L(-t) .
$$
The exponent $V/\pi$ is the distance between the two saddles.

*Growth.* The bounds of Step 2 show that $L$ is bounded on the negative axis and $U$, $D$ grow at most like a power of $1/t$ on the positive axis. Step 3 gives a power on the imaginary axis and $e^{C/|\operatorname{Im}\tau|}$ in between. A function on a quarter disc that is bounded on both edges and at most $e^{C/\operatorname{Im}\tau}$ inside is bounded near $0$. This is the maximum principle, used twice. On a small rectangle that rests on the real axis, two factors that vanish at the lower corners cancel the growth on the vertical sides, and the bound improves to $e^{C'/|\tau|}$. A quarter disc is narrow enough for the theorem of Phragmén and Lindelöf to remove a growth of this order. Applied to the three functions times a power of $\tau$, this shows that they grow at most like a power of $1/|\tau|$.

**Step 5: from the three sectors to the Borel transform**

This step is a theorem about any triple $(L, U, D)$ with these properties. It follows from Cauchy's formula on the boundary of the three sectors. The formula writes $L$ as a sum of integrals over the rays between the sectors, with the differences as densities, and over arcs away from $0$.

Expanding the Cauchy kernel gives the asymptotic series and a formula for its coefficients,
$$
  c_{n} = \frac{1}{2\pi i} \int_0^{r} \frac{U(x) - D(x)}{x^{n+1}}\, dx + (\text{the imaginary axis and the arcs}).
$$
Summing $c_{n+1}\zeta^n/n!$ under the integral turns the density $U - D$ into
$$
  B(\zeta) = \frac{1}{2\pi i} \int_0^r \bigl( U(x) - D(x) \bigr)\, e^{\zeta/x}\, \frac{dx}{x^2} + \cdots .
$$
The differences on the imaginary axis are $O(e^{-3/t})$. Their part converges for $|\zeta| < 3$. Since $2V/\pi \le 3$, this region contains every disc in part 3, so that part is holomorphic there. The arcs give entire functions. The part from the positive axis converges for $|\zeta| < V/\pi$, which proves part 2.

Insert $U - D = 3i\, e^{-V/(\pi x)} L(-x)$. With $\eta = V/\pi - \zeta$ the integral becomes
$$
  \frac{3}{2\pi} \int_0^r L(-x)\, e^{-\eta/x}\, \frac{dx}{x^2} .
$$
As $\eta \to 0$ this is a Laplace integral of $L(-x)$ in the variable $1/x$. The constant term $c_0$ of $L$ contributes $c_0/\eta$. The rest is computed by inserting the Cauchy formula for $L$ again, and gives $B(\eta) \log \eta$ plus a holomorphic function. That is part 3, and its factor is $3i/(2\pi i) = 3/(2\pi)$.

**Step 6: the leading coefficient**

The constant term $c_0$ is the limit of $J_0(\sqrt t\,)\, e^{V/(2\pi t)}$ as $t \to 0$. On the line through the saddle $\theta = -\tfrac23 + 2iy\sqrt t$. The linear term of the exponent in $y$ vanishes by the saddle point equation of Step 2. The quadratic term is $-\sqrt3\,\pi y^2$, and the remainder is $O(\sqrt t\,)$ for each fixed $y$. The uniform decay of Step 2 allows the limit under the integral:
$$
  c_0 = \int_{-\infty}^{\infty} e^{-\sqrt3\, \pi y^2}\, dy = 3^{-1/4} .
$$
$\blacksquare$
