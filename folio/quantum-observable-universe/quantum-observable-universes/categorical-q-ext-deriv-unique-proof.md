The proposition has two halves of different strength. Uniqueness is almost formal: every form splits into a horizontal and a vertical part, so a linear map is determined by what it does on each part, and conditions (1) and (2) say what that is. The real content is that the explicit formula for $d_q$ has these values on the two parts, and this rests on one fact, that $d$ commutes with the weight projections.

**$d$ commutes with the projections.** In the [weight decomposition](#def:weight-decomposition), $\pi_H$ and $\pi_V$ project onto the weight-zero and the non-zero-weight summands for the action of the maximal torus $T$. That action extends to the non-commutative de Rham complex by automorphisms of differential graded algebras, so each element of $T$ commutes with $d$. An equivariant map sends a form of weight $n$ to a form of the same weight $n$, so $d$ preserves the weight grading, and therefore
The idea is that $d_q$ is $d$ followed by a fixed rescaling of the output. Every form splits into a horizontal and a vertical part by the :refterm[contact projections]{#contact-projection}, so a morphism into $\Omega^{k+1}(A)$ is known once its horizontal and its vertical part are known. Conditions (1) and (2) name both parts in terms of $d$ alone, which gives uniqueness at once; what has to be checked is that the explicit formula meets them, and that uses only that $\pi_V$ is idempotent.

**Uniqueness.** Let $D$ satisfy (1) and (2). Since $\pi_H + \pi_V = \mathrm{id}$ and composition distributes over sums of morphisms,

$$
  D = \pi_H \circ D + \pi_V \circ D = q^{-1}\,\pi_H \circ d + \pi_V \circ d .
$$

The right-hand side does not mention $D$, so any two morphisms with (1) and (2) are equal. Substituting $\pi_H = \mathrm{id} - \pi_V$ turns it into $q^{-1}d + (1 - q^{-1})\,\pi_V \circ d$, which is the defining formula of the [categorical $q$-exterior derivative](#def:categorical-q-ext-deriv). Equivalently, $D = T_q \circ d$ with $T_q = q^{-1}\pi_H + \pi_V$: the operator $T_q$ leaves the vertical part of a form alone and multiplies the horizontal part by $q^{-1}$.

**The formula satisfies (1) and (2).** Idempotency $\pi_V^2 = \pi_V$ gives $\pi_H\pi_V = \pi_V - \pi_V^2 = 0$ and $\pi_V\pi_H = 0$, so the two projections annihilate each other's images. Applying them to $d_q = q^{-1}d + (1 - q^{-1})\,\pi_V d$,

$$
  \pi_H \circ d_q = q^{-1}\,\pi_H d + (1 - q^{-1})\,\pi_H\pi_V d = q^{-1}\,\pi_H d, \qquad
  \pi_V \circ d_q = q^{-1}\,\pi_V d + (1 - q^{-1})\,\pi_V^2 d = \pi_V d .
$$

These are (1) and (2). For the contact projection $\pi_V = \varTheta_A \wedge \iota_\xi$, idempotency is the hypothesis of the statement; it holds in the classical contact model, where $\iota_\xi$ is a graded derivation with $\iota_\xi^2 = 0$, $\varTheta_A \wedge \varTheta_A = 0$ and $\varTheta_A(\xi) = 1$, as recorded in the [categorical Reeb derivation](#def:categorical-reeb).

The commutation is where the reading of $\pi_V$ matters. If $\pi_V$ were instead the contact projection $\varTheta \wedge \iota_\xi$ of the Reeb decomposition, it would not commute with $d$: on $\mathbb{R}^3$ with $\varTheta = dz - y\,dx$ and $\xi = \partial_z$, the function $z$ is horizontal but $\pi_V dz = \varTheta \neq 0$, and the formula would fail (1). The argument uses the weight projection of the definition. The Lean theorem `CategoricalQExtDeriv.unique` proves a weaker statement, that two bundled structures with the same $d$, $\pi_V$ and $q$ are equal; the characterisation by (1) to (3) is not formalised. $\square$
**Why the conditions are on the output.** A characterisation by inputs, that $d_q$ acts as $q^{-1}d$ on horizontal forms and as $d$ on vertical ones, would need $\pi_V$ to commute with $d$, so that $d$ carries horizontal forms to horizontal forms. The contact projection does not. On $\mathbb{R}^3$ with $\varTheta = dz - y\,dx$ and $\xi = \partial_z$, the function $z$ is horizontal, yet $dz$ has vertical part $\varTheta \wedge \iota_\xi dz = \varTheta$, so $d_q z = q^{-1}dz + (1 - q^{-1})\varTheta \neq q^{-1}dz$. In general $d_q\alpha - q^{-1}d\alpha = (1 - q^{-1})\,\pi_V d\alpha$, and for horizontal $\alpha$ Cartan's formula gives $\pi_V d\alpha = \varTheta_A \wedge \mathcal{L}_\xi\alpha$, so in the classical contact model, for $q \neq 1$, the input description holds on a horizontal form exactly when it is invariant under the Reeb flow. The torus-weight projection $\mathrm{wt}_{\neq 0}$ of the [weight decomposition](#def:weight-decomposition) does commute with $d$, because the torus acts by automorphisms of the differential graded algebra; for that projection the input and output descriptions agree, but it is not the projection in the formula for $d_q$.

**Lean.** The theorem `CategoricalQExtDeriv.unique` proves a weaker statement: two bundled structures with the same Frobenius–Hopf object, $d$, $\pi_V$ and $q$ are equal, the inverse of $q$ being forced. It does not formalise the characterisation by (1) and (2). Its structure carries idempotency of $\pi_V$ as the field `proj_V_idem`, and its `dq` is written `proj_V ≫ d_classical`, which in diagrammatic order composes $\pi_V$ before $d$; the narrative composes $d$ first. $\square$
