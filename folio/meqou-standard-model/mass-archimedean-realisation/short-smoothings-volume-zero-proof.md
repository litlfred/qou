Part 1 holds because a power of $\sigma_i$ that no other factor touches closes up by itself. The volume cycle of the word is then a sum of cycles of closed two-strand twists, and each of these is torsion. Part 3 is the estimate of an alternating series by its first two terms. Write $c \equiv c'$ if $c - c' \in R_3 + \partial C_4$, as in [the theorem on closed braids](#meqou-geometry-and-mass:thm:closed-braid-simplicial-volume).

**The last factor closes by itself.** Let $w$ be the word of $\beta$, and give its strands any colours, in any group, that are the same at the top and at the bottom. Let $z_w$ be its volume cycle for these colours. We show by induction on the number of strands that $k\, z_w \equiv 0$ for some $k > 0$. The coefficients can be in any commutative ring. If $\sigma_{n-1}$ does not occur in $w$, the last strand meets no crossing, and the induction applies to the other strands. Otherwise write $w = u\, t\, v$, where $t$ is the power of $\sigma_{n-1}$, and $u$, $v$ contain only letters $\sigma_i^{\pm 1}$ with $i < n-1$. Let $a, b$ be the colours of the strands $n-1$ and $n$ before $t$, and $a', b'$ those after it.

- The words $u$ and $v$ do not meet the strand $n$. So its colour at the top of $w$ is $b$ and at the bottom is $b'$. The braid is closed, so $b = b'$.
- A crossing keeps the product of its two colours. So $ab = a'b'$, and $a = a'$.

The word $t$ therefore returns every colour to its place.

**The cycle splits.** Since $t$ does not change the colours, $uv$ is closed by the same colours at the top as $w$, and $z_w = z_{uv} + z_t$, where $z_t$ is the chain of $t$ for the colours before it. By induction a positive multiple of $z_{uv}$ is $\equiv 0$. The colours $(a, b)$ close the power $t$ as a braid on two strands. So if $t$ has $k$ letters, $k\, z_t \equiv 0$, by the step on two strands in [the proof for closed braids](#meqou-geometry-and-mass:prf:closed-braid-simplicial-volume). The colours to the left of $t$ only move the base point $r$ of its chain, and the class of a closed word does not depend on the base points. This proves the claim. Over the real numbers it gives $z_w \equiv 0$, so the norm is $0$.

**One or two letters.** A word with no letter closes to an unlink. One letter is a power $\sigma_i^{\pm 1}$. Two letters are either $\sigma_i^{\pm 1} \sigma_j^{\pm 1}$ with $i \ne j$, or a power of $\sigma_i$ with exponent $0$ or $\pm 2$. Any number of letters $\sigma_i^{\pm 1}$ with the same $i$ make a power of $\sigma_i$. All these are products as in part 1.

**The sign of the dilogarithm.** Put $M = \max(q, q^{-1})$ and $a_m = x^m / (m\, [m]_q) > 0$ for $m \ge 1$. From $[m+1]_q = q\, [m]_q + q^{-m} = q^{-1} [m]_q + q^m$ one gets $[m+1]_q \ge M\, [m]_q$. Hence
$$
\frac{a_{m+1}}{a_m} = x\, \frac{m}{m+1}\, \frac{[m]_q}{[m+1]_q} \le \frac{x}{M} < 1 .
$$
So the series converges absolutely, like a geometric series, and its terms decrease. It alternates in sign, $-\mathrm{Li}_2^q(-x) = a_1 - a_2 + a_3 - \cdots$, and so its sum is at least $a_1 - a_2 > 0$.

**The conclusion.** Let $c \ne 0$. By part 3 the left side in part 4 is not $0$, and by part 2 the right side is $0$ for every $\rho$. In the tower $c$ is $1$ or $z^2$, and $z = q^3/(q^2+1) > 0$. ∎
