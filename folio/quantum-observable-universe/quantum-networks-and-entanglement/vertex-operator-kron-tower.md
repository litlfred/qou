*Let $L$ be an [electrical network](#def:electrical-network) whose conductances lie in $H_{n+1}$, and let $(L/u)_{cd} = L_{cd} - L_{cu}\,p\,L_{ud}$ be the entry left by the [Kron reduction](#prop:kron-reduction) of a vertex $u$ with pivot inverse $p$. Let $E_n$, $\sigma_n$ and the modes $a_m$ be those of the [vertex operator](#def:vertex-operator), with $E_n \circ \iota = \mathrm{id}$, $h = q - q^{-1}$ and Markov parameter $z = E_n(\sigma_n)$.*

1. *Old strands. If $u$ couples to $c$ and $d$ only through the level below, $L_{cu} = \iota(x_0)$ and $L_{ud} = \iota(y_0)$, then the zero mode of the reduced entry is left multiplication by the reduced entry of the traced network, with pivot $E_n(p)$:*
$$
  (L/u)_{cd,\,0}(x) = \bigl(E_n(L_{cd}) - x_0\,E_n(p)\,y_0\bigr)\,x .
$$
2. *New strand. For a pivot $\alpha = a + b\,\sigma_n$ with $\Delta = a(a + bh) - b^2$ a unit and $p = \Delta^{-1}\bigl((a + bh) - b\,\sigma_n\bigr) = \alpha^{-1}$,*
$$
  E_n(\alpha)\,E_n(p) = 1 + \Delta^{-1} b^2\,(1 + hz - z^2),
$$
*so tracing the pivot and then inverting agrees with inverting and then tracing exactly when $b^2(1 + hz - z^2) = 0$.*
3. *At the Jones–Ocneanu value $z(q^2+1) = q^3$, $(q^2+1)^2(1 + hz - z^2) = q^4 + q^2 + 1$, and $1 + hz - z^2 = (z + q^{-1})(q - z)$. The defect of item 2 vanishes only when $b^2(q^4 + q^2 + 1) = 0$, so at generic $q$ the vertex operator does not commute with Kron reduction on the new strand.*
