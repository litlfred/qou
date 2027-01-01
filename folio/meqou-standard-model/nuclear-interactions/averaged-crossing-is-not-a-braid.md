*Let $R$ be a totally ordered commutative ring in which products of positive elements are positive and $2$ is a unit, $q \in R$ a positive unit with $q \ne 1$, and $n \ge 2$. Let $H_n(q)$ be the Hecke algebra over $R$ with the generators $\sigma_i$, $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$, and put*
$$
  m_i = \tfrac12\bigl(\sigma_i + \sigma_i^{-1}\bigr) = \sigma_i - \tfrac12(q - q^{-1}) .
$$

*(a) No $m_i$ is the image of a braid under $B_n \to H_n(q)$.*

*(b) No product of factors $\sigma_i^{\pm1}$ and $m_i$ that contains at least one factor $m_i$ is the image of a braid.*

The element $m_i$ is [the typed crossing](#def:typed-crossing-operator) of an up quark with a down quark. The crossing of two up quarks is $\sigma_i$ and the crossing of two down quarks is $\sigma_i - (q - q^{-1}) = \sigma_i^{-1}$, so these two are braids.

*Reading.* The three typed crossings of a nucleon contain two pairs of an up and a down quark. So a product of braid generators with these three crossings has two factors $m_i$, and by (b) it is not the image of a braid if $q$ is positive and not $1$. It is a linear combination of four braids, with the coefficients $\tfrac14$. Its Markov trace is the mean of four link invariants, up to their framing factors, and nothing here makes it the invariant of one link. A statement about the link of a nucleon has to say which of the four braids it means, or it has to be linear.

> **Scope.** The result is about the elements of the Hecke algebra. It does not exclude that such an element and a braid have the same trace. At $q = 1$ the statement is false, because there $\sigma_i = \sigma_i^{-1} = m_i$.
