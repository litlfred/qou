> *General Volume 0 foundation:* The model-independent statement holds in general as [#meqou-foundations:prop:two-row-markov-bar-covariant-cumulant-mixing](#meqou-foundations:prop:two-row-markov-bar-covariant-cumulant-mixing); here we record its Standard Model nuclear-sector specialisation.

Let $R$ be a commutative ring, let $q, q^{-1} \in R$ satisfy $q\,q^{-1} = 1$, and write $h := q - q^{-1}$ and $\hbar_q := 1 - q^{-1}$ ([quantum Planck constant](#meqou-foundations:def:quantum-planck-constant)). Under the :refterm[bar involution]{#meqou-foundations:bar-involution} $q \mapsto q^{-1}$, the two-row Temperley--Lieb / Jones Markov parameter $z(q) := q^3/(q^2 + 1)$ ([$\mathfrak{Q}_\beta$ cos-resummation](#prop:q-beta-cos-resummation)), in the normalisation of this paper (cf. \cite{jones1985} and \cite[§3]{wenzl1988}), satisfies the following cleared-denominator identities over $R$:

1. *Monomial $q^{-4}$ twist and bar-covariant normalized state.* Whereas the symmetric expression $z_{\mathrm{sym}}(s) := s/(1 + s^2)$ ($s^2 = q$) is bar-invariant ($z_{\mathrm{sym}}(s^{-1}) = z_{\mathrm{sym}}(s)$), the parameter $z(q)$ transforms with the multiplicative twist and additive defect
   $$
   z(q^{-1}) = q^{-4}\,z(q) = z(q) - h.
   $$
   Factoring out the framing square $q^2$ isolates the **bar-covariant normalized state**
   $$
   \zeta_{\mathrm{cov}}(q) \;:=\; q^{-2}\,z(q) \;=\; \frac{q}{q^2 + 1} \;=\; \frac{1}{[2]_q},
   $$
   which is bar-even ($\zeta_{\mathrm{cov}}(q^{-1}) = \zeta_{\mathrm{cov}}(q)$) and yields a strictly bar-odd single-wrap eigenphase $\alpha_{\mathrm{cov}}(q) := (\zeta_{\mathrm{cov}}(q) - 1)\,h/2 = -(q^2 - q + 1)(q^2 - 1)/\bigl(2q(q^2 + 1)\bigr)$ satisfying $\alpha_{\mathrm{cov}}(q^{-1}) = -\alpha_{\mathrm{cov}}(q)$.
2. *Cumulant rung mixing under bar-odd projection and anchor-swing separation.* Substituting $z(q)$ directly into $\alpha_M(q) := (z(q) - 1)\,h/2$ introduces the $z$-independent bar-even defect
   $$
   \frac{\alpha_M(q) + \alpha_M(q^{-1})}{2} = \frac{h^2}{4} = \frac{(q + 1)^2}{4}\,\hbar_q^2,
   $$
   leaving the bar-odd projection $\alpha_M^{\mathrm{odd}}(q) := \bigl(\alpha_M(q) - \alpha_M(q^{-1})\bigr)/2 = \alpha_M(q) - h^2/4 = (q^2 - 1)(q^4 - 2q^3 - 2q + 1)/\bigl(4q^2(q^2 + 1)\bigr)$, which differs from $\alpha_{\mathrm{cov}}(q)$ by $(q^2 - 1)^3/\bigl(4q^2(q^2 + 1)\bigr)$. Writing $\alpha_M = \alpha_{\mathrm{odd}} + \delta$ with $\delta = h^2/4$ shifts the quadratic phase cumulant $-\bigl(\alpha - u_2\bigr)^2$ by $-2(\alpha_{\mathrm{odd}} - u_2)\delta - \delta^2$; pairing the leading bar-odd slope $-(q + 1)\hbar_q/4$ with $\delta = (q + 1)^2\hbar_q^2/4$ injects an explicit $\hbar_q^3$ cross-term of lower $\hbar_q$-degree than the quadratic Kashiwara rung $b^2\hbar_q^4$, while every higher power $\bigl((\alpha_{\mathrm{odd}} - u_2) + \delta\bigr)^m = \sum_{j=0}^m \binom{m}{j}(\alpha_{\mathrm{odd}} - u_2)^{m-j}\delta^j$ mixes powers of $\delta$ across all cumulant rungs. Across two aether pins $(p, m)$ with baseline ratios $(R_p, R_m)$ and phase factors $(C_p, C_m)$, the cleared cubic-rung difference decomposes as $(R_m - C_m)C_p u_p^3 - (R_p - C_p)C_m u_m^3 = (R_m u_p^3 - R_p u_m^3)C_p + R_p u_m^3(C_p - C_m) - C_p C_m(u_p^3 - u_m^3)$, isolating the $z$-independent baseline swing $(R_m u_p^3 - R_p u_m^3)C_p$.
3. *Two-row Wedderburn parameterisation and rank separation.* On $H_3(q)$ at $z(q) = q^3/(q^2 + 1)$, the three Markov weights $y_{(3)} = (q^4 + 1)/(q^2 + 1)^2$, $y_{(2,1)} = q^2/(q^2 + 1)^2$, and $y_{(1^3)} = 0$ satisfy
   $$
   y_{(2,1)}(q) = \zeta_{\mathrm{cov}}(q)^2, \qquad
   y_{(3)}(q) = 1 - 2\,\zeta_{\mathrm{cov}}(q)^2, \qquad
   y_{(3)}(q) + 2\,y_{(2,1)}(q) = 1,
   $$
   so both surviving weights are bar-even polynomials in $\zeta_{\mathrm{cov}}(q)$. Over any strict ordered commutative ring $R$, every $s > 1$ satisfies
   $$
   s^6(1 + s^2) - s(s^4 + 1) = s(s - 1)\bigl(s^6 + s^5 + 2s^4 + s^3 + s^2 + s + 1\bigr) > 0,
   $$
   so $z(s^2) > z_{\mathrm{sym}}(s)$ throughout $s > 1$ and passing from $z_{\mathrm{sym}}$ to $z(q)$ collapses the $H_3(q)$ Markov support from three Wedderburn blocks to the two-row Temperley--Lieb quotient.
