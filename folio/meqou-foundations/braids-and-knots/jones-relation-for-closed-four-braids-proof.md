The idea is that both sides obey the same crossing rule, so it is enough to compare them on four very simple braids.

*Step 1: one crossing rule.* For a function $g$ on braids consider the rule
$$
  g(\beta\sigma_i\gamma) - g(\beta\sigma_i^{-1}\gamma) = (s - s^{-1})\,g(\beta\gamma) .
$$
Each of the following functions of a braid satisfies it.

- $t^{-e}V(s)$. Let $e_0$ be the exponent sum of $\beta\gamma$. The left side of the rule is $t^{-e_0}\bigl(t^{-1}V_{L_+} - t\,V_{L_-}\bigr) = t^{-e_0}(s - s^{-1})V_{L_0}$.
- $(-1)^e t^e V(s^{-1})$. The crossing rule at $s^{-1}$ is $t\,V_{L_+} - t^{-1}V_{L_-} = -(s - s^{-1})V_{L_0}$. The factor $(-1)^e$ changes the sign.
- $s^e$ and $(-s)^{-e}$, because $(-s)^{-1} - (-s) = s - s^{-1}$.
- $\nabla$, by its definition.

All of them have the same value on conjugate braids.

*Step 2: reduction.* A function with this rule that does not change under conjugation is fixed by its values on the products of different generators in increasing order. To see this, use the algebra in which $\sigma_i - \sigma_i^{-1} = s - s^{-1}$. In it every braid is a combination of words in which the last generator $\sigma_3$ occurs at most once, and the same holds for $\sigma_2$ in the words in $\sigma_1, \sigma_2$. Take a word with one $\sigma_3$. By conjugation it is $w\,\sigma_3$, where $w$ is a word in $\sigma_1$ and $\sigma_2$. Write $w$ as a combination of powers of $\sigma_1$ and of words $a\,\sigma_2\,a'$, where $a$ and $a'$ are powers of $\sigma_1$. Since $a'$ commutes with $\sigma_3$, the word $a\,\sigma_2\,a'\,\sigma_3$ is conjugate to $a'a\,\sigma_2\sigma_3$. The powers of $\sigma_1$ are combinations of $1$ and $\sigma_1$. Words without $\sigma_3$ are treated in the same way with one strand less.

*Step 3: the simple braids.* Let $b$ be a product of $k$ different generators, $0 \le k \le 3$. Its closure is the unlink with $4 - k$ components, and $e = k$. With $d = s + s^{-1}$ we have $V = (-d)^{3-k}$ at $s$ and at $s^{-1}$. Also $\nabla = 1$ for $k = 3$, and $\nabla = 0$ otherwise. Note that $s^3 + s + s^{-1} + s^{-3} = d\,(t + t^{-1})$.

- $k = 0$: both sides are $0$.
- $k = 1$: the left side is $d^2(t^{-1} + t)$. The right side is $d\,(t + t^{-1})(s + s^{-1})$, which is the same.
- $k = 2$: the left side is $-d\,(t^{-2} - t^2)$. The right side is $d\,(t + t^{-1})(t - t^{-1}) = d\,(t^2 - t^{-2})$, which is the same.
- $k = 3$: the left side is $t^{-3} + t^3$. On the right, $d\,(s^3 + s^{-3}) = t^2 + t + t^{-1} + t^{-2}$, and $(t + t^{-1})$ times this is $t^3 + t^2 + t + 2 + t^{-1} + t^{-2} + t^{-3}$. Subtracting $t^2 + t + 2 + t^{-1} + t^{-2}$ leaves $t^3 + t^{-3}$.

*Step 4: knots.* If the closure is a knot, the permutation of $b$ is a cycle of length four, which is odd, so $e$ is odd. Then $(-s)^{-e} = -s^{-e}$ and $(-1)^e = -1$. For a knot, $\nabla$ at $z = s - s^{-1}$ is $\Delta_K(t)$. $\square$
