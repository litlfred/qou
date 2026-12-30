The idea is that a scalar times the projection $P$ commutes with every scalar, so the descent cannot produce a factor $q$; the factor appears only when one operator counts the degree and the other raises it by one.

*Part 1.* Scalars commute with $P$ and with each other, so $(\lambda P)(\mu\cdot 1)$ and $(\mu\cdot 1)(\lambda P)$ are both $\lambda\mu\,P$. The relation $\lambda\mu\,P = q\,\lambda\mu\,P$ is therefore the equation $(1-q)\lambda\mu\,P = 0$. Applying it to $1 \in A_{n+1}$, which lies in degree $0$ and is fixed by $P$, gives $(1-q)\lambda\mu = 0$ in $A_{n+1}$. Since $P^2 = P$, the compression $P(\lambda\mu P)P$ is $\lambda\mu P$ again, so each product equals its descent projection.

*Part 2.* Write $b \in A_{n+1}$ as a sum of homogeneous parts $b_k$ of degree $k$. Since $\omega$ has degree $1$, the product $\omega b_k$ has degree $k+1$, so
$$
  q^{\deg}(\omega b_k) = q^{k+1}\,\omega b_k = q\,\omega\,\bigl(q^{\deg} b_k\bigr).
$$
Summing over $k$ gives $q^{\deg} \circ m_\omega = q\, m_\omega \circ q^{\deg}$, and multiplying by the scalars $\lambda\mu$ gives $\widehat U\widehat V = q\,\widehat V\widehat U$. For the transient part, the compression of either product first projects to degree $0$, then multiplies by $\omega$ (and rescales the degree, which preserves it), landing in degree $1$, and the final $P$ kills degree $1$. So both descent projections are $0$. $\square$
