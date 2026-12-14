The idea is that, to second order, every shape quantity is an integral over the polar cosine $x \in [-1, 1]$ of a polynomial in $x$, and the only non-polynomial step, a square root, becomes polynomial once $b^3$ is set to zero. We set $R_0 = 1$; every quantity scales by the appropriate power of $R_0$, and the azimuthal factor $2\pi$ cancels in each ratio, so $\pi$ never enters.

**Truncation.** Work in a commutative ring in which $b^3 = 0$. Any element of the form $1 + b\,u$ has the square root
$$
\sqrt{(1 + b\,u)^2 + b^2 w} = (1 + b\,u) + \tfrac{1}{2} b^2 w,
$$
because squaring the right-hand side gives the radicand plus $b^2 w \cdot b\,u + \tfrac{1}{4}b^4 w^2$, and both extra terms contain $b^3$. Doubling both sides removes the fraction: $(2(1 + b\,u) + b^2 w)^2 = 4(1 + b\,u)^2 + 4b^2 w$.

**Angular integrals.** Each coefficient below is an even quartic $a_0 + a_2x^2 + a_4x^4$ in $x$. Its integral over $[-1, 1]$ follows from the antiderivative $a_0x + \tfrac{1}{3}a_2x^3 + \tfrac{1}{5}a_4x^5$; cleared of denominators,
$$
15\int_{-1}^{1}(a_0 + a_2x^2 + a_4x^4)\,dx = 30a_0 + 10a_2 + 6a_4 .
$$
This is the only point where real analysis enters. Every other step is an identity in a commutative ring, and it holds for any functional on even quartics that obeys this law.

**Volume.** The volume is $\tfrac{2\pi}{3}\int_{-1}^{1} r^3\,dx$. Expanding,
$r^3 = 1 + 3b\,P + b^2(3c + 3P^2)$ modulo $b^3$. The linear term integrates to zero, since $\int_{-1}^{1} P\,dx = [x^3 - x]_{-1}^{1} = 0$. For the quadratic term, $5\int_{-1}^{1} P^2\,dx = [9x^5 - 10x^3 + 5x]_{-1}^{1} = 8$. So $5\int_{-1}^{1}(3c + 3P^2)\,dx = 30c + 24 = 6(5c + 4)$, which vanishes exactly when $5c + 4 = 0$. This proves item 1. In the amplitude $\alpha_2 = 2b$ it is Bohr and Wheeler's monopole correction $\alpha_0 = -\alpha_2^2/5$.

**Surface.** A surface of revolution $r(\theta)$ has area $2\pi\int_0^{\pi} r\sqrt{r^2 + r_\theta^2}\,\sin\theta\,d\theta$. With $x = \cos\theta$ we have $r_\theta^2 = (1 - x^2)\,r'(x)^2$, and $r' = 6b\,x$. So the integrand is $r\sqrt{r^2 + (1 - x^2)(6b\,x)^2}$. The correction under the root is already of order $b^2$, so the truncated square root above applies with $1 + b\,u = r$ and $w = 36(1 - x^2)x^2$. Twice the integrand is then
$$
r\bigl(2r + b^2(1 - x^2)(6x)^2\bigr) = 2 + 4b\,P + b^2\bigl(4c + 2P^2 + 36x^2(1 - x^2)\bigr).
$$
The constant term integrates to $4$, the twice-area of the unit sphere over $2\pi$. The linear term integrates to zero as before, so the first-order change vanishes. For the quadratic term, $15\int_{-1}^{1}x^2(1 - x^2)\,dx = [5x^3 - 3x^5]_{-1}^{1} = 4$. Together with $5\int P^2 = 8$ this gives
$$
5\int_{-1}^{1}\bigl(4c + 2P^2 + 36x^2(1 - x^2)\bigr)\,dx = 40c + 16 + 48 = 8(5c + 4) + 32 .
$$
At fixed volume this is $32 = 8 \cdot 4$. The quadratic coefficient is therefore $\tfrac{8}{5}$ of the constant one, which proves item 2. The two contributions have a clear geometric reading. The radial bulge adds $2P^2$, and the tilt of the surface adds $36x^2(1 - x^2)$; the volume correction $4c$ then removes the area that a uniform swelling would have added.

**Coulomb.** The cited decomposition is as follows. We use units of $(4\pi)^2\rho^2R_0^5$ and write $\langle\cdot\rangle = \tfrac{1}{2}\int_{-1}^{1}\cdot\,dx$ for the angular mean. The ball contributes $R_1^5/15$. The layer sits in the ball's potential, whose exterior form is $Q/r$ with $\frac{d}{dr}(\varphi r^2) = Q$ at the surface. To second order this interaction contributes $\tfrac{1}{3}R_1^4\langle h\rangle + \tfrac{1}{6}\langle h^2\rangle$. The $\ell = 2$ layer acts on itself through the multipole constant $4\pi R/5$, which contributes $\tfrac{1}{10}\langle h^2\rangle$. Clearing denominators,
$$
15\,\hat E = R_1^5 + 5R_1^4\langle h\rangle + 4\langle h^2\rangle .
$$
Now substitute the drop. Modulo $b^3$, $R_1^5 = 1 + 5c\,b^2$. Also $\langle h\rangle = b\langle P\rangle = 0$ and $\langle h^2\rangle = b^2\langle P^2\rangle = \tfrac{4}{5}b^2$. So the quadratic coefficient of $15\hat E$ is $5c + \tfrac{16}{5}$. At $5c + 4 = 0$ this is $-\tfrac{4}{5}$, measured against the constant term $1$, which proves item 3. The ball shrinks to keep the volume fixed, and that lowers the energy by $4b^2$. The two layer terms give back only $\tfrac{16}{5}b^2$ of it, so the net change is negative: elongation spreads the charge out.

**Stiffness.** Adding $E_s\bigl(1 + \tfrac{8}{5}b^2\bigr) + E_C\bigl(1 - \tfrac{4}{5}b^2\bigr)$ and subtracting the spherical value gives $5\,\Delta E = (8E_s - 4E_C)b^2 = 4(2E_s - E_C)b^2$. With $b = \alpha_2/2$ this is the Bohr--Wheeler expression $\bigl(\tfrac{2}{5}E_s - \tfrac{1}{5}E_C\bigr)\alpha_2^2$. That expression was previously only cited in the corpus; here it is derived, and its sign is positive exactly when $E_C < 2E_s$. This proves item 4.
