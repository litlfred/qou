The proof is a bookkeeping of signs: a weighted sum of three elements can only remember how much weight went to each of them.

**Item 1.** Group the terms of $X$ by sign. Every pair of sign $+1$ contributes $W_i \sigma$, every pair of sign $-1$ contributes $W_i \sigma^{-1}$, and every pair of sign $0$ contributes $W_i a$. Summing within each group gives $W_+ \sigma + W_- \sigma^{-1} + W_0 a$. Every pair has exactly one sign, so $W_+ + W_- + W_0$ is the total weight.

**Item 2.** Double item 1 and use $2a = \sigma + \sigma^{-1}$: this gives $2X = (2W_+ + W_0)\sigma + (2W_- + W_0)\sigma^{-1}$. The second element is $\sigma^{-1} = \sigma - h \cdot 1$, so $2X = (2W_+ + 2W_- + 2W_0)\sigma - (2W_- + W_0) h \cdot 1$. The weights sum to $1$, so the coefficient of $\sigma$ is $2$. No division is used; the factor $2$ on the left is what lets the average crossing enter without a $\tfrac12$.

**Item 3.** Exchanging $\sigma$ and $\sigma^{-1}$ in item 1 leaves $W_0 a$ alone, because $a$ is defined symmetrically, and swaps the coefficients of $\sigma$ and $\sigma^{-1}$. The difference is $(W_+ - W_-)(\sigma - \sigma^{-1}) = (W_+ - W_-) h \cdot 1$.

**Item 4.** By item 1, $X$ is a linear combination of $\sigma$, $\sigma^{-1}$ and $a$ with coefficients in $R$, and $R$ acts centrally on $A$. An element that commutes with each of the three commutes with any such combination.

The Hecke reading follows by multiplying $\sigma_i^2 = h\sigma_i + 1$ by $\sigma_i^{-1}$, which gives $\sigma_i - \sigma_i^{-1} = h$, and then halving item 2 when $2$ is invertible.
