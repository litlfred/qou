*Let $K$ be a commutative ring in which $q$ and $q^2 + 1$ are units (so $q + q^{-1} = q^{-1}(q^2 + 1)$ is also a unit). In any $K$-algebra $A$ containing an element $\sigma$ with $\sigma^2 = (q - q^{-1})\,\sigma + 1$, define the **exclusion-channel** and **symmetric-channel** elements ([two-strand exclusion and symmetric channels](#prop:two-strand-hecke-exclusion-and-symmetric-channels))*

$$
  p_- \;=\; (q + q^{-1})^{-1}(q\cdot 1 - \sigma),
  \qquad
  p_+ \;=\; (q + q^{-1})^{-1}(\sigma + q^{-1}\cdot 1).
$$

*Then $p_-$ and $p_+$ are complementary orthogonal idempotents ($p_- + p_+ = 1$, $p_-^2 = p_-$, $p_+^2 = p_+$, $p_- p_+ = 0$) satisfying $\sigma p_- = -q^{-1} p_-$ and $\sigma p_+ = q\,p_+$, and every $K$-linear functional $\varphi \colon A \to K$ with $\varphi(1) = 1$ and $\varphi(\sigma) = z$ evaluates on them to $\mathrm{tr}_z(p_-) = (q - z)/(q + q^{-1})$ and $\mathrm{tr}_z(p_+) = (q^{-1} + z)/(q + q^{-1})$. Furthermore:*

1. *$\mathrm{tr}_z(p_-) + \mathrm{tr}_z(p_+) = 1$ for every $z \in K$.*
2. *$\mathrm{tr}_z(p_-) = 0$ if and only if $z = q$, and $\mathrm{tr}_z(p_+) = 0$ if and only if $z = -q^{-1}$.*
3. *At the two-row Markov parameter $z_2 = q^3 / (q^2 + 1)$,*
   $$
     \mathrm{tr}_{z_2}(p_-) \;=\; \frac{q^2}{(q^2 + 1)^2},
     \qquad
     \mathrm{tr}_{z_2}(p_+) \;=\; \frac{q^4 + q^2 + 1}{(q^2 + 1)^2},
   $$
   *and whenever $K$ is nontrivial and $q^4 + q^2 + 1$ is a unit in $K$, both $\mathrm{tr}_{z_2}(p_-)$ and $\mathrm{tr}_{z_2}(p_+)$ are nonzero.*

> **Scope.** The two-row Markov parameter $z_2 = q^3 / (q^2 + 1)$ gives both channels nonzero weight, so it does not choose which channel a strand pair occupies. This is a negative statement about the Markov trace at $z_2 = q^3 / (q^2 + 1)$ only; the one parameter that removes the $-q^{-1}$ exclusion channel is the augmentation $z = q$ (while $z = -q^{-1}$ removes the symmetric channel).
