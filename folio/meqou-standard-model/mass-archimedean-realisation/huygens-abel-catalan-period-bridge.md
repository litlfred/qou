> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:thm:abel-catalan-ballot-period-bridge](#meqou-geometry-and-mass:thm:abel-catalan-ballot-period-bridge); here we record its Standard Model reading.

**Isochronous descent, ballot walks, and Temperley–Lieb inversion**

Huygens discovered in 1673 that a heavy particle constrained to an inverted cycloid reaches the bottom in a time independent of its release height, and that wrapping a flexible pendulum cord against cycloidal evolute cheeks forces the bob to trace a congruent cycloid \cite{huygens1673}. A century and a half later, Abel inverted the descent-time integral by introducing the fractional one-half derivative and integral \cite{abel1823,abel1826-mechanik}. Expressed in formal power series, Abel's half-integral kernel is the central-binomial series, and its exact multiplicative inverse is governed without division by the Catalan numbers $C_n = \frac{1}{n+1}\binom{2n}{n}$ that count Temperley–Lieb planar link diagrams.

*Let $R$ be any commutative ring, and define in $R[[X]]$ the central-binomial series $B(X) = \sum_{n=0}^\infty \binom{2n}{n} X^n$ and the Catalan series $C(X) = \sum_{n=0}^\infty C_n X^n$. Then:*

1. *In the Laurent polynomial ring $R[z, z^{-1}]$, the constant-term functional $\mathrm{CT}_z\bigl(\sum_k a_k z^k\bigr) = a_0$ vanishes on every Euler derivative $\vartheta_z f = z\,\partial_z f$ and extracts the balanced-walk and ballot-walk dimensions*

$$
  \mathrm{CT}_z\bigl(z^{-n}(1 + z)^{2n}\bigr) \;=\; \binom{2n}{n},
  \qquad
  \mathrm{CT}_z\bigl(z^{-n}(1 - z)(1 + z)^{2n}\bigr) \;=\; C_n,
$$

*with $(n + 1) C_n = \binom{2n}{n}$ and $\binom{2n+2}{n+1} + 2 C_n = 4\binom{2n}{n}$.*

2. *In $R[[X]]$, the central-binomial and Catalan generating series satisfy the division-free inversion identities*

$$
  (1 - 4X)\,B(X) \;=\; 1 - 2X\,C(X),
  \qquad
  B(X)\bigl(1 - 2X\,C(X)\bigr) \;=\; 1,
  \qquad
  (1 - 4X)\,B(X)^2 \;=\; 1.
$$

*Consequently, the discrete Abel half-integral $\mathcal{A}_{1/2}(f) = B(X) f$ is an $R$-linear automorphism of $R[[X]]$ with inverse $\mathcal{A}_{-1/2}(g) = (1 - 2X\,C(X)) g$ satisfying $(1 - 4X)\,\mathcal{A}_{1/2}\bigl(\mathcal{A}_{1/2}(f)\bigr) = f$, and an arc-length density jet $f \in R[[X]]$ has constant descent period $T_0 \in R$ — meaning $(1 - 4X)\,\mathcal{A}_{1/2}(f) = T_0$ — if and only if $f = T_0 B(X)$.*

3. *For the algebraic cycloid $(x, y) = (R_0(\theta - s),\, R_0(1 - c))$ over $R$ with $c^2 + s^2 = 1$, the intrinsic arc-length from the vertex satisfies the exact quadratic potential law $s_{\mathrm{bot}}^2 = 8 R_0 h$, Whewell's intrinsic radius-of-curvature sum satisfies $s(\psi)^2 + \rho(\psi)^2 = 16 R_0^2$, and the evolute $E(\theta, c, s) = (R_0(\theta + s),\, -R_0(1 - c))$ is the congruent cycloid shifted by $(\pi R_0, -2 R_0)$.*

**Catalan inversion without halves or denominators**

Over $\mathbb{Q}[[X]]$, the binomial expansion $(1 - 4X)^{-1/2} = \sum_{n=0}^\infty \binom{2n}{n} X^n$ appears to lean on half-integer binomial coefficients. Over an arbitrary commutative ring $R$ — even in characteristic $2$, where $2 = 0$ — the identity holds directly from the Segner–Catalan quadratic recursion $C(X) = 1 + X C(X)^2$ and the step relation $\binom{2n+2}{n+1} + 2 C_n = 4\binom{2n}{n}$:

$$
  (1 - 2X\,C(X))^2 \;=\; 1 - 4X\,C(X) + 4X^2 C(X)^2 \;=\; 1 - 4X\bigl(C(X) - X C(X)^2\bigr) \;=\; 1 - 4X.
$$

Multiplying $(1 - 4X) B(X) = 1 - 2X C(X)$ by $1 - 2X C(X)$ gives $(1 - 4X)\bigl(B(X)(1 - 2X C(X))\bigr) = 1 - 4X$, and multiplying both sides by the geometric series $\sum_{n=0}^\infty 4^n X^n = (1 - 4X)^{-1} \in R[[X]]$ cancels $1 - 4X$ without dividing any coefficient. Every planar Temperley–Lieb diagram count $C_n$ is therefore already encoded as a coefficient of the inverse fractional derivative $1 - 2X C(X)$.

**The sixth-root chord $X = 1/16$ shared by $\pi$ and $\mathrm{Vol}(4_1)$**

Evaluating Newton's arcsine series at the endpoint chord $u = 1$ ($X = u^2/4 = 1/4$) produces slow algebraic decay: its terms $\binom{2n}{n}/\bigl(4^n(2n+1)\bigr)$ behave like $n^{-3/2}/(2\sqrt{\pi})$. By contrast, on the regular ideal tetrahedron of $4_1$ whose dihedral angles are $\pi/3$ (compare [the ideal-tetrahedron law of sines](#meqou-geometry-and-mass:thm:ideal-tetrahedron-law-of-sines) and [the state-integral holomorphic-block residue identity](#thm:state-integral-residue-holomorphic-blocks)), the half-angle sine is $u = \sin(\pi/6) = 1/2$. Along this sixth-root chord, $2\sin(\pi/6) = 1$ annihilates the logarithmic boundary term $-\ln\lvert 2\sin(\pi/6)\rvert = 0$ in Lobachevsky's integral, and $X = u^2/4 = 1/16$ places the circle period $\pi$ (which governs Huygens's tautochrone period $T = 4\pi\sqrt{R_0/g}$ through Euler's beta value $\mathrm{B}(1/2, 1/2) = \pi$) and the hyperbolic figure-eight volume $\mathrm{Vol}(4_1) = 3\,\mathrm{Cl}_2(2\pi/3) = 2\,\mathrm{Cl}_2(\pi/3)$ onto consecutive odd Euler resolvents $(2\vartheta_X + 1)^{-k} B(X)$ at the same point $X = 1/16$:

$$
  \pi \;=\; 3 \sum_{n=0}^\infty \frac{(n + 1) C_n}{16^n (2n + 1)},
  \qquad
  \mathrm{Vol}(4_1) \;=\; 2 \sum_{n=0}^\infty \frac{(n + 1) C_n}{16^n (2n + 1)^2}.
$$

Each step in $n$ gains a factor of $4/16 = 1/4$, turning slow $O(N^{-1}\ln N)$ Kashaev root-of-unity asymptotics \cite{zagier2010} into an exponentially convergent rational Catalan series for the same geometric period.

**Scope**

Cycloidal isochrony and evolute self-duality are due to Huygens \cite{huygens1673}, fractional inversion of the tautochrone integral to Abel \cite{abel1823,abel1826-mechanik}, and the ideal-tetrahedron Lobachevsky formula for $\mathrm{Vol}(4_1)$ to Thurston \cite{thurston1978}. The contribution recorded here is the division-free commutative-ring bridge: identifying $(1 - 2X C(X))$ as the two-sided inverse of $B(X)$ in $R[[X]]$, extracting $C_n$ as a Laurent ballot constant term via $\mathrm{CT}_z(\vartheta_z f) = 0$, and exhibiting $\pi$ and $\mathrm{Vol}(4_1)$ as the $k = 1$ and $k = 2$ resolvents of the same kernel $B(X)$ at $X = 1/16$.

As in the rest of this geometric section, these power-series and constant-term identities do not construct a complete hyperbolic structure on $S^3 \setminus 4_1$: that is [a separate theorem](#meqou-geometry-and-mass:thm:figure-eight-complement). Nor do they resolve volume-conjecture asymptotics for general knots.
