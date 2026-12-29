Closing one strand of an antisymmetriser gives a multiple of the next smaller one. The multiple is found from the recursion, and the value of a closed strand is then forced by the vanishing of level $k + 1$.

Write $s = r^{-1}\beta$, $d = \dim Y$, and let $\mathrm{cl}$ close the first strand. By the choice of the loop $\mathrm{cl}(\mathrm{id} \otimes g) = d\,g$ and $\mathrm{cl}((\mathrm{id} \otimes g)\, s_1\, (\mathrm{id} \otimes g')) = r^{-1} g g'$. The [recursion for the antisymmetrisers](#prop:two-eigenvalue-strand) reads $[j+1]\,p_{j+1} = q^j P_j - [j]\, P_j s_1 P_j$ in terms of $s$.

*Item 1.* On $k + 1$ strands the right-hand side is antisymmetric, hence zero. Closing the first strand gives $(q^k d - r^{-1}[k])\, p_k = 0$. Between $\omega$ and $\omega^*$ this is $d = r^{-1} q^{-k} [k]$.

*Item 2.* For $j < k$ closing the first strand of $p_{j+1}$ gives
$$
  \mathrm{cl}(p_{j+1}) = \frac{q^j d - r^{-1}[j]}{[j+1]}\; p_j = r^{-1} q^{-k}\, \frac{[k-j]}{[j+1]}\; p_j ,
$$
by the identity $q^{j-k}[k] - [j] = q^{-k}[k-j]$. Closing all strands of $p_i$ one after another multiplies these factors for $j = i-1, \dots, 0$. The product is $(r^{-1}q^{-k})^i\, [k][k-1]\cdots[k-i+1] / [i]!$.

*A strand between the coform and the volume form.* Let $z = (\mathrm{id}_Y \otimes \omega)(\omega^* \otimes \mathrm{id}_Y)$, a map from $Y$ to $Y$. A strand can be slid across $\omega^*$, over it or under it, so $\omega^* \otimes \mathrm{id}_Y$ is $\mathrm{id}_Y \otimes \omega^*$ followed by $k$ crossings, all $\beta$ or all $\beta^{-1}$. The last $k - 1$ of them meet $\omega$, and each gives the factor $c$ or $c^{-1}$. The first one is closed between $\omega^*$ and $\omega$. By item 3 of the [proposition on the antisymmetriser](#prop:two-eigenvalue-strand) it gives $r q^k/[k]$ for $\beta$. Since $\beta^{-1}$ is a combination of $\beta$ and the identity, it gives $r^{-1} q^{-k}/[k]$ for $\beta^{-1}$. With $c = -rq^{-1}$ the two ways are
$$
  z = (-1)^{k-1}\, \frac{r^k q}{[k]} = (-1)^{k-1}\, \frac{r^{-k} q^{-1}}{[k]} .
$$

*Item 3.* Let $m \colon Y^* \to \Lambda^{k-1} Y$ be the coform $\omega^*$ with its first strand paired with $Y^*$. We show that $m$ has an inverse on each side.

- Close the first strand of $p_k = \omega^* \omega$. The picture falls into two pieces: a map $n \colon \Lambda^{k-1} Y \to Y^*$ made from $\omega$, followed by $m$. By the formula in item 2 the result is $r^{-1} q^{-k} [1]/[k]$ times $p_{k-1}$. So $m n$ is a unit times the identity.
- The strand $z$ is the same picture seen from the other side: up to the unit $z$, the evaluation $Y^* \otimes Y \to \varnothing$ is $m$ followed by the volume form, $\omega\,(m \otimes \mathrm{id}_Y)$. Let $\theta$ be $n m$ divided by the unit above. Then $m \theta = m$ by the first point, so the evaluation does not change when $\theta$ is put on $Y^*$. An endomorphism of $Y^*$ is determined by its evaluation, so $\theta = \mathrm{id}$.

So the loop gives one side and the straightened strand gives the other, and $m$ is an isomorphism.

*Item 4.* This is the equality of the two values of $z$. $\square$
