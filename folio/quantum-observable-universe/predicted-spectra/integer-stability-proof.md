The idea is the picture of a parabola. A strictly convex quadratic in $p$ is symmetric about its vertex and increases with the distance from it, so among any set of admissible values the minimiser is the value closest to the vertex. On the integers $\{0, 1, \ldots, A\}$ the closest values to a real number are its floor and its ceiling. Everything else is bookkeeping: checking that the energy has the stated quadratic form, that it is strictly convex, and that the vertex lies in the admissible range. Throughout, $A \ge 1$ and the coefficients $a_C, a_A$ of [beta stability](#prop:beta-stability) are positive, which holds for $q > 1$ since $q - q^{-1}$, every $[n]_q$ and the electron mass scale are positive there.

*The quadratic form.* Expanding the $p$-dependent part of the energy,

$$
  \frac{a_C\, p^2}{A^{1/3}} + \frac{a_A (A - 2p)^2}{A}
  \;=\; \Bigl(\frac{a_C}{A^{1/3}} + \frac{4a_A}{A}\Bigr) p^2 - 4a_A\, p + a_A A ,
$$

so $E(p, A) = \alpha(A)\,p^2 - \gamma\,p + \delta(A)$ with $\alpha(A)$ and $\gamma = 4a_A$ as stated and $a_A A$ absorbed into $\delta(A)$. Both summands of $\alpha(A)$ are positive, so $\alpha(A) > 0$ and $E$ is strictly convex in $p$.

*The vertex.* Completing the square,

$$
  E(p, A) \;=\; \alpha(A)\,\bigl(p - p^*(A)\bigr)^2 + \Bigl(\delta(A) - \frac{\gamma^2}{4\alpha(A)}\Bigr),
  \qquad p^*(A) = \frac{\gamma}{2\alpha(A)} .
$$

Substituting $\gamma$ and $\alpha(A)$ and multiplying numerator and denominator by $A/(2a_A)$,

$$
  p^*(A) \;=\; \frac{4a_A}{2\bigl(a_C A^{-1/3} + 4a_A A^{-1}\bigr)} \;=\; \frac{A}{2 + \dfrac{a_C}{2a_A} A^{2/3}} ,
$$

which is the beta-stability line. Its denominator exceeds $2$, so $0 < p^*(A) < A/2$, and the vertex lies inside $[0, A]$.

*The integer minimiser.* The completed square shows that $E(p, A)$ depends on $p$ through $(p - p^*)^2$ alone, and is strictly increasing in $\lvert p - p^* \rvert$ because $\alpha(A) > 0$. Minimising $E$ over $\{0, 1, \ldots, A\}$ is therefore the same as minimising the distance $\lvert p - p^*(A) \rvert$ over those integers. For an integer $p \le \lfloor p^* \rfloor$ the distance is at least $p^* - \lfloor p^* \rfloor$, and for an integer $p \ge \lceil p^* \rceil$ it is at least $\lceil p^* \rceil - p^*$. Both $\lfloor p^* \rfloor$ and $\lceil p^* \rceil$ lie in $\{0, \ldots, A\}$ because $0 < p^* < A$, so the minimum distance, and hence the minimum energy, is attained at one of them. If $p^*$ is an integer the two coincide; if $p^*$ is exactly a half-integer, both are minimisers.

The argument uses the order on $\mathbb{R}$ twice, in the positivity of $\alpha(A)$ and in comparing distances, which is why the statement places it in the archimedean specialisation. The quadratic form of the energy is taken from [beta stability](#prop:beta-stability), where the coefficient assignments carry their own status; the convexity argument uses the positivity of $a_C$ and $a_A$ and nothing else about how they are assigned. $\square$
