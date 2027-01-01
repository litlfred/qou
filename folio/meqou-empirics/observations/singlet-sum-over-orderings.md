*Let $R$ be a commutative ring with a unit $q$, and let $H$ be the Hecke algebra on three strands: it is free over $R$ on $1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0$, with $\sigma_i^2 = (q - q^{-1})\,\sigma_i + 1$ and $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$. Let $S = \sum_{w \in S_3} (-q)^{-\ell(w)}\,\sigma_w$ be the [colour singlet](#meqou-standard-model:prop:three-scalings-of-the-singlet) with coefficient $1$ on the identity braid, so $S^2 = c\,S$ with $c = [3]_q!/q^3$. Let $u \in R$.*

1. *Suppose that $u\,S = 1 + \sum_{i=1}^{5} a_i\,\beta_i$, where $1, \beta_1, \dots, \beta_5$ are linearly independent products of the crossings $\sigma_0^{\pm 1}, \sigma_1^{\pm 1}$ and $a_i \in R$. Then $\theta(u) = u$ for every ring homomorphism $\theta : R \to R$ with $\theta(q) = -q$. If there is such a $\theta$ and $u = q^n$ with $n$ odd, then $2 = 0$ in $R$.*
2. *Let $q \neq q^{-1}$. Let $a$ be $\sigma_0$ or $\sigma_0^{-1}$, let $b$ be $\sigma_1$ or $\sigma_1^{-1}$, and suppose that $aba = bab$. Let $x, y \in R$ be such that $\sigma_0$ and $\sigma_1$ act by $-q^{-1}$ on*
$$
  T = 1 + x\,a + y\,b + xy\,(ab + ba) + xyx\,aba .
$$
*Then either both crossings are positive, $x = y = -q^{-1}$ and $T = S$, or both are negative, $x = y = -q$ and $T = q^6 S$.*
3. *With $x = -q^{-1}$, the factor of one positive crossing on $S$, we have $c = 1 + 2x^2 + 2x^4 + x^6 = \sum_{w \in S_3} x^{2\ell(w)}$.*

**What this says about the proton's normaliser.** The scaling $u\,S$ closes to $u\,c$, so the normaliser $q^k\,[3]_q!$ has $u = q^{k+3}$. Take $R = \mathbb{Z}[q, q^{-1}]$, which has the map $\theta$.

- Take a sum over braids that lift the six permutations of the three strands, with the empty braid counted once. By item 1 it never has $k = 0$. The signs of the crossings and the weights of the other five braids do not matter. This uses no mass relation. The [mass relations](#prop:normaliser-power-from-mass-relations) exclude $k = 0$ by measured inequalities.
- By item 2, if the weight is also a product over crossings, then $k = -3$ with positive crossings and $k = 3$ with negative ones.
- By item 3, the normaliser and the [Planck constant](#meqou-foundations:def:quantum-planck-constant) $\hbar_q = 1 - q^{-1} = 1 + x$ are functions of the one number $x$. For a negative crossing $x$ is replaced by $-q$, which gives $1 - q$ and the power $k = 3$. If both are read from the same crossing, the choice between the two powers is the [choice of root](#prop:normaliser-at-the-two-roots).

**What is still chosen.** Two assumptions remain, and neither is derived here. First, the colour weight of the proton is the sum over the six permutations, not their average $c^{-1}S$, which the [labelled mass trace](#meqou-standard-model:def:labelled-mass-trace) uses. Second, $\hbar_q$ is read from the same crossing as that sum. The volume form of $W$ does not replace the first assumption: it fixes $S$ only up to a unit.
