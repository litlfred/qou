Send one vertex to $\infty$. Then the tetrahedron stands over a triangle in $\mathbb{C}$, above a hemisphere, and the integral over the height is elementary. What remains is an integral over a triangle that is inscribed in a circle. Cut it from the centre of the circle into three isosceles triangles. Each of them contributes one value of $\Lambda$. The other items follow from the isometries of $\mathbb{H}^3$ and from the concavity of the sum of the three values.

**Step 1: the Lobachevsky function.** The function $\log\lvert 2 \sin u\rvert$ is even and has period $\pi$, and it is integrable. Its integral over a period is $0$: put $J = \int_0^\pi \log\lvert 2 \sin u\rvert\,du$. From $2 \sin 2u = (2\sin u)(2 \sin(u + \pi/2))$ the integral of $\log\lvert 2\sin 2u\rvert$ over a period is $2J$. By the substitution $u \mapsto 2u$ it is also $J$. So $J = 0$. Therefore $\Lambda$ is odd and has period $\pi$. In particular $\Lambda(\pi/2) = \Lambda(-\pi/2) = -\Lambda(\pi/2) = 0$. Integrating the same product formula from $0$ to $\theta$ gives $\tfrac12\Lambda(2\theta) = \Lambda(\theta) + \Lambda(\theta + \pi/2) - \Lambda(\pi/2)$, which is the duplication formula. The series follows from the Fourier series $-\log\lvert 2 \sin u\rvert = \sum_{k \ge 1} \cos(2ku)/k$ by integration. This Fourier series is the limit for $r \to 1$ of the real part of $-\log(1 - r e^{2iu}) = \sum_{k \ge 1} r^k e^{2iku}/k$, as $\lvert 1 - e^{2iu}\rvert = \lvert 2 \sin u\rvert$.

**Step 2: a tetrahedron with a vertex at $\infty$.** Let $v_1, v_2, v_3$ lie on the circle with centre $o$ and radius $R$, not on a line. The point $(w, t)$ is in the tetrahedron with vertices $\infty, v_1, v_2, v_3$ if and only if there are $a_i \ge 0$ with $\sum a_i = 1$, $w = \sum a_i v_i$ and $|w|^2 + t^2 \ge \sum a_i |v_i|^2$, since the coefficient of the vector of $\infty$ is the difference of the two sides. The first two conditions say that $w$ lies in the triangle $v_1 v_2 v_3$. On the circle $|v|^2 = R^2 - |o|^2 + 2 \operatorname{Re}(\bar o v)$. The right side is an affine function of $v$, so the last condition reads $|w - o|^2 + t^2 \ge R^2$. Hence the tetrahedron is the part over the triangle that is not below the hemisphere with centre $o$ and radius $R$.

**Step 3: item 1.** Over a point $w$ inside the circle the height $t$ runs from $h = \sqrt{R^2 - |w - o|^2}$ to $\infty$, and $\int_h^\infty dt/t^3 = 1/(2h^2)$. So the volume is the integral of the density
$$
  \rho(w) = \frac{1}{2(R^2 - |w-o|^2)}
$$
over the triangle. This integral does not change under $w \mapsto o + Rw$, so let $o = 0$ and $R = 1$.

*One isosceles triangle.* For $0 < \theta < \pi/2$ let $F_\theta$ be the triangle with the vertices $0$, $e^{-i\theta}$, $e^{i\theta}$. In polar coordinates it is $|\varphi| \le \theta$, $r \le \cos\theta/\cos\varphi$. The integral of $r/(2(1 - r^2))$ is $-\tfrac14 \log(1 - r^2)$, and $\cos^2\varphi - \cos^2\theta = \sin(\theta - \varphi)\sin(\theta + \varphi)$. So
$$
  \int_{F_\theta} \rho = -\frac14 \int_{-\theta}^{\theta} \log \frac{2\sin(\theta - \varphi)\cdot 2\sin(\theta + \varphi)}{(2\cos\varphi)^2}\,d\varphi
  = \tfrac12 \Lambda(2\theta) - \Lambda(\theta + \pi/2) = \Lambda(\theta).
$$
For the second equality, each of the two sines gives $\int_0^{2\theta} \log(2 \sin u)\,du = -\Lambda(2\theta)$, and $\cos\varphi = \sin(\varphi + \pi/2)$ gives $\int_{-\theta}^{\theta} \log(2\cos\varphi)\,d\varphi = \Lambda(\pi/2 - \theta) - \Lambda(\pi/2 + \theta) = -2\Lambda(\theta + \pi/2)$, because $\Lambda$ is odd and has period $\pi$. The last equality is the duplication formula.

*The whole triangle.* Join the centre $0$ to the three vertices. A side that faces an arc of the angle $2\alpha$ gives an isosceles triangle with apex $0$. If $\alpha < \pi/2$, it is a rotated copy of $F_\alpha$. If $\alpha = \pi/2$, it has no interior, and $\Lambda(\pi/2) = 0$. If $\alpha > \pi/2$, the centre lies on the other side of this edge, the isosceles triangle is a copy of $F_{\pi - \alpha}$, and it has to be subtracted. Its contribution is $-\Lambda(\pi - \alpha) = \Lambda(\alpha)$. At most one of the three angles is $\ge \pi/2$. So in every case the integral is $\Lambda(\alpha) + \Lambda(\beta) + \Lambda(\gamma)$.

