**Methodology generalisation**

The same reduction applies to a closed braid $K \in B_n$ whose word factors as $\sigma_{i_1}^{k_1} \sigma_{i_2}^{k_2} \cdots$ with disjoint or commuting generator clusters. Each generator power $\sigma_i^{k}$ reduces via the recurrence $(a_k, b_k)$. We then read the resulting linear combination off the $H_n(q)$ basis. For non-disjoint clusters (e.g., the word $\sigma_1^6 \sigma_2^4 \sigma_1^{-1}$ with mixed signatures), the recurrence applies after the extra step $\sigma_i^{-1} = \sigma_i - h$ from the Hecke quadratic.

**Categorical interpretation**

This proposition provides a direct categorical-mass anchor. The formula $\mathrm{tr}_M(\sigma_1^7\sigma_2^4)(q)$ evaluates the Frobenius integral on $H_3(q)$ applied to the atomic-braid representative $\sigma_1^7\sigma_2^4$ in GB-filtration normal form ([Atomic mass as Markov trace of the Gröbner–Shirshov normal form](#meqou-standard-model:def:atomic-mass-gb-nf)); its particle reading is in [Particles](#meqou-standard-model:chap:particles-defined). The axiomatic derivation makes the construction independent of any representation-theoretic parameterisation.

The closed form is a different rational function from the polynomial of [Anti-self-reciprocity $q^{20} p(1/q) = -p(q)$ of a candidate closed-form numerator](#prop:markov-trace-antipode-polynomial-symmetry). That proposition is the polynomial identity $q^{20} p(1/q) = -p(q)$ for $p(q) = q^{20} + q^{18} + 2q^{12} - 2q^{8} - q^{2} - 1$, and makes no claim about any trace. Rationalised, the present trace is

$$
  \mathrm{tr}_M(\sigma_1^7 \sigma_2^4)(q)
   \;=\; \frac{(q^{8} + q^{4} - q^{2} + 1)(q^{14} + q^{10} - q^{8} + q^{6} - q^{4} + q^{2} - 1)}{q^{7}(q^{2}+1)^{2}},
$$

whose denominator is not $12 q^{10}$, so it is not $p(q)/(12 q^{10})$. Nor is it self- or anti-self-reciprocal: $\mathrm{tr}_M(\sigma_1^7 \sigma_2^4)(1/q) \neq \pm\, \mathrm{tr}_M(\sigma_1^7 \sigma_2^4)(q)$, as direct substitution of $1/q$ into the factored form shows. The polynomial symmetry therefore transfers to no statement about this trace. Both the Markov trace and a Plancherel-weighted trace expand as finite linear combinations of irreducible characters, with different weights ($y_\lambda$ Jones–Markov against $w_\lambda$ Plancherel), so they are different linear functionals on $H_3(q)$.

**Evaluation at $q_0$ and the comparison with measurement**

Substituting $h = q - q^{-1}$ and $z = q^{3}/(q^{2}+1)$ into the closed form and evaluating at the aether deformation parameter $q_0$ gives

$$
  \mathrm{tr}_M(\sigma_1^7 \sigma_2^4)(q_0) \;\approx\; 1.884319\,467.
$$

The closed form is an identity in $\mathbb{Q}(q)$, so the only approximation in this line is the decimal evaluation of $q_0$. The seminormal route, with Hoefsmit representations and the Markov weights $y_\lambda$ solved from the same three axioms, reproduces this value to fourteen digits; that is the precision floor of the comparison, not a bound on the agreement.

**Comparison with measurement.** This is the only point where the block meets data. Dividing the CODATA \cite{codata2022} ratio $m_p/m_e \approx 1836.15$ by the trace gives

$$
  \rho_p^{\mathrm{CODATA}}
   \;=\; \frac{m_p / m_e}{\bigl|\mathrm{tr}_M(\sigma_1^7\sigma_2^4)(q_0)\bigr|}
   \;\approx\; 974.44.
$$

$\rho_p^{\mathrm{CODATA}}$ is read off from the measured ratio. It is a calibration record, not a prediction, and nothing in the statement or the proof depends on it.
