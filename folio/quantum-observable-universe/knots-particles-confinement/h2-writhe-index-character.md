Let $R$ be a commutative ring, $q \in R$ a unit and $h = q - q^{-1}$. In $H_2(q)$ the single rule $\sigma^2 \to h\sigma + 1$ is a Gröbner--Shirshov basis \cite{bokut2001} (the case $n = 2$ of Proposition \ref{prop:hecke-groebner-shirshov-basis}), so every element has a unique [normal form](#def:hecke-normal-form) $b + a\sigma$ with $a, b \in R$. For a signed braid word $w = \sigma^{\varepsilon_1} \cdots \sigma^{\varepsilon_m}$, $\varepsilon_j = \pm 1$, let $\operatorname{NF}(w) = b_w + a_w \sigma$ be obtained from $1$ by multiplying on the right by the letters in order and reducing at each step, with
$$
  (b + a\sigma)\,\sigma = a + (b + ha)\,\sigma, \qquad
  (b + a\sigma)\,\sigma^{-1} = (a - hb) + b\,\sigma ,
$$
the second rule coming from $\sigma^{-1} = \sigma - h$. Let $\operatorname{wr}(w) = \varepsilon_1 + \cdots + \varepsilon_m$ be the writhe, and let $\chi(b + a\sigma) = b + qa$ be the index character, the one-dimensional representation $\sigma \mapsto q$ read on the normal form.

1. *(Normal form of powers.)* For $m \geq 0$, the normal form $\operatorname{NF}(\sigma^m) = b_m + a_m\sigma$ satisfies
$$
  (q + q^{-1})\, a_m = q^m - (-q^{-1})^m, \qquad
  (q + q^{-1})\, b_m = q^{-1} q^m + q\,(-q^{-1})^m ,
$$
and in particular $\operatorname{NF}(\sigma^3) = h + (h^2 + 1)\,\sigma$.
2. *(Writhe character.)* For every signed word $w$,
$$
  \chi\bigl(\operatorname{NF}(w)\bigr) = q^{\operatorname{wr}(w)} .
$$

*Corollary.* Appending two positive crossings multiplies the index character by $q^2$: $\chi(\operatorname{NF}(w\sigma\sigma)) = q^2\, \chi(\operatorname{NF}(w))$.

In part 1 the factor $(q + q^{-1})$ is kept on the left, so no division is needed; the coefficients are Lucas sequences in $q$ and $-q^{-1}$, and the closure of $\sigma^m$ is the torus link $T_{2,m}$. The same closed form appears in Proposition \ref{prop:three-strand-ladder-character}, where $-a_m$ is the off-diagonal entry of the matrix of $\sigma_0^m$ on the two-dimensional block of $H_3(q)$. The normal form of every word lies in the two-dimensional span of $1$ and $\sigma$, so it does not record how many rewrites produced it, and $\sigma^m$ is not reduced for any $m \geq 2$. Part 2 says that the index character of the normal form still recovers the writhe exactly. It is the case $n = 2$, without averaged crossings and without any hypothesis on $2$, of the first formula of Proposition \ref{prop:hecke-1d-irrep-closed-form-character}.
