*Item 1.* Each of the $|G|$ summands equals $\mathrm{tr}_M(x)$, because the action does not change the trace.

*Item 2.* The idea is to permute basis vectors and to correct the change of the trace by a multiple of $1$, whose trace is $1$.

By [the basis theorem](#meqou-foundations:prop:hecke-standard-basis), $H_n(q)$ has the $R$-basis $T_w$, $w \in S_n$, with $T_e = 1$. Apart from $1$ there are $n! - 1 \ge k$ basis vectors. Choose $k$ of them and let $S_k$ permute these, leaving all the others, and $1$, where they are. This gives linear maps $P_g$ with $P_{gh} = P_g P_h$ and $P_g 1 = 1$. They need not fix the trace, because different $T_w$ can have different traces. So put

$$
  g \cdot x \;=\; P_g\, x + \bigl(\mathrm{tr}_M(x) - \mathrm{tr}_M(P_g\, x)\bigr)\, 1 .
$$

Since $\mathrm{tr}_M(1) = 1$, taking the trace gives $\mathrm{tr}_M(g \cdot x) = \mathrm{tr}_M(x)$. Also $g \cdot 1 = 1$.

This is an action. Write $y = h \cdot x$, which has the same trace as $x$. As $P_g 1 = 1$, the element $P_g\, y$ differs from $P_{gh}\, x$ by a multiple of $1$, and hence so does $g \cdot y$. So $g \cdot (h \cdot x)$ and $(gh) \cdot x$ differ by a multiple of $1$ and have the same trace $\mathrm{tr}_M(x)$, which makes them equal.

The action is faithful. If $g$ and $g'$ act in the same way, then $P_g T_w$ and $P_{g'} T_w$ differ by a multiple of $1$ for every $w$. For $w \neq e$ both are basis vectors other than $1$, so they are equal. Hence $g$ and $g'$ permute the $k$ chosen vectors in the same way, and $g = g'$.

For $k = 5$ the condition $6 \le n!$ holds from $n = 3$ on.

*Conjugation.* The trace satisfies $\mathrm{tr}_M(xy) = \mathrm{tr}_M(yx)$, so $\mathrm{tr}_M(u x u^{-1}) = \mathrm{tr}_M(u^{-1} u x) = \mathrm{tr}_M(x)$. $\square$
