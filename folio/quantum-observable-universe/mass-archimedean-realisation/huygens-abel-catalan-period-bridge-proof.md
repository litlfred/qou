One recursion drives the whole theorem: the Segner–Catalan recursion $C = 1 + XC^2$, which says that a ballot walk, or a Temperley–Lieb diagram, splits at its first return into two smaller ones. Squaring $1 - 2XC$ and using the recursion gives $1 - 4X$. That one line makes $1 - 2XC$ a square root of $1 - 4X$ in every commutative ring, so the central-binomial series $B = (1 - 4X)^{-1/2}$ has a two-sided inverse with no denominators. The cycloid statements are polynomial identities in $(c, s)$ modulo $c^2 + s^2 = 1$. The two period series are what is left of $B$ at $X = u^2/4$ after one and after two integrations in $u$.

**Part 1: constant terms.** For $f = \sum_k a_k z^k$, the Euler derivative is $\vartheta_z f = \sum_k k\,a_k z^k$. Its $z^0$ coefficient is $0 \cdot a_0 = 0$, so $\mathrm{CT}_z \circ \vartheta_z = 0$. The constant term of $z^{-n}(1+z)^{2n}$ is the $z^n$ coefficient of $(1+z)^{2n}$, which is $\binom{2n}{n}$. Multiplying by $(1 - z)$ subtracts the $z^{n-1}$ coefficient, so

$$
  \mathrm{CT}_z\bigl(z^{-n}(1-z)(1+z)^{2n}\bigr) = \binom{2n}{n} - \binom{2n}{n-1} = \frac{1}{n+1}\binom{2n}{n} = C_n .
$$

This is the ballot reflection count: balanced walks minus those that cross the axis. The identity $(n+1)C_n = \binom{2n}{n}$ is the same computation. For the step relation, $\binom{2n+2}{n+1} = \binom{2n}{n}\cdot\frac{2(2n+1)}{n+1}$, so

$$
  \binom{2n+2}{n+1} + 2C_n = \binom{2n}{n}\,\frac{4n + 2 + 2}{n+1} = 4\binom{2n}{n}.
$$

Both sides are integers, so the identity holds in $\mathbb{Z}$ and hence in every ring $R$.

**Part 2: inversion without division.** In $(1 - 4X)B$, the coefficient of $X^{n+1}$ is $\binom{2n+2}{n+1} - 4\binom{2n}{n} = -2C_n$ by the step relation, and the constant term is $1$. So $(1 - 4X)B = 1 - 2XC$. The recursion $C - XC^2 = 1$ gives

$$
  (1 - 2XC)^2 = 1 - 4X\bigl(C - XC^2\bigr) = 1 - 4X .
$$

Hence $(1 - 4X)\,B(1 - 2XC) = (1 - 2XC)^2 = 1 - 4X$. Since $1 - 4X$ has constant term $1$, it is a unit of $R[[X]]$, with inverse $\sum 4^n X^n$. Cancelling it gives $B(1 - 2XC) = 1$. Multiplying the first identity by $B$ gives $(1 - 4X)B^2 = B(1 - 2XC) = 1$. No coefficient was ever divided, so all of this holds over any $R$, including characteristic $2$.

The consequences for $\mathcal{A}_{1/2}(f) = Bf$ follow at once. Since $B$ is a unit, $\mathcal{A}_{1/2}$ is an $R$-linear automorphism with inverse multiplication by $1 - 2XC$. The relation $(1 - 4X)\mathcal{A}_{1/2}^2 f = (1 - 4X)B^2 f = f$ holds. Finally, if $(1 - 4X)Bf = T_0$, multiplying by $B$ and using $(1 - 4X)B^2 = 1$ gives $f = T_0 B$. Conversely, $(1 - 4X)B \cdot T_0 B = T_0$. This last statement is Abel's uniqueness of the tautochrone \cite{abel1823}, read on jets: only one density jet gives a period independent of amplitude.

**Part 3: the cycloid.** Let $P(\theta) = (R_0(\theta - s), R_0(1 - c))$, and differentiate formally with $\theta' = 1$, $c' = -s$, $s' = c$. Then $P' = (R_0(1 - c), R_0 s)$ and $P'' = (R_0 s, R_0 c)$. Using $c^2 + s^2 = 1$, the squared speed is $\lvert P'\rvert^2 = 2R_0^2(1 - c)$, and the Wronskian is $W = x'y'' - y'x'' = R_0^2(c - 1)$. Introduce half-angle variables with $c = c_h^2 - s_h^2$ and $c_h^2 + s_h^2 = 1$, so that $1 - c = 2s_h^2$ and $1 + c = 2c_h^2$. Then $\lvert P'\rvert = 2R_0 s_h$, and the arc length measured from the vertex $\theta = \pi$ of the inverted bowl is $s_{\mathrm{bot}} = 4R_0 c_h$, up to sign. The height above that vertex is $h = 2R_0 - y = R_0(1 + c)$. Then

