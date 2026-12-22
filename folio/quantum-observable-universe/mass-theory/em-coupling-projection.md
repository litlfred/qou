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

**Where $\alpha_{\mathrm{EM}}$ lives.** Write $s$ for the half-step, with $s^2 = q$, so that the braiding eigenvalues on $A \otimes A$ are $s$ and $-s^{-1}$ and $s$ is a root of $x^2 - \delta x + 1$ with $\delta = s + s^{-1}$ in the [vacuum ring](#cor:vacuum-ring) $k$. The [aether ring](#def:aether-parameter) $k_s = k[s]/(s^2 - \delta s + 1)$ is a quadratic extension of $k$ with basis $1, s$, and when $\delta$ is a non-zero-divisor of $k$, $k$ is exactly the part fixed by the bar involution $s \mapsto \bar s = \delta - s$. A step $s^{-1}$ followed by its bar image returns to $k$, with product $1$ and sum $\delta$. So $\bar s = s^{-1}$, and one step alone leaves $k$, since its coordinate on $s$ is $-1$. Two steps in the same direction do not return either: $s^{-2} = \delta^2 - 1 - \delta s$, whose coordinate on $s$ is $-\delta \neq 0$. The denominator $[9]_q[10]_q$ is bar-invariant, so it lies in $k$. The numerator $q^{-1} = s^{-2}$ is two steps in the same direction. So $\alpha_{\mathrm{EM}}$ is a quotient of a chiral element of the aether ring by a scalar of the vacuum ring, and is not itself a scalar of the vacuum ring. Precisely: in any commutative ring into which $k_s$ embeds, such as its total ring of fractions, an element $\alpha$ with $[9]_q[10]_q\,\alpha = q^{-1}$ is not the image of an element of $k$, because otherwise $q^{-1}$ would lie in $k$. Each of these steps holds over every nonzero commutative ring $k$ in which $\delta$ is a non-zero-divisor.
