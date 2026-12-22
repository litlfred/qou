The Markov trace differs from $\tau$ by one factor, and that factor is diagonal in the
splitting of the algebra. So the determinant is the product of its diagonal entries.

**Existence and uniqueness of the trace.** Suppose that $\mathrm{tr}_z$ is a trace function on $H_m$. The algebra
$H_{m+1}$ is spanned by the elements $a$ and $a \sigma_m b$ with $a, b \in H_m$, and a Markov trace on it must
take the values $\mathrm{tr}_z(a)$ and $z\, \mathrm{tr}_z(ba)$ there. So there is at most one. There is one: $H_{m+1}$ is the
direct sum of $H_m$ and $H_m \otimes_{H_{m-1}} H_m$, by $a \otimes b \mapsto a \sigma_m b$, so these values define a linear
function, and the braid relation and the quadratic relation show that it is a trace function \cite{jones1987}.

**(1) The factor.** Write $H = H_m$, $H' = H_{m+1}$ and $\sigma = \sigma_m$, so that $H'$ is spanned by
the elements $a$ and $a \sigma b$ with $a, b \in H$. There is a map of $H$-bimodules
$E \colon H' \to H$ with $E(a) = a$ and $E(a \sigma b) = 0$, and $\tau = \tau \circ E$: this is the
Markov property of $\tau$, whose parameter is $0$. Let $L = \tilde L_{m+1} = \sigma + \sigma \tilde L_m \sigma$.
Three facts are needed.

*(a) $L$ commutes with $H$.* By induction it is enough to look at a generator $\sigma_i$ with $i < m$. For $i < m - 1$ it
commutes with $\sigma$, and with $\tilde L_m$ by induction. For $s = \sigma_{m-1}$ write
$\tilde L_m = s + s \ell s$ with $\ell = \tilde L_{m-1}$, which commutes with $\sigma$. Then
$L = \sigma + \sigma s \sigma + \sigma s \ell s \sigma$. By the braid relation

$$
  (\sigma s \ell s \sigma)\, s \;=\; \sigma s \ell\, \sigma s \sigma \;=\; \sigma s \sigma\, \ell s \sigma \;=\; s\, (\sigma s \ell s \sigma) .
$$

Put $h = q - q^{-1}$. Then
$(\sigma + \sigma s \sigma) s = \sigma s + \sigma \sigma s \sigma = \sigma s + h\, \sigma s \sigma + s \sigma$,
and $s (\sigma + \sigma s \sigma) = s \sigma + \sigma s \sigma \sigma = s \sigma + h\, \sigma s \sigma + \sigma s$, which is the same.

*(b) $E(L) = 0$.* First, $E(\sigma u \sigma) = E'(u)$ for $u \in H$, where $E' \colon H_m \to H_{m-1}$ is
the same map one step down. If $u \in H_{m-1}$, then $\sigma u \sigma = u \sigma^2 = u + h\, u \sigma$, and $E$
of this is $u$. If $u = a s b$ with $a, b \in H_{m-1}$, then
$\sigma u \sigma = a\, \sigma s \sigma\, b = a s\, \sigma\, s b$, and $E$ of this is $0$. So
$E(L) = E(\sigma) + E(\sigma \tilde L_m \sigma) = E'(\tilde L_m)$, which is $0$ by induction. The induction
starts at $\tilde L_1 = 0$.

*(c) $E(\sigma L) = 1$.* Indeed
$\sigma L = \sigma^2 + \sigma^2 \tilde L_m \sigma = 1 + h \sigma + h\, \sigma \tilde L_m \sigma + \tilde L_m \sigma$, and
$E$ kills the last three terms, the third by (b).

Let $P_m = (1 + z \tilde L_1) \cdots (1 + z \tilde L_m)$, and suppose that
$\mathrm{tr}_z(x) = \tau(x P_m)$ on $H$. Both sides of the formula on $H'$ are linear, so it is enough to compare
them on $a$ and on $a \sigma b$. By (b),

$$
  \tau(a P_{m+1}) = \tau\bigl(a P_m\, E(1 + zL)\bigr) = \tau(a P_m) = \mathrm{tr}_z(a) .
$$

By (a) the factor $1 + zL$ moves past $b P_m$, and by (c) $E(\sigma (1 + zL)) = z$, so

$$
  \tau(a \sigma b P_{m+1}) = \tau\bigl(a\, E(\sigma (1 + zL))\, b P_m\bigr) = z\, \tau(a b P_m)
  = z\, \mathrm{tr}_z(ab) = \mathrm{tr}_z(a \sigma b) .
$$

This is the induction step. For $m = 1$ both sides are the identity of $R$.

**(2) The determinant.** Put $P = P_n$. Take $f \colon S_n \to R$ and $x = \sum_w f(w) T_w$. By (1), and
because $\mathrm{tr}_z$ and $\tau$ are trace functions,

$$
  \sum_w \mathrm{tr}_z(T_v T_w) f(w) \;=\; \mathrm{tr}_z(x T_v) \;=\; \tau(P x\, T_v) .
$$

Since $\tau(T_u T_v) = 1$ when $v = u^{-1}$ and is $0$ otherwise, this is the coefficient of $T_{v^{-1}}$ in $Px$. So the
Gram array is the operator $x \mapsto Px$ in the basis $T_w$, followed by the
permutation $w \mapsto w^{-1}$ of the coordinates, and its determinant is $\varepsilon_n \det(x \mapsto Px)$.

*When $[1]_q, \dots, [n]_q$ are units.* By [the splitting](#prop:hecke-separable-quantum-integers), $H_n$ is the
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
