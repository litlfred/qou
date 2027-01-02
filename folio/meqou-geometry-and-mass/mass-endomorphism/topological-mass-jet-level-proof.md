A cycle acts on the new differentials exactly as it acts on $A$, once for each free generator. So the new part of the trace is a number of copies of the old one, with nothing left over that could change its sign.

*The blocks of left multiplication.* Write $\varrho = (a, \omega)$ with $a \in A$ and $\omega \in \bigoplus_i \Omega_i$. Since products of differentials vanish,
$$
  \varrho \cdot (b, \eta) = (a\,b,\; a\,\eta + b\,\omega) .
$$
On the summand $A$, the diagonal block is multiplication by $a$. On each free generator of each $\Omega_i$, a copy of $A$, the diagonal block is again multiplication by $a$. The element $\omega$ appears only off the diagonal, where it sends $A$ into the differentials.

*The descended trace.* The descent projection keeps the block from $A$ to $A$. Its trace is $\mathrm{tr}_A(a)$, the trace of multiplication by $a$ on $A$.

*The transient trace at $p_i$.* The rest of the map splits over the centres: the part at $p_i$ is what $\varrho$ does to $\Omega_i$, together with what it sends from $A$ into $\Omega_i$. The second piece is off the diagonal and has trace zero. The first is $d_i$ copies of multiplication by $a$, up to off-diagonal terms. Its trace is $d_i\,\mathrm{tr}_A(a)$, which is item 1.

*The equality.* All the pieces are non-negative multiples of the single value $\mathrm{tr}_A(a)$. The total trace is $\bigl( 1 + \sum_i d_i \bigr)\,\mathrm{tr}_A(a)$. Applying $\varphi$ and the absolute value takes the non-negative integers out of each term, and both sides of item 2 equal $\bigl( 1 + \sum_i d_i \bigr)\,|\varphi(\mathrm{tr}_A(a))|$. $\blacksquare$
