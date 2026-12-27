*Let $R$, $q$, $V$, $C_n$, $c_m$ and $p_k$ be as in [the previous proposition](#prop:casimir-polynomial-n-strands), with $q^a - 1$ a unit for every $a \ne 0$, and let $h = q - q^{-1}$. For $j \in \mathbb{Z}$ let $V^{\otimes n}[j]$ be the space of vectors $v$ with $Kv = q^jv$.*

*(a) For every $j \in \mathbb{Z}$, $m \ge 0$ and $v \in V^{\otimes n}[j]$,*
$$
  h^{2m}\,E^mF^m\,v = \prod_{i=0}^{m-1} (C_n - c_{j-2-2i})\;v .
$$

*(b) For $m \ge 0$ the operator $F^m$ maps $V^{\otimes n}[m]$ bijectively onto $V^{\otimes n}[-m]$. The inverse is*
$$
  \Phi_m = h^{2m}\,G_m\,E^m, \qquad
  G_m = \sum_{k\,:\;n-2k \ge m} \;\prod_{i=0}^{m-1} \frac{1}{c_{n-2k} - c_{m-2-2i}}\;\,p_k .
$$

*(c) If an operator $X$ on $V^{\otimes n}$ commutes with $E$, $F$ and $K$, then it has the same trace on $V^{\otimes n}[m]$ and on $V^{\otimes n}[-m]$.*

The weight of a state is twice the third component of its isospin, up to sign, so (c) compares a nucleus with its mirror. For operators $X$ in the image of the Hecke algebra this is [already known for every unit $q$](#prop:hecke-weight-trace-charge-symmetric), also at roots of unity, by a different argument. The present result adds the map itself: $F^m$ carries each state to its mirror state, and $\Phi_m$ carries it back. For this map the condition on $q$ cannot simply be dropped. On two strands $F^2(e_0e_0) = (q + q^{-1})\,e_1e_1$, which is zero if $q^2 = -1$.
