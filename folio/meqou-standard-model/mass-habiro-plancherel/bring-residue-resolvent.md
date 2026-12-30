For $n \ge 1$ the **:defterm[Bring resolvent]{#bring-resolvent}** is the rational function

$$
  F_n(q) = \frac{1}{1 - h_q \cdot q^n}, \qquad h_q = q - q^{-1},
$$

defined over any commutative ring in which $1 - h_q q^n$ is a unit; over a field this says $h_q q^n \ne 1$. Over the aether ring, with $\delta = q + q^{-1}$ and $u_n(\delta) = (q^n - q^{-n})/(q - q^{-1})$, the product of $1 - h_q q^n$ with its image under $q \mapsto q^{-1}$ is $1 - (\delta^2 - 4)(1 + u_n(\delta))$, so $F_n$ exists exactly when this element of the vacuum ring is a unit. It is the one closed form shared by the specialisations of the $\alpha_{\text{shift}}$ chain, with $n = \alpha_{\text{shift}}(p, k)$ for the torus knot $T(p, k)$.

No residue on :refterm[Bring's surface]{#meqou-foundations:brings-surface} is claimed (former named choice :refterm[N70]{#meqou-foundations:named-choice-n70}). Neither the Schwarz integral on Bring's surface nor a pole of $\sigma$ is constructed, and every value is the residue of some differential at a simple pole, so calling $F_n$ a residue has content only once a differential is given. The value also depends on the braid and not only on the knot: $T(k+d, k)$ and $T(k, k+d)$ are the same torus knot, and their resolvents agree exactly when $h_q(q^d - 1) = 0$.

The open math and the downstream consequence are collected in
[the Bring-residue resolvent context](#rem:bring-residue-resolvent-context).
