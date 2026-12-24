**Proof.** The three integrals are computed one after another. The repulsion is the only one that involves both electrons, and Newton's shell theorem reduces it to a radial integral. Write $c = 1/s$. The density of the orbital is $\varphi_s(x)^2 = \tfrac{c^3}{\pi} e^{-2c\lvert x\rvert}$. All radial integrals below are cases of $\int_0^\infty r^k e^{-br}\,dr = k!/b^{k+1}$.

*One electron.* The integral of a radial function over $\mathbb{R}^3$ is $4\pi\int_0^\infty r^2 f(r)\,dr$. This gives $\int\varphi_s^2 = 4c^3 \cdot 2/(2c)^3 = 1$ and $\int \varphi_s^2/\lvert x\rvert = 4c^3/(2c)^2 = c$. Away from the origin the gradient of $\lvert x\rvert$ has length $1$, so $\lvert\nabla\varphi_s\rvert = c\,\varphi_s$ and $\int\lvert\nabla\varphi_s\rvert^2 = c^2$.

*Newton's shell theorem.* Let $f$ be a radial density. Then for every $x$
$$
  \int_{\mathbb{R}^3} \frac{f(\lvert y\rvert)}{\lvert x - y\rvert}\,dy = \int_0^\infty f(r)\,\frac{4\pi r^2}{\max(r, \lvert x\rvert)}\,dr .
$$
A spherical shell acts outside like its charge at the centre, and its potential is constant inside. The proof starts from the uniform ball of radius $R$. Cut the ball into discs perpendicular to the line from the centre to $x$. The integral over each disc and then the integral over the height are elementary, and the potential is $2\pi(R^2 - \lvert x\rvert^2/3)$ for $\lvert x\rvert \le R$ and $\tfrac{4\pi R^3}{3\lvert x\rvert}$ for $\lvert x\rvert \ge R$. The right-hand side of the formula has the same value when $f$ is $1$ on $[0, R)$ and $0$ elsewhere. So the two sides, as functions of $f$, are measures on $[0, \infty)$ that agree on every interval $[0, R)$. Such measures are equal, and the formula holds for all $f$.

*The potential of one electron.* For $f = \tfrac{c^3}{\pi}e^{-2cr}$ and $a = \lvert x\rvert > 0$, split the radial integral at $r = a$. The inner part is $\bigl(1 - e^{-2ca}(1 + 2ca + 2c^2a^2)\bigr)/a$, the charge inside radius $a$ divided by $a$. The outer part is $e^{-2ca}(2c^2a + c)$. Their sum is
$$
  V(a) = \frac{1 - e^{-2ca}(1 + ca)}{a} .
$$

*The repulsion.* Integrate $V$ against the density of the other electron:
$$
  4c^3 \int_0^\infty \bigl( r e^{-2cr} - r e^{-4cr} - c\,r^2 e^{-4cr} \bigr)\,dr
  = 4c^3\Bigl(\frac{1}{4c^2} - \frac{1}{16c^2} - \frac{2c}{64c^3}\Bigr) = \frac{5}{8}\,c .
$$
All integrands are non-negative, so the double integral converges and its value does not depend on the order of integration. With $c = 1/s$ this is $J/s$ with $J = 5/8$. Together with the integrals for one electron, $E(s) = 2\tau c^2 - 2Z\kappa c + J\kappa c$, which is item 1.

*The minimum.* By item 1 the energy is the hydrogen balance $K/s^2 - k/s$ with $K = 2\tau$ and coupling $k = (2Z - J)\kappa$. Completing the square gives
$$
  E(s) + \Bigl(Z - \frac{5}{16}\Bigr)^2 \frac{\kappa^2}{2\tau} = \frac{1}{2\tau}\Bigl(\frac{2\tau}{s} - \Bigl(Z - \frac{5}{16}\Bigr)\kappa\Bigr)^2 \ge 0 ,
$$
because $2Z - J = 2(Z - 5/16)$. Equality holds at $s = 2\tau/((Z - 5/16)\kappa) = 4\tau/((2Z - J)\kappa)$, which is a positive scale when $Z > 5/16$. Since $E_h = \kappa^2/(2\tau)$, this is item 2. $\square$