$$
  s_{\mathrm{bot}}^2 = 16R_0^2 c_h^2 = 8R_0^2(1 + c) = 8R_0\,h .
$$

This quadratic law is Huygens's isochrony \cite{huygens1673}. The potential energy $gh = g\,s_{\mathrm{bot}}^2/(8R_0)$ is harmonic in arc length, so the motion along the arc is simple harmonic with period $4\pi\sqrt{R_0/g}$, whatever the amplitude. The radius of curvature satisfies $\rho^2 = \lvert P'\rvert^6/W^2 = 8R_0^2(1 - c) = 16R_0^2 s_h^2$. So in terms of the tangent angle $\psi$ with $(\cos\psi, \sin\psi) = (s_h, c_h)$, one has $s_{\mathrm{bot}} = 4R_0\sin\psi$ and $\rho = 4R_0\cos\psi$, and $s^2 + \rho^2 = 16R_0^2$. The centre of curvature is $E = P + \frac{\lvert P'\rvert^2}{W}(-y', x')$. Substituting gives $E - P = (2R_0 s,\, -2R_0(1 - c))$, so $E = (R_0(\theta + s), -R_0(1 - c))$. In cleared form, $W(E - P) = \lvert P'\rvert^2(-y', x')$, the identity holds without division, even at the cusps. Finally, with $\theta \mapsto \theta - \pi$ and $(c, s) \mapsto (-c, -s)$,

$$
  P(\theta - \pi) + (\pi R_0, -2R_0) = (R_0(\theta + s),\, R_0(1 + c) - 2R_0) = E ,
$$

so the evolute is the same cycloid translated by $(\pi R_0, -2R_0)$.

**The two series at $X = 1/16$.** These are analytic statements and are proved here, not formally. Put $X = u^2/4$, so that $B(u^2/4) = (1 - u^2)^{-1/2}$ for $\lvert u\rvert < 1$. The operator $(2\vartheta_X + 1)^{-1}$ divides the coefficient of $X^n = u^{2n}/4^n$ by $2n + 1$. That is the effect of $u^{-1}\int_0^u \cdots\, dt$ on $t^{2n}$. Hence

$$
  \sum_n \frac{\binom{2n}{n} X^n}{2n + 1} = \frac{\arcsin u}{u},
  \qquad
  \sum_n \frac{\binom{2n}{n} X^n}{(2n + 1)^2} = \frac{1}{u}\int_0^u \frac{\arcsin t}{t}\,dt ,
$$

where termwise integration is justified because the series converge uniformly on $[0, u]$. At $u = 1/2$, the first sum is $2\arcsin\tfrac12 = \pi/3$, which gives $\pi = 3\sum (n+1)C_n/(16^n(2n+1))$ by Part 1.

For the second sum, substitute $t = \sin\theta$ and integrate by parts:

$$
  \int_0^{1/2} \frac{\arcsin t}{t}\,dt = \int_0^{\pi/6} \theta\cot\theta\,d\theta = \bigl[\theta\log(2\sin\theta)\bigr]_0^{\pi/6} + \Lambda(\pi/6) = \Lambda(\pi/6).
$$

The boundary term vanishes because $2\sin(\pi/6) = 1$, which is why $u = 1/2$ is the right point. So the second sum equals $2\Lambda(\pi/6)$. From $2\sin 2\theta = (2\sin\theta)(2\cos\theta)$, integrating $-\log\lvert\cdot\rvert$ gives the duplication law $\Lambda(2\theta) = 2\Lambda(\theta) + 2\Lambda(\theta + \pi/2)$. At $\theta = \pi/6$, with $\Lambda$ odd and of period $\pi$, this reads $\Lambda(\pi/3) = 2\Lambda(\pi/6) - 2\Lambda(\pi/3)$, so $4\Lambda(\pi/6) = 6\Lambda(\pi/3)$. The figure-eight complement consists of two regular ideal tetrahedra, each of volume [$3\Lambda(\pi/3)$](#thm:ideal-tetrahedron-volume) ([Thurston additivity](#prop:thurston-volume-additivity), \cite{thurston1978}). So $\mathrm{Vol}(4_1) = 6\Lambda(\pi/3) = 4\Lambda(\pi/6) = 2\sum (n+1)C_n/(16^n(2n+1)^2)$. Since $\mathrm{Cl}_2(2\theta) = 2\Lambda(\theta)$, this value is also $2\,\mathrm{Cl}_2(\pi/3) = 3\,\mathrm{Cl}_2(2\pi/3)$. The terms are bounded by $\binom{2n}{n}/16^n \le 4^{-n}$, which is the stated geometric convergence.

That $S^3 \setminus 4_1$ consists of these two tetrahedra is cited; that $\mathbb{H}^3$ modulo Riley's image of the figure-eight group has this volume is proved (see the remarks after the [figure-eight triangulation](#prop:figure-eight-ideal-triangulation)). Parts 1–3 and the two evaluations are proved above. ∎
