*The reflection.* On $V^{\otimes n}$ let $\pi$ be the permutation of the basis that reverses the order of the factors and exchanges $u$ and $d$ in each of them. Then $\pi^2 = 1$. For an operator $A$ write $\bar A = \pi A\pi$. The following hold.

- $\overline{\check R} = \check R$ on two strands, because $\pi$ exchanges $uu$ and $dd$ and fixes $ud$ and $du$. So $\overline{\check R_i} = \check R_{n-i}$ on $n$ strands.
- $\bar K = K^{-1}$, $\bar E = F_-$ and $\bar F_- = E$ on $V^{\otimes n}$. For $E$, the term with $E$ at the factor $j$ has $K$ at all later factors. After the reflection it has $F_-$ at the factor $n + 1 - j$ and $K^{-1}$ at all earlier factors, which is the corresponding term of $F_-$.
- $\bar C_n = C_n$. Indeed $\bar C_n = h^2EF_- + qK^{-1} + q^{-1}K$, and $h(EF_- - F_-E) = K - K^{-1}$ on $V^{\otimes n}$: this is true on $V$, and the coproduct preserves it. So $h^2EF_- = h^2F_-E + (q - q^{-1})(K - K^{-1})$.
- On $W \otimes W$ we have $\overline{A \otimes A'} = \bar A' \otimes \bar A$, where the bar on the right is the one on $W$. Hence $\bar X = X$.
- $\bar B = \check R_3\check R_2\check R_1\,\check R_4\check R_3\check R_2\,\check R_5\check R_4\check R_3$. Since $\check R_i\check R_j = \check R_j\check R_i$ for $|i - j| \ge 2$, both $B$ and $\bar B$ are equal to $\check R_3\,\check R_2\check R_4\,\check R_1\check R_3\check R_5\,\check R_2\check R_4\,\check R_3$. So $\bar B = B$ and $\bar M = M$.

*The half twist.* Let $D = \check R_1\check R_2\check R_1$ on $W$. It is invertible, and by the braid relation $D\check R_1 = \check R_2D$ and $D\check R_2 = \check R_1D$. For $w$ as in the proposition, $\bar w$ is $w$ with the indices $1$ and $2$ exchanged. So $\bar w = DwD^{-1}$. The operators $\check R_i$ commute with $E$, $F_-$ and $K$, by a direct check on $V \otimes V$, and they keep the number of factors $u$. So $D$ commutes with $E$, $F_-$, $K$, $C_3$ and $P_{\mathrm n}$, and $D \otimes D$ commutes with $X$. By the braid relations $B\check R_i = \check R_{i+3}B$ and $B\check R_{i+3} = \check R_iB$ for $i = 1, 2$. So $M = B^2$ commutes with $\check R_1, \check R_2, \check R_4, \check R_5$, hence with $D \otimes D$.

*The traces.* The permutation $\pi$ on $W$ exchanges the vectors with two factors $u$ and those with one, so $\bar P_{\mathrm p} = P_{\mathrm n}$. On the image of $P_{\mathrm n}$ the operator $K$ is the number $q^{-1}$, so $P_{\mathrm n}K^{-1} = q^2P_{\mathrm n}K$. Therefore
$$
  \overline{P_{\mathrm p}Kw} = P_{\mathrm n}K^{-1}\bar w = q^2\,P_{\mathrm n}K\,DwD^{-1} = q^2\,D\,(P_{\mathrm n}Kw)\,D^{-1} .
$$
Let $Y$ be $M$ or $MX$. Then $\bar Y = Y$, and $Y$ commutes with $D \otimes D$. A trace does not change under $A \mapsto \bar A$. So
$$
  T_{\mathrm p}(w, w'; Y) = \operatorname{tr}\bigl((\overline{P_{\mathrm p}Kw'} \otimes \overline{P_{\mathrm p}Kw})\,Y\bigr)
  = q^4\operatorname{tr}\bigl((D \otimes D)(P_{\mathrm n}Kw' \otimes P_{\mathrm n}Kw)(D \otimes D)^{-1}\,Y\bigr) = q^4\,T_{\mathrm n}(w', w; Y) .
$$
For $w = w'$ take the product of this equation for $Y = MX$ with $T_{\mathrm n}(w, w; M)$, and the product of the equation for $Y = M$ with $T_{\mathrm n}(w, w; MX)$. Both right sides are $q^4\,T_{\mathrm n}(w, w; MX)\,T_{\mathrm n}(w, w; M)$. $\square$
