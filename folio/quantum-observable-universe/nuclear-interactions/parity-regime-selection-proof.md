The product $a^Z b^{N-1}$ has $A - 1 = Z + (N-1)$ factors, every one of them negative. A product of negative numbers is positive when the number of factors is even and negative when it is odd, so its sign is $(-1)^{A-1}$; multiplying by $(-1)^{A-1}$ therefore always gives a positive number. The proof makes this count precise by pulling the sign out of each factor.

Since $N \ge 1$, write $N = M + 1$ with $M \ge 0$, so that the exponent of $b$ is $M$ and $A - 1 = Z + M$. Put $a' = -a$ and $b' = -b$; these are positive because $a, b < 0$. Each factor $a = -a'$ contributes one sign, and so does each factor $b = -b'$, which gives $a^Z = (-1)^Z a'^Z$ and $b^M = (-1)^M b'^M$. Hence

$$
  (-1)^{Z+M}\, a^Z\, b^{M}
  = (-1)^{Z+M}\,(-1)^{Z+M}\, a'^Z\, b'^M
  = (-1)^{2(Z+M)}\, a'^Z\, b'^M
  = a'^Z\, b'^M .
$$

The sign carried by the factors exactly cancels the prefactor $(-1)^{Z+M}$, because together they form an even power of $-1$. What remains is a product of positive elements of an ordered field, which is positive. With $Z + M = A - 1$ this is the inequality $(-1)^{A-1} a^Z b^{N-1} > 0$, and since $(-1)^{A-1} = \pm 1$ it says that $a^Z b^{N-1}$ has sign $(-1)^{A-1}$. $\square$

The only input from the nuclear setting is the pair of hypotheses $a < 0$ and $b < 0$. The recorded closed forms of the per-nucleon channel sums in the [spectator normalization](#def:spectator-normalization) are negative at every $q > 1$, but those closed forms are unverified (issue #14936), so for the channel sums the hypotheses are unverified too. Where they hold, the parity of $A$ decides the sign of the spectator factor in the [branching Q-value factorization](#prop:branching-qvalue-factorization) with no further computation.
