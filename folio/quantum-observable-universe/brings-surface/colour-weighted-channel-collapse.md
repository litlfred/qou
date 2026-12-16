*Let $R$ be a commutative ring and $A$ an $R$-algebra. Let $\sigma \in A$ be invertible with $\sigma - \sigma^{-1} = h \cdot 1$ for some $h \in R$, and let $a \in A$ satisfy $2a = \sigma + \sigma^{-1}$. Give each colour pair $i$ of a finite set a weight $W_i \in R$ and a sign $\epsilon_i \in \{+1, -1, 0\}$, put $g(+1) = \sigma$, $g(-1) = \sigma^{-1}$, $g(0) = a$, and let*

$$
  X \;=\; \sum_i W_i \, g(\epsilon_i).
$$

*Write $W_+$, $W_-$ and $W_0$ for the total weight of the pairs of each sign, and $X^{\dagger}$ for $X$ with $\sigma$ and $\sigma^{-1}$ exchanged. Then:*

1. *$X = W_+ \sigma + W_- \sigma^{-1} + W_0\, a$.*
2. *If the weights sum to $1$, then $2X = 2\sigma - (2W_- + W_0)\, h \cdot 1$.*
3. *$X - X^{\dagger} = (W_+ - W_-)\, h \cdot 1$.*
4. *Every element of $A$ that commutes with $\sigma$, $\sigma^{-1}$ and $a$ commutes with $X$.*

In the Hecke algebra the relation $\sigma_i^2 = h\sigma_i + 1$ with $h = q - q^{-1}$ gives $\sigma_i - \sigma_i^{-1} = h$, and $a$ is the average crossing $\tfrac12(\sigma_i + \sigma_i^{-1}) = \sigma_i - \tfrac12 h$ once $2$ is invertible. Item 2 then says that any colour-weighted crossing with weights summing to $1$ is $\sigma_i - w h$ with $w = W_- + \tfrac12 W_0$. However many colour pairs are weighted, the crossing they produce depends on the weights only through the one scalar $w$. A single pair of sign $+1$, $-1$ or $0$ gives $w = 0$, $1$ or $\tfrac12$, that is $\sigma_i$, $\sigma_i^{-1}$ or the average crossing. Item 3 says the crossing is fixed by the exchange $\sigma_i \leftrightarrow \sigma_i^{-1}$ exactly when $(W_+ - W_-)h = 0$, which for $h$ not a zero divisor means $W_+ = W_-$, that is $w = \tfrac12$.
