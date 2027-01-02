The Markov trace differs from $\tau$ by one factor, and that factor is diagonal in the
splitting of the algebra. So the determinant is the product of its diagonal entries.

**(1) The factor.** There is exactly one Markov trace with parameter $z$, by [the recursive reducer](#prop:markov-trace-recursive-reducer), whose proof constructs it as $x \mapsto \tau(x P_n)$ with $P_n = (1 + z \tilde L_1) \cdots (1 + z \tilde L_n)$. This is the formula of (1). The reason is short. Passing from $H_m$ to $H_{m+1}$, the element $\tilde L_{m+1}$ commutes with $H_m$, has no component in $H_m$, and $\sigma_m \tilde L_{m+1}$ has component $1$. So the factor $1 + z \tilde L_{m+1}$ does not change the values on $H_m$, and it gives $\sigma_m$ the value $z$. The product $P_n$ is central in $H_n$.

**(2) The determinant.** Put $P = P_n$. Take $f \colon S_n \to R$ and $x = \sum_w f(w) T_w$. By (1), and
because $\mathrm{tr}_z$ and $\tau$ are trace functions,

$$
  \sum_w \mathrm{tr}_z(T_v T_w) f(w) \;=\; \mathrm{tr}_z(x T_v) \;=\; \tau(P x\, T_v) .
$$

Since $\tau(T_u T_v) = 1$ when $v = u^{-1}$ and is $0$ otherwise, this is the coefficient of $T_{v^{-1}}$ in $Px$. So the
Gram array is the operator $x \mapsto Px$ in the basis $T_w$, followed by the
permutation $w \mapsto w^{-1}$ of the coordinates, and its determinant is $\varepsilon_n \det(x \mapsto Px)$.

*When $[1]_q, \dots, [n]_q$ are units.* By [the splitting](#meqou-foundations:prop:hecke-separable-quantum-integers), $H_n$ is the
product over $\lambda \vdash n$ of the algebras $\mathrm{End}_R(R^{\mathrm{SYT}(\lambda)})$, and
$\tilde L_k v_T = q^c [c]_q v_T$ with $c$ the content of the cell of $T$ that holds $k$. As $k$ runs from $1$ to $n$, this cell
runs through all cells of $\lambda$. So $P$ multiplies every $v_T$ by the same element
$p_\lambda = \prod_{x \in \lambda} (1 + z q^{c(x)} [c(x)]_q)$. Multiplication by $P$ is therefore multiplication by
$p_\lambda$ on the factor of $\lambda$, which is free of rank $(f^\lambda)^2$, and its determinant is
$\prod_\lambda p_\lambda^{(f^\lambda)^2}$.

*In general.* Both sides of the formula are compatible with ring maps: the values
$\mathrm{tr}_z(T_v T_w)$ are, by (1) and because the products $T_v T_w$ and the elements $\tilde L_k$ are given
by the same formulas over every ring. Every triple $(R, q, z)$ is the image of the ring $\mathbb{Z}[t, t^{-1}][z]$ with $q = t$. This ring embeds
in the one obtained by inverting $[1]_t, \dots, [n]_t$, where the formula has been proved. So it holds over
$\mathbb{Z}[t, t^{-1}][z]$, and hence over $R$.

**(3) Perfect forms.** The form $(x, y) \mapsto \tau(xy)$ is perfect, since $T_w$ and $T_{w^{-1}}$ are dual bases. As
$\mathrm{tr}_z(xy) = \tau(Px\, y)$, the form of $\mathrm{tr}_z$ is perfect exactly when $x \mapsto Px$ is
bijective, that is, when its determinant is a unit. By (2) this says that $1 + z q^c [c]_q$ is a unit
for every content $c$ of a cell of a partition of $n$. A partition
with a cell of content $c \ge 0$ has at least $c + 1$ columns, and one with a cell of content $-c$ has at least $c + 1$ rows, so
$|c| \le n - 1$. All these values occur: the
partition $(n)$ has the contents $0, \dots, n - 1$, and $(1^n)$ has $0, -1, \dots, -(n-1)$. $\square$
