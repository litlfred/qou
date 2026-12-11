Write $d = (q - q^{-1})^{-1}$, which exists in $R$ by hypothesis, so that
$C_q = FE + d^2\,(qK + q^{-1}K^{-1} - (q + q^{-1}))$ is a genuine element of
$\mathcal{U}_q(\mathfrak{su}(2))$ over $R$; no division beyond $d$ is needed.
The constant term $-d^2(q + q^{-1})$ is a scalar, so it commutes with everything,
and centrality is a question about $FE + d^2(qK + q^{-1}K^{-1})$ only.

It is enough to check that $C_q$ commutes with the four generators. With $K$ this
is the weight count: $FE$ has weight zero, since $K$ moves $E$ by $q^2$ and $F$ by
$q^{-2}$, and these cancel. With $E$ the two sides differ by two terms. Moving $E$
across $FE$ costs the commutator: $FE\cdot E - E\cdot FE = -[E,F]\,E =
-d\,(K - K^{-1})E$. Moving $E$ across the Cartan part costs
$d^2\bigl(q(1 - q^{-2})K + q^{-1}(1 - q^{2})K^{-1}\bigr)E
= d^2(q - q^{-1})(K - K^{-1})E = d\,(K - K^{-1})E$, because
$d(q - q^{-1}) = 1$. The two costs cancel. The check with $F$ is the mirror image. Every step uses only
the defining relations, $q q^{-1} = 1$ and $d(q - q^{-1}) = 1$, so the argument
works over any such ring $R$ (Kassel VI.4).

For the action on $V_j$, take the standard basis $v_0, \dots, v_n$ with $n = 2j$,
$Kv_i = q^{n-2i}v_i$, $Ev_i = [i]_q v_{i-1}$ and $Fv_i = [n-i]_q v_{i+1}$. The only
relation that is not immediate is $EF - FE = d(K - K^{-1})$; on $v_i$ it is the
quantum-integer identity
$[i+1]_q[n-i]_q - [n-i+1]_q[i]_q = [n-2i]_q$, which holds because both sides
expand to $d(q^{n-2i} - q^{2i-n})$. Then $FE\,v_i = [n-i+1]_q[i]_q\,v_i$, and
adding the Cartan part $d^2(q^{n-2i+1} + q^{2i-n-1} - q - q^{-1})$ the terms that
depend on $i$ cancel, leaving the same scalar on every basis vector:
$$
  C_q\big|_{V_j} = d^2\bigl(q^{2j+1} + q^{-2j-1} - q - q^{-1}\bigr)
  = [j]_q[j+1]_q .
$$
The last equality is the expansion
$(q^{j} - q^{-j})(q^{j+1} - q^{-j-1}) = q^{2j+1} + q^{-2j-1} - q - q^{-1}$; for
half-integral $j$ it is read with a square root $q^{1/2}$, but the product itself
lies in $\mathbb{Z}[q, q^{-1}, d]$. That $V_j$ is simple for generic $q$, and that
these are all the simple modules of type 1, is the standard classification
(Kassel VI.3–VI.4).

Over $\mathbb{F}_p, \mathbb{Q}_p, \mathbb{C}_p$ the same formula
holds whenever $(q - q^{-1})$ is invertible in the base ring — a
generic hypothesis excluding roots of unity of small order.
