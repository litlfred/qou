The $T$-action on $A$ extends to the non-commutative de Rham complex
by automorphisms of differential graded algebras
([weight decomposition](#def:weight-decomposition)), so $d$ is
$T$-equivariant and preserves weights.  Hence $d$ commutes with the
weight projections: $\pi_V \circ d = d \circ \pi_V$ and
$\pi_H \circ d = d \circ \pi_H$.

*$d_q$ satisfies (1)–(3).*  On a horizontal form $\alpha = \pi_H\alpha$
one has $\pi_V d\alpha = d\pi_V\alpha = 0$, so
$d_q\alpha = q^{-1} d\alpha$.  On a vertical form $\alpha = \pi_V\alpha$
one has $\pi_V d\alpha = d\pi_V\alpha = d\alpha$, so
$d_q\alpha = q^{-1}d\alpha + (1 - q^{-1})d\alpha = d\alpha$.  Linearity
over $R$ is clear from the formula.

*Uniqueness.*  Let $d'$ satisfy (1), (2), (3).  Since
$\pi_H + \pi_V = \mathrm{id}$, every form splits uniquely as
$\alpha = \pi_H\alpha + \pi_V\alpha$, and $R$-linearity gives
$d'\alpha = q^{-1} d\pi_H\alpha + d\pi_V\alpha$.  By the commutation
above, $q^{-1} d\pi_H + d\pi_V = q^{-1} d + (1 - q^{-1}) d\pi_V
= q^{-1} d + (1 - q^{-1})\pi_V d = d_q$.  Hence $d' = d_q$.  $\square$
