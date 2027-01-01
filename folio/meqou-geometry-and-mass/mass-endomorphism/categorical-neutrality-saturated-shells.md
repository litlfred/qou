**Reading.** The mass at a saturated shell $n \in \{8, 20, 28, 50, 82, 126\}$ is read as neutral: a mass endomorphism $\Phi_n$ of $A^{\otimes n}$, built from the [mass integrand](#def:mass-identity) in a rigid :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} that satisfies the :refterm[aether]{#meqou-annexes:aether} axioms ([Frobenius–Hopf aether](#meqou-foundations:def:frobenius-hopf-aether)), should be fixed by the full twist,

$$
  \Delta_n^2 \cdot \Phi_n \;=\; \Phi_n \cdot \Delta_n^2 \;=\; \Phi_n .
$$

This is not yet a statement that could be true or false, because $\Phi_n$ is not defined as an element of $\mathrm{End}_{\mathbf{C}}(A^{\otimes n})$.

Two facts limit any definition.

1. Suppose $\Phi_n$ lies in the image of $H_n(q)$ with $q$ generic. Then it is fixed exactly when it is supported on the blocks $\lambda \vdash n$ of content sum zero ([block support](#prop:full-twist-block-support)). At $n = 2$ there is no such block, so there the reading would force $\Phi_2 = 0$.
2. Suppose $\Phi_n = f^{\otimes n}$, where $f$ factors through the unit object. Then the braiding of each adjacent pair of factors fixes $\Phi_n$, so every braid fixes it, at every $n$. This choice does not single out the saturated shells.
