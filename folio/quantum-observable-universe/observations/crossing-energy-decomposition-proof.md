**Proof.** Every statement follows from one observation about a single
crossing. Writing $q = e^\lambda$, the two crossing weights are
$+q = \cosh\lambda + \sinh\lambda$ and $-q^{-1} = -\cosh\lambda + \sinh\lambda$:
the $\cosh$ part carries the sign of the crossing and the $\sinh$ part does
not. Summing over crossings then counts signed crossings in the first channel
and all crossings in the second, and the mirror, which flips every sign, acts
only on the first.

The identities $q = \cosh\lambda + \sinh\lambda$ and
$q^{-1} = \cosh\lambda - \sinh\lambda$ are the definitions of $\cosh$ and
$\sinh$ at $\lambda = \ln q$, which is defined because $q > 0$.

(1) A composite with $p$ positive and $m$ negative crossings has crossing
energy $pq - mq^{-1} = p(\cosh\lambda + \sinh\lambda) + m(-\cosh\lambda + \sinh\lambda)
= (p - m)\cosh\lambda + (p + m)\sinh\lambda$. The two terms are
$E_{\mathrm{sym}}$ and $E_{\mathrm{asym}}$, and their sum is
$\mathfrak{E}_{\mathrm{cross}}$.

(2) The mirror reverses every crossing, so $\mathfrak{H}^\sigma$ has $m$
positive and $p$ negative crossings. Substituting into (1),
$E_{\mathrm{sym}}(\mathfrak{H}^\sigma) = (m - p)\cosh\lambda = -E_{\mathrm{sym}}(\mathfrak{H})$
and $E_{\mathrm{asym}}(\mathfrak{H}^\sigma) = (m + p)\sinh\lambda = E_{\mathrm{asym}}(\mathfrak{H})$.

(3) Adding the two decompositions from (1) and using (2), the symmetric parts
cancel and the antisymmetric parts double:
$\mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}) + \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}^\sigma) = 2E_{\mathrm{asym}}(\mathfrak{H})$.

(4) If $p \neq m$ then $E_{\mathrm{sym}} \neq 0$, since $\cosh\lambda \geq 1$,
and the ratio is
$(p + m)\sinh\lambda / ((p - m)\cosh\lambda) = \frac{p+m}{p-m}\tanh\lambda$.
For a positive closure, $m = 0$ and $p \geq 1$, the factor is $1$ and the ratio
is $\tanh(\ln q)$ for every $p$.

The bridge formulas after the statement follow in the same way:
$q^{\pm n} = \cosh(n\lambda) \pm \sinh(n\lambda)$, so
$q^n - q^{-n} = 2\sinh(n\lambda)$, and dividing by the case $n = 1$ gives
$[n]_q = \sinh(n\lambda)/\sinh\lambda$, which needs $\sinh\lambda \neq 0$, that
is $q \neq 1$. The physical names of the two channels are a reading, not part
of the proof. $\square$