**Step 4: item 2 with a vertex at $\infty$.** Let $z = (u_3 - u_1)/(u_2 - u_1)$. The map $w \mapsto (w - u_1)/(u_2 - u_1)$ takes the triangle $u_1u_2u_3$ to the triangle $0, 1, z$. If $\operatorname{Im} z > 0$, then the angles of this triangle at $0$, $1$, $z$ are $\arg z$, $\arg\frac{1}{1 - z}$ and $\arg(1 - \frac1z)$. An angle at the circumference is half of the arc that it faces. So these angles are the $\alpha, \beta, \gamma$ of item 1, and the volume is $D(z)$.

If $\operatorname{Im} z < 0$, exchange $u_2$ and $u_3$. This replaces $z$ by $1/z$, whose imaginary part is positive, so the volume is $D(1/z)$. The three arguments that define $D$ at $1/z$ are those at $\bar z$ in another order, since
$$
  \arg\frac1z = \arg \bar z, \qquad \arg\frac{1}{1 - 1/z} = \arg\Bigl(1 - \frac{1}{\bar z}\Bigr), \qquad \arg(1 - z) = \arg\frac{1}{1 - \bar z}.
$$
So $D(1/z) = D(\bar z) = -D(z)$, and the volume is $\lvert D(z) \rvert$. If $z$ is real, the three points lie on a line. The tetrahedron is contained in the vertical plane over this line, and both the volume and $D(z)$ are $0$.

The tetrahedron has interior points if $\operatorname{Im} z > 0$, so $D(z) > 0$.

**Step 5: item 2 with four finite vertices.** The translation $(w, t) \mapsto (w - d, t)$ and the inversion $(w, t) \mapsto (w, t)/(|w|^2 + t^2)$ preserve the volume. For the inversion, its derivative at a point $p$ of $\mathbb{R}^3$ is $|p|^{-2}$ times an orthogonal map, so the euclidean volume is multiplied by $|p|^{-6}$, and $t^3$ is multiplied by $|p|^{-6}$ too. On the vectors, the translation acts as a linear map, and the inversion exchanges the first and the last coordinate, up to a positive factor. So both take ideal tetrahedra to ideal tetrahedra. The inversion takes the vertex $0$ to $\infty$ and a vertex $v \ne 0$ to $1/\bar v$.

Apply first the translation and then the inversion. The vertices $a, b, c, d$ go to $A, B, C, \infty$ with $\bar A = 1/(a - d)$, $\bar B = 1/(b-d)$ and $\bar C = 1/(c - d)$. By step 4 the volume is $\lvert D(z')\rvert$ with
$$
  \overline{z'} = \frac{\bar C - \bar A}{\bar B - \bar A} = \frac{(a - c)/\bigl((c-d)(a-d)\bigr)}{(a-b)/\bigl((b-d)(a-d)\bigr)} = \frac{(a-c)(b-d)}{(a-b)(c-d)} = z .
$$
Since $D(\bar z) = -D(z)$, this is $\lvert D(z)\rvert$.

**Step 6: item 3.** If the four vectors are linearly dependent, they lie in a hyperplane $p X + \operatorname{Re}(\bar q\,w) + s Y = 0$ of the vectors $(X, w, Y)$, with real $p, s$ and complex $q$, not all zero. So every point of the tetrahedron satisfies
$$
  p\,(|w|^2 + t^2) + \operatorname{Re}(\bar q\,w) + s = 0 .
$$
If $p \ne 0$, there is at most one $t > 0$ over every $w$. If $p = 0$ and $q \ne 0$, then $w$ lies on a line. If $p = q = 0$, then $s \neq 0$ and there is no solution. In each case the set has volume $0$. Two equal vertices give equal vectors. For $t = 0$ the equation describes a circle or a line, with $\infty$ on it exactly when $p = 0$, and every circle and every line arises in this way. So four vertices on one circle or line have dependent vectors.

**Step 7: item 4.** If two vertices coincide, the volume is $0$ by item 3. Otherwise item 2 applies, and the volume is $0$, or it is $f(\alpha, \beta, \gamma) = \Lambda(\alpha) + \Lambda(\beta) + \Lambda(\gamma)$ for three positive angles with the sum $\pi$. On these triples $f$ is [strictly concave](#thm:rivin-concavity-one-tetrahedron), and it does not change under a permutation of the angles. The mean of $(\alpha, \beta, \gamma)$, $(\beta, \gamma, \alpha)$ and $(\gamma, \alpha, \beta)$ is $(\pi/3, \pi/3, \pi/3)$. So $f(\alpha, \beta, \gamma) \le f(\pi/3, \pi/3, \pi/3) = v_3$, with equality only if the three angles are equal. For $z = e^{i\pi/3}$ all three arguments in the definition of $D$ are $\pi/3$, so $v_3 = D(e^{i\pi/3})$. By [Kummer's identity](#thm:kummer-bloch-wigner-identity) this is $\operatorname{Im} \mathrm{Li}_2(e^{i\pi/3}) = \mathrm{Cl}_2(\pi/3)$, and it is positive by step 4.

If the volume is $v_3$, it is not $0$, so the vertices are distinct, $z$ is not real, and the three angles are $\pi/3$. For $\operatorname{Im} z > 0$ this says that the triangle $0, 1, z$ is equilateral, so $z = e^{i\pi/3}$. For $\operatorname{Im} z < 0$ it says the same about $\bar z$. $\square$
