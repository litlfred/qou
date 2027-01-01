Let $R$ be a commutative ring, let $q, q^{-1} \in R$ satisfy $q\,q^{-1} = 1$, and write $h := q - q^{-1}$ and $\hbar_q := 1 - q^{-1}$ ([quantum Planck constant](#def:quantum-planck-constant)). Under the [bar involution](#def:bar-involution) $q \mapsto q^{-1}$, the two-row Temperley--Lieb / Jones Markov parameter $z(q) := q^3/(q^2 + 1)$ \cite{jones1985,wenzl1988} satisfies the following cleared-denominator identities over $R$:

1. *Monomial $q^{-4}$ twist and bar-covariant normalised state.* Whereas the symmetric expression $z_{\mathrm{sym}}(s) := s/(1 + s^2)$ ($s^2 = q$) is bar-invariant ($z_{\mathrm{sym}}(s^{-1}) = z_{\mathrm{sym}}(s)$), the parameter $z(q)$ transforms with multiplicative twist and additive defect
   $$
     z(q^{-1}) \;=\; q^{-4}\,z(q) \;=\; z(q) - h.
   $$
   Factoring out the framing square $q^2$ isolates the **bar-covariant normalised state**
   $$
     \zeta_{\mathrm{cov}}(q) \;:=\; q^{-2}\,z(q) \;=\; \frac{q}{q^2 + 1} \;=\; \frac{1}{[2]_q},
   $$
   which is bar-even ($\zeta_{\mathrm{cov}}(q^{-1}) = \zeta_{\mathrm{cov}}(q)$) and yields a strictly bar-odd single-wrap eigenphase $\alpha_{\mathrm{cov}}(q) := (\zeta_{\mathrm{cov}}(q) - 1)\,h/2 = -(q^2 - q + 1)(q^2 - 1)/\bigl(2q(q^2 + 1)\bigr)$ satisfying $\alpha_{\mathrm{cov}}(q^{-1}) = -\alpha_{\mathrm{cov}}(q)$.
2. *Cumulant rung mixing under bar-odd projection and two-point difference separation.* Substituting $z(q)$ directly into $\alpha_M(q) := (z(q) - 1)\,h/2$ introduces the $z$-independent bar-even defect
   $$
     \frac{\alpha_M(q) + \alpha_M(q^{-1})}{2} \;=\; \frac{h^2}{4} \;=\; \frac{(q + 1)^2}{4}\,\hbar_q^2,
   $$
   leaving the bar-odd projection $\alpha_M^{\mathrm{odd}}(q) := \bigl(\alpha_M(q) - \alpha_M(q^{-1})\bigr)/2 = \alpha_M(q) - h^2/4 = (q^2 - 1)(q^4 - 2q^3 - 2q + 1)/\bigl(4q^2(q^2 + 1)\bigr)$, which differs from $\alpha_{\mathrm{cov}}(q)$ by $(q^2 - 1)^3/\bigl(4q^2(q^2 + 1)\bigr)$. Writing $\alpha_M = \alpha_{\mathrm{odd}} + \delta$ with $\delta = h^2/4$ shifts $-(\alpha - u_2)^2$ by $-2(\alpha_{\mathrm{odd}} - u_2)\delta - \delta^2$, injecting an $\hbar_q^3$ cross-term when paired with a linear $\hbar_q$ slope and mixing powers of $\delta$ across every binomial rung $\bigl((\alpha_{\mathrm{odd}} - u_2) + \delta\bigr)^m = \sum_{j=0}^m \binom{m}{j}(\alpha_{\mathrm{odd}} - u_2)^{m-j}\delta^j$; across two evaluation points $(p, m)$ with baseline ratios $(R_p, R_m)$ and phase factors $(C_p, C_m)$, $(R_m - C_m)C_p u_p^3 - (R_p - C_p)C_m u_m^3 = (R_m u_p^3 - R_p u_m^3)C_p + R_p u_m^3(C_p - C_m) - C_p C_m(u_p^3 - u_m^3)$.
3. *Two-row Wedderburn parameterisation and strict dominance over $z_{\mathrm{sym}}$.* On $H_3(q)$ at $z(q) = q^3/(q^2 + 1)$, the Markov weights $y_{(3)} = (q^4 + 1)/(q^2 + 1)^2$, $y_{(2,1)} = q^2/(q^2 + 1)^2$, and $y_{(1^3)} = 0$ satisfy
   $$
     y_{(2,1)}(q) = \zeta_{\mathrm{cov}}(q)^2, \qquad
     y_{(3)}(q) = 1 - 2\,\zeta_{\mathrm{cov}}(q)^2, \qquad
     y_{(3)}(q) + 2\,y_{(2,1)}(q) = 1,
   $$
   and over every strict linearly ordered commutative ring $R$, every $s > 1$ satisfies
   $$
     s^6(1 + s^2) - s(s^4 + 1) \;=\; s(s - 1)\bigl(s^6 + s^5 + 2s^4 + s^3 + s^2 + s + 1\bigr) \;>\; 0.
   $$

Thus $z(s^2) > z_{\mathrm{sym}}(s)$ throughout $s > 1$, and passing from $z_{\mathrm{sym}}$ to $z(q)$ collapses the $H_3(q)$ Markov support from three Wedderburn blocks to the two-row Temperley--Lieb quotient.
