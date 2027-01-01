All three items follow directly by $2 \times 2$ matrix multiplication in $\mathrm{M}_2(R)$ using only the commutative-ring axioms and the unit identity $q \cdot q^{-1} = 1$.

*Item 1 ($T_+ T_- = T_- T_+ = I$).* Direct multiplication gives
$$
  T_+ T_-
  = \begin{pmatrix} h & 1 \\ 1 & 0 \end{pmatrix}
    \begin{pmatrix} 0 & 1 \\ 1 & -h \end{pmatrix}
  = \begin{pmatrix} 1 & h - h \\ 0 & 1 \end{pmatrix}
  = I,
  \qquad
  T_- T_+
  = \begin{pmatrix} 0 & 1 \\ 1 & -h \end{pmatrix}
    \begin{pmatrix} h & 1 \\ 1 & 0 \end{pmatrix}
  = \begin{pmatrix} 1 & 0 \\ h - h & 1 \end{pmatrix}
  = I.
$$

*Item 2 ($(2T_0)^2 = [2]_q^2\,I$).* First note that in any commutative ring $R$ with $q \in R^{\times}$,
$$
  h^2 + 4
  = (q - q^{-1})^2 + 4
  = q^2 - 2 q q^{-1} + q^{-2} + 4
  = q^2 + 2 q q^{-1} + q^{-2}
  = (q + q^{-1})^2
  = [2]_q^2.
$$
Squaring $2T_0 = \begin{pmatrix} h & 2 \\ 2 & -h \end{pmatrix}$ yields
$$
  (2T_0)^2
  = \begin{pmatrix} h^2 + 4 & 2h - 2h \\ 2h - 2h & 4 + h^2 \end{pmatrix}
  = (h^2 + 4)\,I
  = [2]_q^2\,I.
$$

*Item 3 ($T_0^2 = (\iota^2 [2]_q^2)\,I$ when $2\iota = 1$).* Squaring $T_0 = \begin{pmatrix} h\iota & 1 \\ 1 & -h\iota \end{pmatrix}$ gives off-diagonal entries $h\iota - h\iota = 0$ and diagonal entries
$$
  (h\iota)^2 + 1
  = \iota^2 h^2 + (2\iota)^2
  = \iota^2 (h^2 + 4)
  = \iota^2 [2]_q^2,
$$
where $1 = (2\iota)^2 = 4\iota^2$ uses $2\iota = 1$. Hence $T_0^2 = (\iota^2 [2]_q^2)\,I$. $\square$
