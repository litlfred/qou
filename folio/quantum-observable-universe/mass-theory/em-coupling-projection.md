**Setup.**
The categorical structure is defined over the commutative ring

$$
  R \;=\; \mathbb{Z}\bigl[q^{\pm 1/2},\, (q - q^{-1})^{-1}\bigr].
$$

The cleared relation below lives in $R$ and survives any ring map $\iota \colon R \to k$ to a target commutative ring $k$. The coupling $\alpha_{\mathrm{EM}}$ itself lies in the fraction field $\mathrm{Frac}(R)$, since $[9]_q[10]_q$ is not a unit of $R$.

Let $(\mathbf{C}, A, \tau)$ be the Descartes universe over $R$ with :refterm[aether parameter]{#aether-parameter} $q$ and force-carrier generators $T_{2,9}$ (crossing number $c_s = 9$) and $T_{3,5}$ (crossing number $c_w = 10$). The electromagnetic fine structure constant is the $\tau$-trace of $c_{A,A}^{2}\, e_-$, the singlet idempotent $e_-$ weighted by the square of the antisymmetric braiding eigenvalue $-q^{-1/2}$, normalised by the force-carrier categorical complexity. The numerator $q^{-1}$ below uses that the singlet summand $V_-$ is a copy of the unit object, so that $\mathrm{tr}_\tau(e_-) = 1$: the volume pairing of condition 5 puts the cup–cap in the antisymmetric channel, so $e_- = \mathrm{coev}_A \circ \mathrm{ev}_A / [2]_q$ ([the singlet remark](#rem:em-spectral-singlet-unit-object)):

$$
  \alpha_{\mathrm{EM}}(q)
  = 
  \frac{q^{-1}}{[c_s]_q \cdot [c_w]_q}
  = 
  \frac{q^{-1}}{[9]_q \cdot [10]_q}
$$

where $[n]_q = (q^n - q^{-n})/(q - q^{-1})$ is the $q$-integer.

A cleared-denominator relation avoids division outside the integral Laurent subring $\mathbb{Z}[q, q^{-1}] \subset R$:

$$
  [9]_q \cdot [10]_q \cdot \alpha_{\mathrm{EM}} \;=\; q^{-1}.
$$

**Where $\alpha_{\mathrm{EM}}$ lives.** The [vacuum ring](#cor:vacuum-ring) $k$ carries the loop value $\delta$, and the [aether parameter](#def:aether-parameter) $q$ is a root of $x^2 - \delta x + 1$, so $\delta = q + q^{-1}$. The aether ring $k[q] = k[x]/(x^2 - \delta x + 1)$ has basis $1, q$, and its bar involution $q \mapsto \bar q = \delta - q = q^{-1}$ fixes $k$. The braiding eigenvalues on $A \otimes A$ are the half steps $s$ and $-s^{-1}$, with $s^2 = q$. They live one level higher, in the half-step ring $k[q][s] = k[q][x]/(x^2 - q)$: there $s$ is a unit, bar extends by $s \mapsto s^{-1}$, and the half-step loop value $\varepsilon = s + s^{-1}$ satisfies $\varepsilon^2 = \delta + 2$; it is the loop value of the half step, not $\delta$. The half step already lies in $k[q]$ when $\delta + 2$ is the square of a unit $\varepsilon$ (then $s = (q + 1)/\varepsilon$ and $\bar s = s^{-1}$), or when $\delta - 2$ is (then $s = (q - 1)/\varepsilon$ and $\bar s = -s^{-1}$). Each part of $\alpha_{\mathrm{EM}}$ sits at the lowest level where it holds. The denominator $[9]_q[10]_q$ is a Chebyshev polynomial in $\delta$, so it lies in $k$. The numerator $q^{-1}$, the square of the singlet half step $-s^{-1}$, is one step of $k[q]$. A step followed by its bar image returns to $k$, with product $1$ and sum $\delta$, but one step alone leaves $k$, since its coordinate on $q$ is $-1$. So $\alpha_{\mathrm{EM}}$ is chiral, not a scalar of the vacuum ring: when $k$ is nonzero, no $a \in k$ has $[9]_q[10]_q\,a = q^{-1}$ in $k[q]$. Only the braiding itself needs the half steps of $k[q][s]$. Each of these steps is proved in Lean over an arbitrary commutative ring $k$ (nonzero for the two non-membership statements), in `QOU.Observations.CoulombVacuumRing`, with the Chebyshev identity from `QOU.PreTranscription.T2VacuumAetherHypothesisStrata`. The earlier presentation with the half step as the root, `QOU.Observations.AetherQuadraticExtension`, needs a base ring that contains $\varepsilon$, with $\delta = \varepsilon^2 - 2$. Over such a base, the map $q \mapsto s^2$ from $k[q]$ into the ring with root $s$ commutes with bar, is injective when $\varepsilon$ is a non-zero-divisor, and reaches $s$ exactly when $\varepsilon$ is a unit (`toHalfStep` in `QOU.Observations.CoulombVacuumRing`).
