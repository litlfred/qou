Closing one strand of an antisymmetriser gives a multiple of the next smaller one. The multiple is found from the recursion, and the value of a closed strand is then forced by the vanishing of level $k + 1$.

Write $s = r^{-1}\beta$, $d = \dim Y$, and let $\mathrm{cl}$ close the first strand. By the choice of the loop $\mathrm{cl}(\mathrm{id} \otimes g) = d\,g$ and $\mathrm{cl}((\mathrm{id} \otimes g)\, s_1\, (\mathrm{id} \otimes g')) = r^{-1} g g'$. The [recursion for the antisymmetrisers](#prop:two-eigenvalue-strand) reads $[j+1]\,p_{j+1} = q^j P_j - [j]\, P_j s_1 P_j$ in terms of $s$.

*Item 1.* On $k + 1$ strands the right-hand side is antisymmetric, hence zero. Closing the first strand gives $(q^k d - r^{-1}[k])\, p_k = 0$. Between $\omega$ and $\omega^*$ this is $d = r^{-1} q^{-k} [k]$.

*Item 2.* For $j < k$ closing the first strand of $p_{j+1}$ gives
$$
  \mathrm{cl}(p_{j+1}) = \frac{q^j d - r^{-1}[j]}{[j+1]}\; p_j = r^{-1} q^{-k}\, \frac{[k-j]}{[j+1]}\; p_j ,
$$
by the identity $q^{j-k}[k] - [j] = q^{-k}[k-j]$. Closing all strands of $p_i$ one after another multiplies these factors for $j = i-1, \dots, 0$. The product is $(r^{-1}q^{-k})^i\, [k][k-1]\cdots[k-i+1] / [i]!$.

*Item 3.* Close the first $i$ strands of $p_k = \omega^* \omega$. By item 2 the result is $p_{k-i}$ times
$$
  u_i = (r^{-1} q^{-k})^i\, \frac{[i]!\,[k-i]!}{[k]!} ,
$$
which is a unit. Written out, the closed picture is a map from $\Lambda^{k-i} Y$ to the dual of $\Lambda^i Y$, given by $\omega$, followed by a map back, given by $\omega^*$. The two antisymmetrisers can be put in because $\omega$ and $\omega^*$ absorb them. So this composite is $u_i$ times the identity of $\Lambda^{k-i} Y$. Closing the last $k - i$ strands instead gives the composite in the other order, again a unit times the identity. So both maps are isomorphisms, and the pairing is perfect.

*Item 4.* Consider the map $z = (\omega \otimes \mathrm{id}_Y)(\mathrm{id}_Y \otimes \omega^*)$ from $Y$ to $Y$. A strand can be slid across $\omega^*$, over it or under it, so $\mathrm{id}_Y \otimes \omega^*$ is $\omega^* \otimes \mathrm{id}_Y$ followed by $k$ crossings, all $\beta$ or all $\beta^{-1}$. Of these, $k - 1$ meet $\omega$ and each gives the factor $c$ or $c^{-1}$. The last one is closed between $\omega^*$ and $\omega$. By item 3 of the [proposition on the antisymmetriser](#prop:two-eigenvalue-strand), in its mirror form, it gives $r q^k/[k]$ for $\beta$ and $r^{-1} q^{-k}/[k]$ for $\beta^{-1}$. With $c = -rq^{-1}$ the two ways give
$$
  z = (-1)^{k-1}\, \frac{r^k q}{[k]} = (-1)^{k-1}\, \frac{r^{-k} q^{-1}}{[k]} ,
$$
and so $(r^k q)^2 = 1$ on $Y$. $\square$
