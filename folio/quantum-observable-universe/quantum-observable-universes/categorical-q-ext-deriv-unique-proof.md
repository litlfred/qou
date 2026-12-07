The proposition has two halves of different strength. Uniqueness is almost formal: every form splits into a horizontal and a vertical part, so a linear map is determined by what it does on each part, and conditions (1) and (2) say what that is. The real content is that the explicit formula for $d_q$ has these values on the two parts, and this rests on one fact, that $d$ commutes with the weight projections.

**$d$ commutes with the projections.** In the [weight decomposition](#def:weight-decomposition), $\pi_H$ and $\pi_V$ project onto the weight-zero and the non-zero-weight summands for the action of the maximal torus $T$. That action extends to the non-commutative de Rham complex by automorphisms of differential graded algebras, so each element of $T$ commutes with $d$. An equivariant map sends a form of weight $n$ to a form of the same weight $n$, so $d$ preserves the weight grading, and therefore

$$
  \pi_V \circ d = d \circ \pi_V, \qquad \pi_H \circ d = d \circ \pi_H .
$$

**The formula has properties (1) to (3).** On a horizontal form $\alpha = \pi_H\alpha$ the commutation gives $\pi_V d\alpha = d\pi_V\alpha = 0$, so $d_q\alpha = q^{-1}d\alpha$. On a vertical form $\alpha = \pi_V\alpha$ it gives $\pi_V d\alpha = d\pi_V\alpha = d\alpha$, so $d_q\alpha = q^{-1}d\alpha + (1 - q^{-1})d\alpha = d\alpha$. Linearity over $R$ holds because $d_q$ is an $R$-linear combination of $R$-linear maps.

**Uniqueness.** Let $d'$ be another morphism with properties (1) to (3). Since $\pi_H + \pi_V = \mathrm{id}$, every form is $\alpha = \pi_H\alpha + \pi_V\alpha$, and linearity with (1) and (2) gives

$$
  d'\alpha = q^{-1} d\pi_H\alpha + d\pi_V\alpha .
$$

This expression does not mention $d'$, so any two such morphisms agree. Rewriting it with $\pi_H = \mathrm{id} - \pi_V$ and the commutation gives $q^{-1}d + (1 - q^{-1})\,d\pi_V = q^{-1}d + (1 - q^{-1})\,\pi_V d = d_q$, so the unique solution is the stated formula.

The commutation is where the reading of $\pi_V$ matters. If $\pi_V$ were instead the contact projection $\varTheta \wedge \iota_\xi$ of the Reeb decomposition, it would not commute with $d$: on $\mathbb{R}^3$ with $\varTheta = dz - y\,dx$ and $\xi = \partial_z$, the function $z$ is horizontal but $\pi_V dz = \varTheta \neq 0$, and the formula would fail (1). The argument uses the weight projection of the definition. The Lean theorem `CategoricalQExtDeriv.unique` proves a weaker statement, that two bundled structures with the same $d$, $\pi_V$ and $q$ are equal; the characterisation by (1) to (3) is not formalised. $\square$
