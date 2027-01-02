The idea is that every further factor moves the product in the same direction, so the limit lies strictly beyond every stage.

**Part 1.** Since $q^j \geq q > z$ for $j \geq 1$, every factor $1 - q^{-j}z$ is positive. So every $\Phi_q^{[\leq K]}(z)$ is positive. The series $\sum_j \lvert z \rvert q^{-j}$ is geometric and converges, hence $\sum_j \log(1 - q^{-j}z)$ converges, and the product has a limit.

Let $z > 0$. Then $0 < 1 - q^{-j}z < 1$, so each factor $(1 - q^{-j}z)^{-1}$ is greater than $1$ and the sequence $\Phi_q^{[\leq K]}(z)$ increases strictly. An increasing sequence stays below its limit, so

$$
  \Phi_q^{[\leq K]}(z) \;<\; \Phi_q^{[\leq K+1]}(z) \;\leq\; \Phi_q(z) .
$$

Let $z < 0$. Then each factor $(1 - q^{-j}z)^{-1}$ is less than $1$, the sequence decreases strictly, and the same inequalities hold with the signs reversed. In both cases $\Phi_q(z) \neq \Phi_q^{[\leq K]}(z)$.

**Part 2.** By linearity the two sides are $\Phi_q(z)\,\tau(x)$ and $\Phi_q^{[\leq K]}(z)\,\tau(x)$. Their difference is $\bigl(\Phi_q(z) - \Phi_q^{[\leq K]}(z)\bigr)\tau(x)$, a product of two nonzero numbers. $\square$
