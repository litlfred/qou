With one label, the relation between the columns of the Alexander matrix makes all the minors $m_j$ equal, so one minor generates the ideal. On two and three strands the powers of the Burau matrix follow a short recurrence, and this gives the minor.

*Item 1, when $q - 1$ is no zero divisor.* A word closes up when all its labels agree, so the relations in [the proof for closed labeled braids](#thm:closed-labelled-braid-alexander) hold. The relation between the columns is $(q - 1)m_j = (q - 1)m_0$. Cancel $q - 1$: every $m_j$ equals $m_0$. By the relation between the rows, every minor of size $n$ is a multiple of some $m_j$. So $E_1(w) = m_0R$, and $m_0 = M(w)$ by part 3 of the theorem.

*Item 1, in general.* The element $T - 1$ of $\mathbb{Z}[T, T^{-1}]$ is no zero divisor, so item 1 holds there at the unit $T$. The ring homomorphism $\mathbb{Z}[T, T^{-1}] \to R$ with $T \mapsto q$ carries the Fox derivatives, the Alexander matrix, its minors and the Burau matrix at $T$ to those at $q$. So it carries the generators of $E_1(w)$ to generators, and the minor at $T$ to $M(w)$. This proves the equality of ideals over $R$, where $q - 1$ may be a zero divisor or $0$. The second sentence of item 1 says what a greatest common divisor of a principal ideal is.

*Item 2.* On two strands $M(w) = 1 - B(w)_{11}$, with rows and columns numbered $0, 1$. A further letter $\sigma_0$ in front replaces the rows $(V_0, V_1)$ by $\bigl((1 - q)V_0 + qV_1,\ V_0\bigr)$. The last column starts as $(0, 1)$, and induction on $m$ gives
$$
  B(\sigma_0^m)_{01} = 1 - \Delta_{m+1}(q), \qquad B(\sigma_0^m)_{11} = 1 - \Delta_m(q).
$$
The step is $\Delta_{m+2} = (1 - q)\Delta_{m+1} + q\Delta_m$, which says that $\Delta_{m+2} - \Delta_{m+1} = (-q)^{m+1}$ is $-q$ times $\Delta_{m+1} - \Delta_m = (-q)^m$. So $M(\sigma_0^m) = \Delta_m(q)$.

A letter $\sigma_0^{-1}$ replaces $(V_0, V_1)$ by $\bigl(V_1,\ q^{-1}V_0 + (1 - q^{-1})V_1\bigr)$. The same induction gives $M(\sigma_0^{-m}) = q^{-1}\Delta_m(q^{-1})$. Reversing the order of the terms shows that $(-q)^{m-1}\Delta_m(q^{-1}) = \Delta_m(q)$ for $m \ge 1$, so the two minors differ by a unit and generate the same ideal. For $m = 0$ both are $0$.

*Item 3.* A factor $\sigma_0\sigma_1$ in front replaces the rows $(V_0, V_1, V_2)$ by
$$
  \bigl((1 - q)V_0 + q(1 - q)V_1 + q^2V_2,\ V_0,\ V_1\bigr).
$$
So the rows run through a linear recurrence of order three, with characteristic polynomial $(x - 1)(x^2 + qx + q^2)$. This polynomial divides $(x - 1)(x^3 - q^3)$, so after three steps the recurrence is a multiple of the identity up to an array of rank one. Let $J$ be the matrix whose rows are all $(1, q, q^2)$, and put $s_k = (1 - q)(1 + q^3 + \cdots + q^{3k-3})$. Induction on $k$ gives
$$
  B\bigl((\sigma_0\sigma_1)^{3k}\bigr) = q^{3k}I + s_kJ, \qquad (1 + q + q^2)\,s_k = 1 - q^{3k}.
$$
With $u = q^{3k}$, one or two more steps of the recurrence give the minors of size two:

| $m$ | $M\bigl((\sigma_0\sigma_1)^m\bigr)$ |
|---|---|
| $3k$ | $(1 - u)\,s_k$ |
| $3k + 1$ | $1 - s_k(q + q^2 + q^2u)$ |
| $3k + 2$ | $1 - (q - q^2)u - s_k(q + q^2 + q^4u)$ |

Multiply by $1 + q + q^2$ and replace $(1 + q + q^2)s_k$ by $1 - u$. The three results are $(1 - u)^2$, then $1 + qu + q^2u^2$, then $1 + q^2u + q^4u^2$. These are the right-hand sides of item 3.

*Item 4.* Put $k = 1$ in the last two rows of the table, with $s_1 = 1 - q$ and $u = q^3$. $\square$
