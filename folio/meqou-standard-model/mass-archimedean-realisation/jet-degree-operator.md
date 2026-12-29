Let $A_{n+1} = \mathrm{Sym}_{A_n}(\Omega^1_{A_n/R})$ be a level of the [recursive brane tower](#meqou-foundations:def:recursive-brane-tower), graded by the degree in the one-forms, so that its degree-$0$ part is $A_n$. Let $P$ be the projection of $A_{n+1}$ onto degree $0$, and read the :refterm[descent projection]{#meqou-foundations:descent-involution} of an operator $T$ on $A_{n+1}$ as its compression $\hat\tau_n(T) = P\,T\,P$. An operator $T$ is *transient* when $\hat\tau_n(T) = 0$.

The *:defterm[jet-degree operator]{#jet-degree-operator}* $q^{\deg}$ on $A_{n+1}$ multiplies the part of degree $k$ by $q^k$.

Let $\hat V_i^{(n)}$ and $\hat V_j^{(n+1)}$ be traced volumes at levels $n$ and $n+1$ ([algebraic quantum volume](#meqou-geometry-and-mass:def:algebraic-quantum-volume)), and let $\omega$ be a one-form, an element of degree $1$ of $A_{n+1}$. The *:defterm[jet-grading lifts]{#jet-grading-lifts}* of the two volumes are the operators

$$
  \widehat U_i = \hat V_i^{(n)}\, q^{\deg},
  \qquad
  \widehat V_j = \hat V_j^{(n+1)}\, m_\omega,
$$

on $A_{n+1}$, where $m_\omega$ is multiplication by $\omega$.
