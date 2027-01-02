*Let $R$ be a commutative ring. A **diagram** is a finite list of crossings, each with a sign $s = \pm 1$ and four regions $b$, $r$, $t$, $l$ from a finite set. Give every region a unit $w$ of $R$, and suppose that at every crossing the four differences $w_b - w_r$, $w_b - w_l$, $w_l - w_t$, $w_r - w_t$ and the element $x = w_l w_r - w_t w_b$ are units. Put*
$$
  u_1 = \frac{w_r}{w_b}, \quad u_2 = \frac{w_l}{w_b}, \quad u_3 = \frac{w_t w_b}{w_l w_r}, \qquad v_1 = \frac{w_t}{w_l}, \quad v_2 = \frac{w_t}{w_r} .
$$
*For integers $m$ on the regions let $j = s(m_r - m_b)$, $i = s(m_l - m_b)$ and $n = s(m_t + m_b - m_l - m_r)$ at each crossing. Then the following are equivalent.*

1. *(Nahm's equations) For all $m$,*
$$
  \prod_{\text{crossings}} \frac{(1-u_1)^{j}\,(1-u_2)^{i}\,(1-u_3)^{n}}{(1-v_1)^{j+n}\,(1-v_2)^{i+n}} \;=\; \prod_{\text{crossings}} u_2^{\,j}\, u_1^{\,i} .
$$

2. *(the region equations) At every region the product of the factors of the crossings that touch it is $1$. A crossing of sign $+1$ has the factors*
$$
  \frac{x}{(w_l - w_t)(w_r - w_t)} \ \text{at } t, \quad
  \frac{x}{(w_b - w_r)(w_b - w_l)} \ \text{at } b, \quad
  \frac{(w_b - w_r)(w_r - w_t)}{x} \ \text{at } r, \quad
  \frac{(w_b - w_l)(w_l - w_t)}{x} \ \text{at } l,
$$
*and a crossing of sign $-1$ has their inverses.*

Over the complex numbers these equations are known. For a hyperbolic link they are the hyperbolicity equations of a decomposition with five ideal tetrahedra at each crossing. The space decomposed is the complement of the link and of two more points \cite{cho2013-optimistic}, and the factors at a region are the gluing condition at its edge \cite{yoon2018-potential,kim-kim-yoon2018}. [The edge equations are proved below, over every commutative ring](#prop:regions-are-octahedron-edges).
