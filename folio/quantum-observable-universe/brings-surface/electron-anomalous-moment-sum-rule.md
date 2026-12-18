*Let $g(x) = 6 - \dfrac{2x}{(1+2x)^2} - \Bigl(2 + \dfrac{3}{x}\Bigr)\log(1+2x)$ for real $x > 0$.*

1. *Let $A$ be a commutative algebra over a commutative ring, $D$ a derivation of $A$, and $x, L \in A$ with $D x = 1$ and $(1+2x)\,D L = 2$. Put $u = 1 + 2x$, $Q = x^2 u$ and $N = -2x(8x+3) + u(4x+3)L$. Then*
$$
  D N \cdot Q - N \cdot D Q = 2x\bigl(6xu^2 - 2x^2 - (2x+3)u^2 L\bigr).
$$
2. *$\displaystyle \int_\varepsilon^T \frac{g(x)}{x^2}\,dx \to 1$ as $\varepsilon \to 0^+$ and $T \to \infty$.*
3. *Let $\pi, \alpha, \kappa, I, C$ lie in a commutative ring in which $\alpha$ and $2$ are not zero divisors. If $4\pi\alpha\,\kappa = 2\alpha^2 I$ and $I = 1$, then $2\pi\kappa = \alpha$. If moreover $4\alpha\, C = 3\pi\kappa$, then $8C = 3$.*

The function $g$ is the cross section that a Pauli coupling $\kappa_0$ adds, to first order, to the difference $\sigma_{3/2} - \sigma_{1/2}$ of the two helicity cross sections of Compton scattering $\gamma e \to \gamma e$, at photon energy $\omega = xM$ and in units of $2\pi\alpha^2/(M^2 x)$ \cite{pascalutsa2004}. Every particle in that process is a real photon or a real electron. The derivative of the Gerasimov–Drell–Hearn sum rule \cite{gerasimov1966, drellhearn1966} with respect to $\kappa_0$ reads $(4\pi\alpha/M^2)\,\kappa = \pi^{-1}\int_0^\infty \Delta\sigma_1(\omega)\,d\omega/\omega$ \cite{pascalutsa2004}. Since $d\omega/\omega = dx/x$, this is the hypothesis $4\pi\alpha\,\kappa = 2\alpha^2 I$ of item 3 with $I = \int_0^\infty g(x)\,x^{-2}\,dx$. Item 2 gives $I = 1$, so item 3 gives, at leading order in $\alpha$, Schwinger's anomalous moment $\kappa = \alpha/(2\pi)$ \cite{schwinger1948}. No virtual photon enters: the sum rule integrates cross sections of real photons, and the only internal line of the tree graphs is the electron. For an $S$ level the Pauli term shifts the energy by $\kappa\,(Z\alpha)^4 m/n^3$, and written in the Bethe form $\tfrac{4\alpha (Z\alpha)^4 m}{3\pi n^3}\,C$ this is $4\alpha C = 3\pi\kappa$. So the second half of item 3 is the anomalous-moment constant $C = 3/8$ in the leading Lamb shift \cite{eides2001}.

**Proof.** Item 1 is the quotient rule for $N/(2Q)$ with every denominator cleared. Expand $DN$ and $DQ$ by the Leibniz rule using $Dx = 1$. The only derivative of $L$ that appears is in $u(4x+3)\,DL\cdot Q$, and there $u\,DL = 2$ replaces it by a polynomial. What is left is a polynomial identity in $x$ and $L$, and it holds coefficient by coefficient.

Item 2 is the real reading of item 1. Over the reals, $L = \log(1+2x)$ satisfies $(1+2x)L' = 2$. So item 1 says that $F = N/(2Q)$, that is,
$$
  F(x) = \frac{-x(8x+3) + \tfrac12 (2x+1)(4x+3)\log(2x+1)}{x^2(2x+1)},
$$
is an antiderivative of $g/x^2$ on $(0, \infty)$; the formal proof checks this derivative directly with the chain and quotient rules. By the fundamental theorem of calculus, $\int_\varepsilon^T g/x^2 = F(T) - F(\varepsilon)$ for $0 < \varepsilon \le T$, and it remains to find the two limits of $F$. At infinity, the numerator grows like $x^2\log x$ while the denominator grows like $x^3$, so $F \to 0$. At $0^+$ the numerator and the denominator both vanish to second order, so the logarithm is needed to second order. Write $\log(1+2x) = 2x - 2x^2 + r(x)$ with $|r(x)| \le (2x)^3/(1-2x)$ for $0 < x < 1/2$. Then the numerator is $-x^2 - 2x^3 - 8x^4 + \tfrac12(8x^2+10x+3)\,r(x)$. Divided by $x^2(2x+1)$, the first part tends to $-1$, and the second part tends to $0$ because $r(x)/x^2 \to 0$. So $F \to -1$, and the integral tends to $0 - (-1) = 1$.

Item 3 is cancellation. With $I = 1$, the hypothesis reads $2\alpha \cdot (2\pi\kappa) = 2\alpha \cdot \alpha$. Since $2$ and $\alpha$ are not zero divisors, they can be cancelled one at a time, leaving $2\pi\kappa = \alpha$. Then $8\alpha C = 2 \cdot 3\pi\kappa = 3\alpha$, and cancelling $\alpha$ gives $8C = 3$. $\square$
