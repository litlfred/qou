*Items 1 and 2.* The maps $\tau$ and $a \mapsto a^*$ are linear, and so is multiplication by $c^k$. For $k = 0$ the factor $c^0$ is $1$.

*Item 3.* The rule before the trace is $c^{k_1 + k_2} = c^{k_2} c^{k_1}$. After the trace the left side of the rule is always a multiple of $a^*$, while the right side is $c^{k_2}$ times such a multiple. So the rule asks that $c$ acts on duals as a scalar.

Suppose the rule holds. Take $k_1 = 0$, $a = 1$ and $b = b_0$. Then $\tau(c^{k} b_0)\, 1 = c^{k}$ for every $k$. So $c = u \cdot 1$ and $c^{-1} = u' \cdot 1$ with $u = \tau(c\, b_0)$ and $u' = \tau(c^{-1} b_0)$. Then $u u' \cdot 1 = 1$ in $A$. Multiplying by $b_0$ and taking the trace gives $u u' = 1$ in $R$, so $u$ is a unit.

Conversely, let $c = u \cdot 1$. Then $\tau(c^{k_1 + k_2} b) = u^{k_2}\, \tau(c^{k_1} b)$, and multiplication by $u^{k_2}$ is multiplication by $c^{k_2}$.

*Item 4.* The left side of the rule is a multiple of $a^*$. The right side is a multiple of $\iota(b^*)$. Fixing $b$ therefore puts all duals on one line. In detail, take $k = 0$ and $b = b_0$. The rule becomes

$$
  a^* = \iota\bigl(\tau(a)\, b_0^*\bigr) = \overline{\tau(a)}\; \iota(b_0^*) .
$$

Every element of $A$ is of the form $a^*$, so $A = R\, v$ with $v = \iota(b_0^*)$.

The Markov trace has $\tau(1) = 1$, and for $n \ge 2$ the algebra $H_n(q)$ has [a basis](#meqou-foundations:prop:hecke-standard-basis) with at least two elements $T, T'$. If $T = r v$ and $T' = s v$, then $s\, T = r\, T'$, so $r = 0$ and $T = 0$. This is impossible for a basis vector over $R \neq 0$.

*Item 5.* Apply $\iota$ to $\tau(c^k b)\, a^*$. The scalar becomes $\overline{\tau(c^k b)} = \tau(\iota(c^k b)) = \tau(c^{-k}\, \iota(b))$, and $a^*$ becomes $\iota(a)^*$. The product is $\mathrm{Lk}_R^{(-k)}(\iota(a), \iota(b))$. $\square$
