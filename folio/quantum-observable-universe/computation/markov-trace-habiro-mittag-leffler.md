*Let $T_w \in H_n(q)$ be a closed braid word, let $u = q^{1/2}$, and let
$f_w(u) = \mathrm{tr}_M(T_w)\big|_{q = u^2} \in \mathbb{Q}(u)$ be its Markov
trace at $z = q^3/(q^2+1)$. Then $f_w = \widetilde N / D$ with
$\widetilde N \in \mathbb{Z}[u]$ and $D(u) = u^{e}(u^4+1)^{n-1}$ for some $e \ge 0$, and
$\widetilde N$ has two exact rewritings:*

1. *the **cyclotomic (Habiro) expansion** $\widetilde N = \sum_{m<M} a_m(u)\,(u;u)_m$,
   a finite sum with $a_m \in \mathbb{Z}[u]$ and $\deg a_m \le m$, the image of
   $\widetilde N$ in the :refterm[Habiro ring]{#habiro-ring} under the embedding
   $\mathbb{Z}[u] \hookrightarrow \widehat{\mathbb{Z}[u]}$ of the
   Habiro completion; and*

2. *the **partial-fraction (Mittag-Leffler) decomposition**
   $f_w = P(u) + A(u)\,u^{-e} + B(u)/(u^4+1)^{n-1}$ with $P, A, B \in \mathbb{Z}[u]$,
   $\deg A < e$, $\deg B < 4(n-1)$: the entire part, the principal part at $u = 0$, and the
   cyclotomic part of the [residue spectral sum](#prop:gb-residue-spectral-sum).*

*For every $q_0 > 0$, with $u_0 = q_0^{1/2}$, the two values agree:*

$$
  \frac{\sum_{m<M} a_m(u_0)\,(u_0;u_0)_m}{D(u_0)}
  \;=\; f_w(u_0) \;=\;
  P(u_0) + \frac{A(u_0)}{u_0^{e}} + \frac{B(u_0)}{(u_0^4+1)^{n-1}} .
$$
