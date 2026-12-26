*Let $R$ be a commutative ring and $N \ge 1$, and let $\zeta, t \in R$ satisfy $\zeta t = 1$ and $\zeta^N = 1$, so that $t$ plays the role of $\zeta^{-1}$. Put*
$$
  a_n = \prod_{j=1}^{n} (1 - \zeta^j), \qquad
  b_n = \prod_{j=1}^{n} (1 - t^j), \qquad
  \Psi_n = \sum_{c=0}^{n} (-1)^c\, \zeta^{\binom{c+1}{2}} .
$$
*Then*

1. $\displaystyle \sum_{n=0}^{N-1} \zeta^{\,n+1}\, a_n^2 \;=\; \sum_{n=0}^{N-1} b_n ;$

2. $\displaystyle \sum_{n=0}^{N-1} a_n^2 \;=\; \sum_{n=0}^{N-1} \Psi_n\, b_n .$

Item 1 is the theorem of Bryson, Ono, Pitman and Rhoades \cite{bryson-ono-pitman-rhoades2012} that the generating function $U(x;q) = \sum_{n \ge 0} (-xq;q)_n(-x^{-1}q;q)_n\, q^{n+1}$ of strongly unimodal sequences, at $x = -1$, agrees at a root of unity with Kontsevich's strange function $F(q) = \sum_{n \ge 0} (q;q)_n$ \cite{zagier2001strange} at the inverse root: for $R = \mathbb{C}$ and $\zeta$ a primitive $N$-th root of unity the left side is $U(-1;\zeta)$ and the right side is $F(\zeta^{-1})$, since $(\zeta;\zeta)_n = (\zeta^{-1};\zeta^{-1})_n = 0$ for $n \ge N$. Item 2 has the shape of a finite form at a root of unity of the $q$-series identity
$$
  \sum_{n \ge 0} \frac{q^{n(n+1)}}{(q;q)_n^2} \;=\; \frac{1}{(q;q)_\infty} \sum_{n \ge 0} (-1)^n q^{\binom{n+1}{2}},
$$
which is an identity of Fine; $\Psi_n$ is a partial sum of the false theta series on the right. The Lean proof of item 2 is the one given below. Both items are ring identities: no division, no limit and no choice of a primitive root are used.
