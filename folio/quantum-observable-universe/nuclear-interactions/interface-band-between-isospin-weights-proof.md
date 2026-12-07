The admissible interface scalars fill the interval $[z - h,\, z]$, and the two isospin weights $\mu_\pm$ of [the isospin ordering](#prop:isospin-singlet-binds-more) are two points on the same line. The proposition says the interval lies strictly between the points. Each of the two reduced inequalities controls one end: the upper one puts $\mu_+$ above the ceiling $z$, and the lower one puts $\mu_-$ below the floor $z - h$. Once both ends are placed, every point of the interval is trapped between them.

Throughout, $q > 0$, so the common denominator $q + q^{-1}$ of $\mu_\pm$ is positive, and dividing an inequality by it preserves the direction.

**The ceiling.** Since $\mu_+ = (z + q^{-1})/(q + q^{-1})$, the inequality $z < \mu_+$ is equivalent, after multiplying by $q + q^{-1} > 0$, to $z\,(q + q^{-1}) < z + q^{-1}$, which is the second hypothesis. For an admissible $\mu = z + d$ with $d \leq 0$ we have $\mu \leq z$, hence $\mu < \mu_+$.

**The floor.** Since $\mu_- = (q - z)/(q + q^{-1})$, the inequality $\mu_- < z - h$ is equivalent to $q - z < (z - h)(q + q^{-1})$, which is the first hypothesis. For $d \geq -h$ we have $\mu = z + d \geq z - h$, hence $\mu_- < \mu$.

Together, $\mu_- < \mu < \mu_+$ for every admissible $\mu$.

**The two hypotheses at the Markov parameter.** At $z = q^3/(q^2+1)$ both reduced inequalities become polynomial conditions on $q$ alone. For the floor, $q - z = q/(q^2+1)$ and $z - h = 1/\bigl(q(q^2+1)\bigr)$, so $(z - h)(q + q^{-1}) = q^{-2}$ and the condition reads $q/(q^2+1) < q^{-2}$, that is

$$
  q^3 < q^2 + 1 .
$$

For the ceiling, $z\,(q + q^{-1}) = q^2$ and $z + q^{-1} = (q^4 + q^2 + 1)/\bigl(q(q^2+1)\bigr)$, so the condition reads $q^3(q^2+1) < q^4 + q^2 + 1$, that is

$$
  q^5 - q^4 + q^3 - q^2 - 1 < 0 .
$$

Each left-hand side is negative at $q = 1$ and increasing for $q \geq 1$, so each condition holds on an interval $1 \le q < q_*$ ending at the unique root $q_* > 1$ of the polynomial; the floor condition gives $q_* \approx 1.4656$ and the ceiling condition $q_* \approx 1.2499$. On the range $1 \leq q < 1.2499$ both hypotheses hold and the band lies strictly between the two isospin weights.
