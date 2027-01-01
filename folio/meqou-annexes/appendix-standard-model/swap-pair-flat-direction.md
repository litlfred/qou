*Volume 0 core:* The ring-theoretic and combinatorial statement below is proved in full particle-free generality in [the exchange-symmetric degree-two elimination identities](#meqou-foundations:prop:swap-symmetric-quartic-flat-direction); this block records its Standard Model specialisation.

Let $R$ be a commutative ring, let $\lambda, v, y \in R$, and let $a$ and $b$ stand for the squared lengths $|H_L|^2$ and $|H_R|^2$ of two doublets. Put
$$
2V(a, b) = -2\lambda v\,(a + b) + \lambda\,(a + b)^2 + 2y\,ab .
$$

1. **Exchange.** $V(a, b) = V(b, a)$.
2. **Slope in $b$.** With $g = \lambda(b - v) + (\lambda + y)\,a$, $\;2V(a, b + d) = 2V(a, b) + 2d\,g + \lambda d^2$ for all $d \in R$. So $g$ is the derivative of $V$ in $b$.
3. **Eliminating $b$.** Where $g = 0$,
   $$
   2\lambda V(a, b) = -\lambda^2 v^2 + y\,\bigl(2\lambda v\,a - (2\lambda + y)\,a^2\bigr).
   $$
4. **Both terms carry $y$.** If $2\lambda v$ is not a zero divisor and the coefficient $2\lambda v\,y$ of $a$ vanishes, then the coefficient $-y(2\lambda + y)$ of $a^2$ vanishes too.

Over the real numbers this $V$ is, up to a constant, the general symmetric potential of degree two in $a$ and $b$ with $\lambda \neq 0$. The two isospins allow no other invariants: each acts on its own doublet only, and a doublet has only its length as an invariant. Take $\lambda > 0$ and $v > 0$, and let $H_R$ condense at $b = v$. Item 3 gives the potential of $H_L$ below that energy: its mass term is $y v\,a$ and its self-coupling is $-y\,(1 + y/2\lambda)$. A light $H_L$ needs $y$ to be small, and then its self-coupling is small as well. So at the energy where $H_R$ condenses, the self-coupling of a light doublet vanishes, up to the size of its own mass term.

This is the argument of Hall and Harigaya \cite{hall-harigaya2018}. It is a statement at tree level, about the coefficients of the potential. At this level the lowest point has $H_L = 0$ when $y > 0$, and $|H_L| = |H_R|$ when $-2\lambda < y < 0$. So a small nonzero length of $H_L$ needs quantum corrections. The exchange symmetry is assumed. The gauge group of the left--right stage does not supply it. An $\mathrm{SO}(10)$ gauge symmetry can, by [the conjugate exchange](#prop:higgs-pair-on-strand-sets), if its breaking leaves that element intact, as [the colour-free projector](#prop:colour-free-projector) does.
