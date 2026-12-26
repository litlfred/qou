The **:defterm[Hecke normal form]{#hecke-normal-form}** of an element $h \in H_n(R, q)$ is a representative obtained by iterated application of three rewriting rules, each oriented so that the shortlex-larger word reduces to the shortlex-smaller one:

1. Hecke relation: $\sigma_i^2 \to (q - q^{-1})\sigma_i + \mathbf{1}$.
2. Far commutativity: $\sigma_i \sigma_j \to \sigma_j \sigma_i$ for $i > j + 1$.
3. Yang--Baxter: $\sigma_{i+1} \sigma_i \sigma_{i+1} \to \sigma_i \sigma_{i+1} \sigma_i$.

These three rules alone are not confluent. Completed by the Bokut--Shiao family \cite{bokut2001}

$$
\sigma_i \sigma_{i-1} \cdots \sigma_j \sigma_i \;\to\; \sigma_{i-1} \sigma_i \sigma_{i-1} \cdots \sigma_j
\qquad (j \leq i - 1),
$$

they form a Gröbner--Shirshov basis for every $n \geq 2$ over every commutative ring ([proof](#prop:hecke-groebner-shirshov-basis)), so normal forms for the completed system are unique and their standard monomials index the [standard basis](#prop:hecke-standard-basis) $T_w$ ([non-confluence and completion](#rem:hecke-normal-form-completion)).
