The coproduct records the left index of $u$ and the operator respects the coproduct, so the operator cannot see the left index. Each eigenform can then be copied to all $n$ values of that index.

**Item 1.** Write $S = T_{ij}$. By covariance and the formula for $\Delta u_{mk}$,

$$
  \Delta\bigl(S(u_{mk})\bigr) = \sum_l u_{ml} \otimes S(u_{lk}).
$$

Apply $\mathrm{id} \otimes \varepsilon$. The left side becomes $S(u_{mk})$ by the counit axiom, and the right side becomes $\sum_l \varepsilon(S(u_{lk}))\,u_{ml}$.

**Item 2.** Put $\varphi_{ij,lk} = \varepsilon(T_{ij}(u_{lk}))$. For a family $c = (c_{kj})$ of scalars and an index $m$ let

$$
  w_m(c) = \sum_{k,j} c_{kj}\, u_{mk}\,\omega_j, \qquad (\Phi c)_{li} = \sum_{j,k} \varphi_{ij,lk}\, c_{kj}.
$$

Item 1 says $T(w_m(c)) = w_m(\Phi c)$. The matrix $\Phi$ does not depend on $m$, and this is the whole point.

A form in $\Omega_u$ is a sum $x = \sum_m w_m(x^{(m)})$ with one family $x^{(m)}$ for each $m$. Then $T x = \sum_m w_m(\Phi x^{(m)})$. Suppose $T x = \mu x$. The $u_{mk}$ are linearly independent, so the coefficients agree and $\Phi x^{(m)} = \mu\, x^{(m)}$ for every $m$. Since $x \neq 0$, some $c = x^{(m_0)}$ is not zero.

Now $T(w_m(c)) = w_m(\Phi c) = \mu\, w_m(c)$ for all $n$ values of $m$. These forms are linearly independent: if $\sum_m r_m w_m(c) = 0$, then $r_m c_{kj} = 0$ for all $m, k, j$, again by the independence of the $u_{mk}$. Some $c_{kj}$ is not zero and $R$ has no zero divisors, so every $r_m$ is $0$. $\square$
