Let $R$ be a commutative ring and $A$ an $R$-algebra. Let $\tau : A \to R$ and $a \mapsto a^*$, $A \to A$, be $R$-linear maps, let $c \in A$ be invertible, and let $\iota : A \to A$ be a map. The intended example is the Frobenius–Hopf :refterm[aether]{#meqou-annexes:aether}, with its trace $\tau$, the braiding $c$, the dual and the bar involution. For $k \in \mathbb{Z}$ the **categorical linking operation** is

$$
  \mathrm{Lk}_R^{(k)}(a, b) \;:=\; \tau(c^{k}\, b)\; a^* , \qquad a, b \in A .
$$

It describes a link of two components $a$ and $b$ with linking number $k$: the component $b$ is closed by the trace, and $a$ remains as an endomorphism.

1. **Linearity.** $\mathrm{Lk}_R^{(k)}$ is $R$-bilinear.
2. **No linking.** $\mathrm{Lk}_R^{(0)}(a, b) = \tau(b)\, a^*$.
3. **More linking.** Before the trace is taken, $c^{k_1 + k_2}\, a b = c^{k_2} (c^{k_1}\, a b)$. Suppose $1^* = 1$ and $\tau(b_0) = 1$ for some $b_0 \in A$. Then the same rule after the trace,

$$
  \mathrm{Lk}_R^{(k_1 + k_2)}(a, b) = c^{k_2}\, \mathrm{Lk}_R^{(k_1)}(a, b) \qquad \text{for all } k_1, k_2, a, b,
$$

holds if and only if $c = u \cdot 1$ for a unit $u$ of $R$.

4. **Exchange of the components.** Suppose $\iota(r x) = \bar r\, \iota(x)$ for a map $r \mapsto \bar r$ of $R$, every element of $A$ is a dual $a^*$, and $\tau(b_0) = 1$ for some $b_0$. If

$$
  \mathrm{Lk}_R^{(k)}(a, b) = \iota\bigl(\mathrm{Lk}_R^{(-k)}(b, a)\bigr) \qquad \text{for all } k, a, b,
$$

then $A = R\,v$ for a single element $v$. So this rule fails for the Hecke algebra $H_n(q)$ with its Markov trace, over every ring $R \ne 0$ and for every $n \ge 2$.

5. **Bar involution.** Call $\tau$ **bar-compatible** if $\iota$ is multiplicative and semilinear over a ring homomorphism $r \mapsto \bar r$ of $R$, inverts the braiding, $\iota(c^{k}) = c^{-k}$ for all $k$, and commutes with the trace and the dual, $\tau(\iota(x)) = \overline{\tau(x)}$ and $\iota(x^*) = \iota(x)^*$. Then

$$
  \iota\bigl(\mathrm{Lk}_R^{(k)}(a, b)\bigr) = \mathrm{Lk}_R^{(-k)}(\iota(a), \iota(b)) .
$$
