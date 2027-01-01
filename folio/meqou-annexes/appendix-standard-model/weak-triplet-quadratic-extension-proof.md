The idea is that $E$ has two kinds of $R$-linear maps built from its own structure. Multiplications commute with multiplication by $x$, and the conjugation exchanges $x$ with $x^{-1}$. The neutral map is of the first kind. The charged maps are conjugation followed by a multiplication.

*Item 1.* The conjugation respects products, so $c(xv) = c(x)\,c(v) = x^{-1} c(v)$. The element $x - x^{-1}$ goes to its negative, which gives the second equation.

*Item 2.* Write $\bar e = c(e)$. By item 1, $N W_e v = (x - x^{-1})\,e\,\bar v$ and $W_e N v = -(x - x^{-1})\,e\,\bar v$, so the difference is $W_{2(x - x^{-1})e}\,v$. For two charged maps, $W_e W_f v = e\,\overline{f \bar v} = e \bar f\,v$, so $[W_e, W_f]$ is multiplication by $e \bar f - \bar e f$. With $\bar f = f_0 + f_1 x^{-1}$ this is
$$
  (e_1 f_0 - e_0 f_1)\,x + (e_0 f_1 - e_1 f_0)\,x^{-1} = (e_1 f_0 - e_0 f_1)(x - x^{-1}).
$$

*Item 3.* A map that commutes with multiplication by $x$ is determined by its value $m = m_0 + m_1 x$ at $1$, because $1$ and $x$ span $E$; it is multiplication by $m$. Since $c(1) = 1$, commuting with $c$ gives $\bar m = m$. The coefficient of $x$ in $\bar m = m_0 + d\,m_1 - m_1 x$ is $-m_1$. So $2m_1 = 0$, hence $m_1 = 0$ and $m = m_0 \in R$. For the triplet, $W_1 = c$ by definition, and $x - x^{-1} = x - (d - x) = 2x - d$. Applying $c$ twice does nothing, so $W_x W_1$ is multiplication by $x$. A map that commutes with every $W_e$ therefore commutes with $c$ and with multiplication by $x$, and the first part applies. $\square$
