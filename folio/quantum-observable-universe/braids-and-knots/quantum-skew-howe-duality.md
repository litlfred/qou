Let $R$ be a commutative ring and $q \in R$ a unit such that $1 - q^m$ is a unit for every integer $m \neq 0$. Let $n \geq 1$, and let the Hecke algebra $H_n(q)$ over $R$, with generators $\sigma_1, \dots, \sigma_{n-1}$ and $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$, act on two $R$-modules $C$ (colour) and $F$ (flavour). Call $w \in C \otimes_R F$ *$q$-exterior* if $(\sigma_i \otimes \sigma_i)\, w = -w$ for every $i$.

For a standard tableau $T$ with $n$ boxes let $c_T(k)$ be the content (column minus row) of the box holding $k$, and put

$$
  \pi_T = \prod_{k=1}^{n} \prod_{\substack{|c| < n \\ c \neq c_T(k)}} \frac{J_k - q^{2c}}{q^{2c_T(k)} - q^{2c}} \in H_n(q),
  \qquad J_1 = 1, \quad J_{k+1} = \sigma_k J_k \sigma_k .
$$

Let $T'$ be the transposed tableau. Choose one standard tableau $T_\lambda$ of each shape $\lambda \vdash n$.

1. The map $w \mapsto \big((\pi_{T_\lambda} \otimes \pi_{T_\lambda'})\, w\big)_\lambda$ is an isomorphism of $R$-modules

$$
  \{\, q\text{-exterior } w \in C \otimes F \,\} \;\cong\; \bigoplus_{\lambda \vdash n} \pi_{T_\lambda} C \otimes \pi_{T_\lambda'} F .
$$

2. If $g : C \to C$ and $g' : F \to F$ are $R$-linear and commute with every $\sigma_i$, then $g \otimes g'$ preserves the $q$-exterior states, and the isomorphism in item 1 commutes with $g \otimes g'$.
