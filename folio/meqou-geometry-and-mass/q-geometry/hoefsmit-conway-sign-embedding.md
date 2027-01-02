*The [Hoefsmit seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form) \cite{hoefsmit1974} diagonalises the Young--Jucys--Murphy elements of $H_n(q)$ along the branching forest of standard tableaux with at most two rows. Writing $\mathrm{Tab}(\lambda)$ for the standard tableaux of shape $\lambda \vdash n$ and $g \colon \{+, -\}^* \to \mathbb{Q}$ for Gonshor's dyadic evaluation of finite sign words (Conway's $\{L \mid R\}$ construction from $0$ \cite{conway1976,gonshor1986}), there is a canonical injective map*
$$
  \Phi \;=\; g \circ s \;:\; \bigsqcup_{\lambda \vdash n,\, \ell(\lambda) \le 2} \mathrm{Tab}(\lambda) \;\hookrightarrow\; \mathbb{Q},
$$
*where $s(t) \in \{+, -\}^{n-1}$ is the row-addition sign sequence of $t$, such that:*

1. *The empty tableau ($n = 0$) and singleton tableau ($n = 1$) both map to $0$; for every $n \ge 2$, the one-row tableau $(n)$ maps to $n - 1 > 0$.*
2. *Every Young--Jucys--Murphy branching edge $t \to t'$ corresponds uniquely to appending $+$ (new box in row $1$) or $-$ (new box in row $2$) to $s(t)$; every size-$n$ tableau ($n \ge 1$) has $|s(t)| = n - 1$, and $t \mapsto s(t)$ is injective.*
3. *For every $n \ge 3$, there exists a sign word of length $n - 1$ that is not the sign sequence of any standard two-row tableau.*
