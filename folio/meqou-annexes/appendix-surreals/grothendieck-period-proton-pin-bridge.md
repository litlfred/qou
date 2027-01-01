> *General Volume 0 foundation:* Unconditional bidirectional transcendence transfer $V \in \overline{\mathbb{Q}} \iff q_0 \in \overline{\mathbb{Q}}$, the four unconditional motivic rungs, and conditional Kummer--Bloch four-period independence are proved for any rational parameter $r \in \mathbb{Q}$ in Volume 0 ([rational volume transcendence transfer](#meqou-foundations:thm:rational-volume-transcendence-transfer)); this annex entry specialises $r = r_p$ to the proton-to-electron mass-ratio pin.

**Separating unconditional field equivalences from conditional period conjectures**

The period register in [the transcendental-period register](#rem:transcendental-accounting) classifies post-archimedean constants by Goncharov depth and motivic weight \cite{kontsevich-zagier2001,bloch2000}. When the deformation parameter $q_0$ is locked to the rational proton-to-electron mass-ratio equation through the figure-eight volume $V = \mathrm{Vol}(4_1)$, two distinct questions arise that must never be conflated: first, whether algebraicity or transcendence transfers *between* $V$ and $q_0$ unconditionally; second, whether the four Kummer–Bloch periods $(\pi, \mathrm{Vol}(4_1), G, \mathrm{Vol}(5_2))$ are themselves algebraically independent over $\mathbb{Q}$.

The transfer equivalence and four low-complexity motivic rungs hold unconditionally, whereas joint algebraic independence of hyperbolic volumes requires the Grothendieck period conjecture as an explicit hypothesis.

*Let $K$ be any field of characteristic zero containing $\mathbb{Q}$, let $r_p \in \mathbb{Q}$, let $P, Q \in \mathbb{Q}[X]$, and let $V, q_0 \in K$ with $q_0 \notin \{0, 1\}$, $P(q_0) \neq 0$, and $Q(q_0) \neq 0$ satisfy the rational proton-to-electron mass-ratio relation*

$$
  r_p \;=\; 2\,\frac{V}{(1 - q_0^{-1})^2}\,\frac{P(q_0)}{Q(q_0)} - 12,
$$

*such that the cleared polynomial $(r_p + 12)(X - 1)^2 Q(X) - 2 V X^2 P(X) \in K[X]$ is nonzero (which holds automatically whenever $r_p + 12 \neq 0$ and $Q(0) \neq 0$, or whenever $V \neq 0$ and $P(1) \neq 0$). Then:*

1. ***Unconditional bidirectional transcendence transfer.*** *Without any period or exponential conjecture,*

$$
  V \in \overline{\mathbb{Q}} \;\Longleftrightarrow\; q_0 \in \overline{\mathbb{Q}},
  \qquad\text{and equivalently}\qquad
  V \notin \overline{\mathbb{Q}} \;\Longleftrightarrow\; q_0 \notin \overline{\mathbb{Q}}.
$$

*In particular, whenever $V$ is transcendental over $\mathbb{Q}$, the locked parameter $q_0$ cannot equal any rational function $A(\zeta)/B(\zeta)$ of any root of unity $\zeta$ or any rational-angle cosine $\cos(2\pi k / N)$ ($k \in \mathbb{Z}$, $N \neq 0$).*

2. ***Unconditional Artin, prime-logarithm, pure-Tate, and formal-jet special cases.***
   - *At motivic weight $0$, the $4_1$ gluing root $\omega^2 - \omega + 1 = 0$ and squared one-loop Reidemeister torsion $\lvert\tau_{\mathrm{DG}}(4_1)\rvert^2 = 3/4$ are algebraic over $\mathbb{Q}$ of transcendence degree $0$, while the logarithms $\{\ln p_i\}$ of distinct rational primes are $\mathbb{Q}$-linearly independent (so $\ln\lvert\tau_{\mathrm{DG}}(4_1)\rvert = \frac{1}{2}\ln 3 - \ln 2 \neq 0$).*
   - *Across pure Tate periods, $5 A_0 - \pi^2 = 0$, $6\zeta(2) - \pi^2 = 0$, and $125 S_3(2\pi/5) - 4\pi^3 = 0$ collapse the generated $\mathbb{Q}$-algebra unconditionally to*

$$
  \mathbb{Q}\!\left[\pi,\, \frac{\pi^2}{5},\, \frac{\pi^2}{6},\, \frac{4\pi^3}{125}\right] \;=\; \mathbb{Q}[\pi],
  \qquad
  \mathrm{tr.deg}_{\mathbb{Q}}\,\mathbb{Q}\!\left[\pi,\, \frac{\pi^2}{5},\, \frac{\pi^2}{6},\, \frac{4\pi^3}{125}\right] \;=\; 1.
$$

   - *In the formal power-series ring $\mathbb{Q}[[X]]$, the triple $(X,\, -\ln(1 - X),\, \mathrm{Li}_2(X))$ is algebraically independent over $\mathbb{Q}$, realizing transcendence degree $2$ over $\mathbb{Q}(X)$ without analytic assumptions.*

3. ***Conditional four-period discharge.*** *Under the Grothendieck period conjecture for the four-dimensional mixed Kummer–Bloch motive with period tuple $(\pi, \mathrm{Vol}(4_1), G, \mathrm{Vol}(5_2))$, all four periods are algebraically independent over $\mathbb{Q}$ ($\mathrm{tr.deg}_{\mathbb{Q}} = 4$), each is transcendental over $\mathbb{Q}$, and part (1) forces $q_0$ to be transcendental over $\mathbb{Q}$. Analogously, Schanuel's conjecture at $n = 1$ implies the Hermite–Lindemann exclusion that $z_0$ and $\exp(z_0)$ cannot both be algebraic over $\mathbb{Q}$ when $z_0 \neq 0$.*

**Restriction of scalars in the proton-ratio polynomial**

The forward implication $q_0 \in \overline{\mathbb{Q}} \implies V \in \overline{\mathbb{Q}}$ is immediate because solving the mass-ratio relation for $V$ expresses $V$ as a $\mathbb{Q}$-rational function of $q_0$:

$$
  V \;=\; \frac{(r_p + 12)(1 - q_0^{-1})^2 Q(q_0)}{2\,P(q_0)}.
$$

For the converse $V \in \overline{\mathbb{Q}} \implies q_0 \in \overline{\mathbb{Q}}$, clearing denominators shows that $q_0$ is a root of the polynomial

$$
  \Psi(X) \;=\; (r_p + 12)(X - 1)^2 Q(X) - 2 V X^2 P(X) \;\in\; \mathbb{Q}[V][X].
$$

Because $\Psi \neq 0$ by the non-degeneracy hypothesis, $q_0$ is algebraic over the subring $\mathbb{Q}[V]$. When $V$ is algebraic over $\mathbb{Q}$, the ring $\mathbb{Q}[V]$ is module-finite and integral over $\mathbb{Q}$, so restriction of scalars carries algebraicity of $q_0$ over $\mathbb{Q}[V]$ down to algebraicity over $\mathbb{Q}$. Contraposing both directions yields $V \notin \overline{\mathbb{Q}} \iff q_0 \notin \overline{\mathbb{Q}}$, and therefore $q_0$ contributes zero additional transcendence degree above $\mathbb{Q}(V)$.

**Why formal polylogarithmic independence is unconditional while archimedean volume independence is conditional**

In $\mathbb{Q}[[X]]$, the Euler derivation $\vartheta_X = X\,\partial_X$ acts triangularly on the polylogarithm tower: $\vartheta_X\,\mathrm{Li}_2(X) = -\ln(1 - X)$ and $(1 - X)\,\vartheta_X\bigl(-\ln(1 - X)\bigr) = X$. Differential-algebraic induction on the highest degree in $\mathrm{Li}_2(X)$ and $-\ln(1 - X)$ eliminates any hypothetical polynomial relation in $\mathbb{Q}[X, -\ln(1 - X), \mathrm{Li}_2(X)]$ step by step. Specializing $X$ to an algebraic point such as $\zeta_6$ destroys the derivation $\vartheta_X$: only the motivic Galois action survives \cite{zagier1986,bloch2000}. At weight $2$, Borel's rank formula gives rank $0$ on $\mathbb{Q}(\sqrt{5})$ (explaining the pure Tate collapse $A_0 = \pi^2/5$) and rank $1$ on each of $\mathbb{Q}(\sqrt{-3})$, $\mathbb{Q}(i)$, and the discriminant-$-23$ cubic field of $5_2$, matching the four-dimensional Kummer–Bloch tuple $(\pi, \mathrm{Vol}(4_1), G, \mathrm{Vol}(5_2))$.

**Scope**

The motivic period conjecture is Grothendieck's, formulated in elementary period-algebra terms by Kontsevich and Zagier \cite{kontsevich-zagier2001}, while the Bloch–Wigner dilogarithm regulator on hyperbolic $3$-manifolds is due to Thurston, Zagier, and Bloch \cite{thurston1978,zagier1986,bloch2000}. What is proved unconditionally here is the field-theoretic equivalence $V \notin \overline{\mathbb{Q}} \iff q_0 \notin \overline{\mathbb{Q}}$, the cyclotomic and rational-cosine exclusions given transcendental $V$, the prime-logarithm $\mathbb{Q}$-linear independence, the pure Tate collapse to $\mathbb{Q}[\pi]$, and the formal-jet algebraic independence of $(X, -\ln(1-X), \mathrm{Li}_2(X))$.

Transcendence of the archimedean numbers $\mathrm{Vol}(4_1)$, $G$, and $\mathrm{Vol}(5_2)$ over $\mathbb{Q}$ is not unconditional in the mathematical literature; every statement concluding $q_0 \notin \overline{\mathbb{Q}}$ at the archimedean real value of $\mathrm{Vol}(4_1)$ carries the Grothendieck period conjecture as an explicit antecedent.
