Part 1 is a direct induction on the rewriting rule for $\sigma$; part 2 rests on the observation that multiplying on the right by $\sigma$ multiplies $\chi$ by $q$, and multiplying by $\sigma^{-1}$ multiplies it by $q^{-1}$. The rewriting changes the coefficients $a, b$ in a complicated way, but it does not change $\chi$ except by these factors. The reason is that $q$ is a root of the same quadratic $X^2 = hX + 1$ that defines the rewriting rule: $q^2 = (q - q^{-1})q + 1$.

*Part 1.* The rule for $\sigma$ gives the recursion $a_{m+1} = b_m + h a_m$ and $b_{m+1} = a_m$, starting from $(b_0, a_0) = (1, 0)$. Both closed forms hold at $m = 0$: $(q + q^{-1}) \cdot 0 = 1 - 1$ and $(q + q^{-1}) \cdot 1 = q^{-1} + q$. Suppose they hold at $m$. For $b_{m+1} = a_m$ the claim is that $q^m - (-q^{-1})^m$ equals $q^{-1} q^{m+1} + q(-q^{-1})^{m+1}$, and indeed the right side is $q^m - (-q^{-1})^m$ because $q^{-1}q = 1$. For $a_{m+1} = b_m + h a_m$,
$$
  (q + q^{-1})\, a_{m+1} = q^{-1} q^m + q(-q^{-1})^m + (q - q^{-1})\bigl(q^m - (-q^{-1})^m\bigr) = q^{m+1} - (-q^{-1})^{m+1} ,
$$
since the $q^m$ terms combine to $q^{-1}q^m + q^{m+1} - q^{-1}q^m = q^{m+1}$, and the $(-q^{-1})^m$ terms to $(q - q + q^{-1})(-q^{-1})^m = q^{-1}(-q^{-1})^m = -(-q^{-1})^{m+1}$. Finally, three applications of the rule for $\sigma$ to $(1, 0)$ give $(0, 1)$, then $(1, h)$, then $(h, 1 + h^2)$, which is $\operatorname{NF}(\sigma^3) = h + (h^2 + 1)\sigma$.

*One step (for part 2).* For $\sigma$, the new normal form is $a + (b + ha)\sigma$, so
$$
  \chi = a + q(b + ha) = qb + (1 + qh)\,a = qb + q^2 a = q\,(b + qa),
$$
using $1 + qh = 1 + q^2 - qq^{-1} = q^2$. For $\sigma^{-1}$, the new normal form is $(a - hb) + b\sigma$, so
$$
  \chi = a - hb + qb = a + (q - h)\,b = a + q^{-1} b = q^{-1}(b + qa),
$$
using $q - h = q^{-1}$. In both cases $\chi$ is multiplied by $q^{\varepsilon}$, where $\varepsilon = \pm 1$ is the sign of the letter.

*Part 2.* The index character turns each reduction step into multiplication by a scalar, so induct on the length of $w$, carrying an arbitrary starting element: reducing the letters of $w$ one at a time from a starting element $x$ multiplies $\chi(x)$ by $q^{\varepsilon_1} \cdots q^{\varepsilon_m} = q^{\operatorname{wr}(w)}$. The empty word changes nothing, and each further letter contributes its factor by the one-step computation. Starting from $x = 1$, which has $\chi(1) = 1$, gives $\chi(\operatorname{NF}(w)) = q^{\operatorname{wr}(w)}$.

*Corollary.* The writhe is additive under concatenation, and $\operatorname{wr}(\sigma\sigma) = 2$. So by part 2, $\chi(\operatorname{NF}(w\sigma\sigma)) = q^{\operatorname{wr}(w) + 2} = q^2\, \chi(\operatorname{NF}(w))$. $\square$

As a consistency check, applying $\chi$ to the closed forms of part 1 gives $(q + q^{-1})(b_m + q a_m) = q^{m-1} + q^{m+1} = (q + q^{-1})\,q^m$, in agreement with part 2 for $w = \sigma^m$. It is only a check, because $q + q^{-1}$ need not be cancellable in $R$; part 2 itself never divides.
