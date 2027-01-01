First compute the action on powers. $E$ kills $v$, so by the Leibniz rule it kills every power of $v$. On powers of $u$, the rule gives $E(u^{b+1}) = u^b\,v + E(u^b)\,q^{-1}u$, and $u^b v = q^b\,v u^b$, so the coefficient $c_b$ in $E(u^b) = c_b\, v u^{b-1}$ obeys $c_{b+1} = q^b + q^{-1} c_b$. That is the recursion of the quantum integer, so $c_b = [b] = q^{b-1} + q^{b-3} + \cdots + q^{1-b}$. In the same way $F(v^{a+1}) = [a+1]\, v^a u$ and $F$ kills powers of $u$. Hence
$$
  E(v^a u^{b}) = [b]\, v^{a+1} u^{b-1}, \qquad F(v^{a+1} u^b) = [a+1]\, v^a u^{b+1},
$$
and $K$ scales $v^a u^b$ by $q^{a-b}$.

So $FE$ scales $v^a u^b$ by $[a+1][b]$, and
$$
  \Delta_q (v^a u^b) = \bigl((q - q^{-1})^2 [a+1][b] + q^{a-b+1} + q^{b-a-1}\bigr) v^a u^b .
$$
Since $(q - q^{-1})[n] = q^n - q^{-n}$, the first term is $(q^{a+1} - q^{-a-1})(q^b - q^{-b})$. Expanding it, the two cross terms $-q^{a+1-b} - q^{b-a-1}$ cancel the two $K$-terms, and what remains is $q^{a+b+1} + q^{-(a+b+1)}$. The scalar depends only on the degree $a + b$.

The monomials span because the set of their linear combinations contains $1$ and is closed under left multiplication by $v$ (which raises $a$) and by $u$ (which, by $u v^a = q^a v^a u$, gives $q^a v^a u^{b+1}$). The irreducible case is the same calculation on the standard basis $v_j$, where $FE$ scales $v_j$ by $[m - j + 1][j]$.
