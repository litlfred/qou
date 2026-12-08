**Proof.** The relation $xy = q\,yx$ says that swapping $x$ past $y$ costs a factor $q$. Inverting both sides turns it into a rule for swapping $y^{-1}$ past $x^{-1}$, and the product $zw$ contains exactly one such pair in the wrong order; moving it costs $q^{-1}$, after which everything cancels.

*Inverting the relation.* The inverse of $xy$ is $y^{-1}x^{-1}$, and the inverse of $q\,yx$ is $q^{-1}x^{-1}y^{-1}$, because the scalar $q$ is central and a unit. Hence
$$
  y^{-1}x^{-1} = q^{-1}\, x^{-1}y^{-1} .
$$
Concretely: $(y^{-1}x^{-1})(xy) = 1$, so $(y^{-1}x^{-1})(yx) = q^{-1}$ after substituting $xy = q\,yx$ and multiplying by $q^{-1}$; multiplying on the right by $x^{-1}y^{-1}$, the inverse of $yx$, gives the display.

*The transition.* Regroup $zw$ around the middle pair and apply the inverted relation:
$$
  z\,w = x\,(y^{-1}x^{-1})\,y = q^{-1}\, x\,x^{-1}\,y^{-1}\,y = q^{-1} .
$$

*The commuting case.* When $xy = yx$, the relation holds with $q = 1$, and the same computation gives $zw = 1$.

In Lean, `spectral_chart_correspondence` is this computation, with the inverted relation as its intermediate step, and `spectral_chart_classical` is the specialisation to $q = 1$. $\square$
