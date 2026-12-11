The Hecke quadratic relation $\sigma_1^2 = (q - q^{-1})\sigma_1 + 1$
gives $\mathrm{tr}_M(\sigma_1^2) = (q - q^{-1})\,\mathrm{tr}_M(\sigma_1) + \mathrm{tr}_M(1)$.
The Markov axioms ([Primitive Markov-trace axioms](#rem:markov-axioms-primitive))
fix $\mathrm{tr}_M(1) = 1$ and
$\mathrm{tr}_M(\sigma_1) = z := q^3/(q^2+1)$, so
$$
  \mathrm{tr}_M(\sigma_1^2)
  \;=\; (q - q^{-1}) \cdot \frac{q^3}{q^2 + 1} + 1.
$$
Simplifying the first term: $q - q^{-1} = (q^2-1)/q$, so
$$
  (q - q^{-1})\,z
  \;=\; \frac{q^2 - 1}{q} \cdot \frac{q^3}{q^2+1}
  \;=\; \frac{q^2(q^2-1)}{q^2+1}
  \;=\; \frac{q^2\,h}{[2]_q},
$$
writing $h = q - q^{-1}$ and $[2]_q = q + q^{-1} = (q^2+1)/q$. Adding $1$ over
the common denominator $q^2+1$ gives
$$
  \mathrm{tr}_M(\sigma_1^2)
  \;=\; \frac{q^2 + 1 + q^4 - q^2}{q^2+1}
  \;=\; \frac{q^4 + 1}{q^2 + 1}
  \;=\; \frac{q\,[2]_{q^2}}{[2]_q},
$$
using $q^4 + 1 = q^2 [2]_{q^2}$ and $q^2 + 1 = q\,[2]_q$. No half-integral
power of $q$ appears; the result is rational in $q$.

Why the answer is the same in every $H_n(q)$: the computation above used only
three facts, the quadratic relation for $\sigma_1$, $\mathrm{tr}_M(1) = 1$ and
$\mathrm{tr}_M(\sigma_1) = z$, and all three already live in $H_2(q)$. A Markov
trace is compatible with the inclusions $H_2(q) \subset H_3(q) \subset \cdots$,
so the trace of $\sigma_1^2$ computed in $H_n$ is the trace computed in $H_2$.
No new crossing is adjoined, so no stabilisation factor $z$ or
$z_- = z - (q - q^{-1})$ enters. The argument therefore holds for any Markov
trace with parameter $z$; it does not need the trace to be built in a
particular way, only to exist.

## Taylor expansion at $q = 1 + \varepsilon$

The low-order coefficients can be read off without any analysis. Clearing
denominators, one checks the polynomial identity
$$
  16\,(q^4 - q^2) \;=\; (q^2+1)\bigl(16\varepsilon + 24\varepsilon^2 - 4\varepsilon^4
  + 4\varepsilon^5 - 2\varepsilon^6 + \varepsilon^8 - \varepsilon^9\bigr)
  + \varepsilon^{10}(1+\varepsilon), \qquad q = 1 + \varepsilon .
$$
Since $q^2 + 1 = 2 + 2\varepsilon + \varepsilon^2$ is invertible as a power
series, dividing by it shows that $\mathrm{tr}_M(\sigma_1^2) - 1$ agrees with
$\varepsilon + \tfrac32\varepsilon^2 - \tfrac14\varepsilon^4 + \tfrac14\varepsilon^5
- \tfrac18\varepsilon^6 + \tfrac1{16}\varepsilon^8 - \tfrac1{16}\varepsilon^9$ up to
order $\varepsilon^{10}$. This gives the coefficients $-1/4$, $-1/8$, $+1/16$ of
$\varepsilon^4, \varepsilon^6, \varepsilon^8$ quoted in the statement.

For the general coefficient, split off the polynomial part by division:

$$
  \mathrm{tr}_M(\sigma_1^2) - 1
  \;=\; \frac{q^4 - q^2}{q^2+1}
  \;=\; q^2 - 2 + \frac{2}{q^2+1}.
$$

Substituting $q = 1 + \varepsilon$, the polynomial part contributes
$\varepsilon^2 + 2\varepsilon - 1$ and the rational part expands about a pair of
conjugate poles at $q = \pm i$, i.e. $\varepsilon = -1 \pm i$:

$$
  \bigl[\varepsilon^k\bigr]\,\frac{2}{q^2+1}
  \;=\; (-1)^k\,2^{(1-k)/2}\,
        \sin\!\Bigl(\tfrac{(k+1)\pi}{4}\Bigr),
        \qquad k \geq 0 .
$$

So the series is a damped oscillation of period $8$ in $k$, with radius of
convergence $\sqrt 2$, rather than a binomial series. Its coefficients:

See [Table 1](#tbl:trm-hopf-sigma1-sq-closed-form-table1-data). ∎
