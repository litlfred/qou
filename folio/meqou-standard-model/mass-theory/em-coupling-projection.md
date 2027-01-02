**Setup.**
The categorical structure is defined over the commutative ring

$$
  R \;=\; \mathbb{Z}\bigl[s^{\pm 1},\, (q - q^{-1})^{-1}\bigr], \qquad s^2 = q.
$$

Both sides of the cleared relation below lie in $R$. Under a ring map $\iota \colon R \to k$ to a commutative ring $k$ it becomes the equation $\iota([9]_q[10]_q)\,a = \iota(q^{-1})$ for the coupling $a \in k$, which has exactly one solution whenever $\iota([9]_q[10]_q)$ is a unit of $k$. The coupling $\alpha_{\mathrm{EM}}$ itself lies in the fraction field $\mathrm{Frac}(R)$, since $[9]_q[10]_q$ is not a unit of $R$.

Let $(\mathbf{C}, A, \tau)$ be the Descartes universe over $R$ with :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$. Let $T_{2,9}$ (crossing number $c_s = 9$) and $T_{3,5}$ (crossing number $c_w = 10$) be [the two torus knots of genus $4$](#meqou-geometry-and-mass:prop:torus-knot-generators). That the two torus knots of genus $4$ set the electromagnetic coupling is an assumption. The electromagnetic fine structure constant is taken to be $q^{-1}$ divided by the product of the $q$-integers of these two crossing numbers. The numerator $q^{-1}$ is an assumption too; it is not derived from the braiding:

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

**What is assumed.** Given $q$, the numerator $q^{-1}$ and the integers $9$ and $10$, the cleared relation fixes $\alpha_{\mathrm{EM}}$ whenever $[9]_q[10]_q$ is invertible. The axioms produce neither the numerator nor the two integers; all three are chosen. The numerator would be the square of the crossing on the singlet if the crossing had the values $s$ and $-s^{-1}$ and the singlet were a copy of $\emptystrand$ through the volume pairing. These two rules cannot both hold. Write the crossing as $a\,\mathrm{id} + b\,P$, where $P$ is the cup after the cap. Sliding a strand past the cap gives $ab = 1$, and the loop is $-(a^2 + a^{-2})$. So the crossing is $a$ on the symmetric part and $-a^{-3}$ on the singlet. The values $s$ and $-s^{-1}$ then need $s^2 = 1$, that is $q = 1$ ([the singlet remark](#meqou-geometry-and-mass:rem:two-strand-singlet-unit-trace)). If the sliding rule is kept and $q$ is the [aether deformation parameter](#meqou-foundations:def:aether-parameter), the square of the crossing on the singlet is $q^{-3}$, for the scale $r^2 q = 1$ at which the determinant is trivial. The same quotient then gives $1/\alpha_{\mathrm{EM}} = q^{3}\,[9]_q\,[10]_q$, which is $168.57$ at $q_0$. The value $q\,[9]_q\,[10]_q$ is kept here as a chosen form, not a derived one.

**Where $\alpha_{\mathrm{EM}}$ lives.** The [vacuum ring](#meqou-foundations:cor:vacuum-ring) $k$ carries the loop value $\delta$, and the [aether deformation parameter](#meqou-foundations:def:aether-parameter) $q$ is a root of $x^2 - \delta x + 1$, so $\delta = q + q^{-1}$. The aether ring $k[q] = k[x]/(x^2 - \delta x + 1)$ has basis $1, q$, and its bar involution $q \mapsto \bar q = \delta - q = q^{-1}$ fixes $k$. The half steps $s$ and $-s^{-1}$, with $s^2 = q$, live one level higher, in the half-step ring $k[q][s] = k[q][x]/(x^2 - q)$: there $s$ is a unit, bar extends by $s \mapsto s^{-1}$, and the half-step loop value $\varepsilon = s + s^{-1}$ satisfies $\varepsilon^2 = \delta + 2$; it is the loop value of the half step, not $\delta$. The half step already lies in $k[q]$ when $\delta + 2$ is the square of a unit $\varepsilon$ (then $s = (q + 1)/\varepsilon$ and $\bar s = s^{-1}$), or when $\delta - 2$ is (then $s = (q - 1)/\varepsilon$ and $\bar s = -s^{-1}$). Each part of $\alpha_{\mathrm{EM}}$ sits at the lowest level where it holds. The denominator $[9]_q[10]_q$ is a Chebyshev polynomial in $\delta$, so it lies in $k$. The numerator $q^{-1}$, the square of the half step $-s^{-1}$, is one step of $k[q]$. A step followed by its bar image returns to $k$, with product $1$ and sum $\delta$, but one step alone leaves $k$, since its coordinate on $q$ is $-1$. So $\alpha_{\mathrm{EM}}$ is chiral, not a scalar of the vacuum ring: when $k$ is nonzero, no $a \in k$ has $[9]_q[10]_q\,a = q^{-1}$ in $k[q]$. Only the half steps themselves need $k[q][s]$. Each of these steps holds over an arbitrary commutative ring $k$ (nonzero for the two non-membership statements). A presentation with the half step as the root needs a base ring that contains $\varepsilon$, with $\delta = \varepsilon^2 - 2$. Over such a base, the map $q \mapsto s^2$ from $k[q]$ into the ring with root $s$ commutes with bar, is injective when $\varepsilon$ is a non-zero-divisor, and reaches $s$ exactly when $\varepsilon$ is a unit.
