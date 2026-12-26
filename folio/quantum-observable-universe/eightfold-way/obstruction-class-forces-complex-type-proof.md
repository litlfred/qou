If $\rho \cong \rho^{*}$, then $\sigma(\rho) = \sigma(\rho^{*}) = -\sigma(\rho)$, so $2\sigma(\rho) = 0$, and $2$ is invertible in $\mathbb Z/3$, so
$\sigma(\rho) = 0$ (`obs_eq_zero_of_selfDual`). The second form is the contrapositive (`not_selfDual_of_obs_ne_zero`).

The cocycle statement is proved in `ObstructionH2`. There $Z^2$ and $B^2$ are the $\mathbb Z/3$-submodules of cocycles and
coboundaries for the trivial action, and $H^2 = Z^2/B^2$. Changing the lift by $t \colon \Gamma \to \mathbb Z/3$ shifts the cocycle by
the coboundary $t(g) + t(h) - t(gh)$, so the class does not depend on the lift (`twist_mem_B2`). Negating a cocycle negates its
class, and cohomologous cocycles have equal classes (`obs_dual_holds`, `obs_congr_holds`). A cocycle cohomologous to its
negation therefore has a class $x$ with $x = -x$ in a $\mathbb Z/3$-module, so $x = 0$ (`eq_zero_of_eq_neg_module`,
`cls_eq_zero_of_cohomologous_neg`).

The group theory behind the two hypotheses is also checked (`cocycle_map`, `cocycle_dual`, `cocycle_conj_of_comm`,
`obs_neg_of_inv`). Inverse-transpose is a homomorphism, so the dual lift's cocycle is the image of the original. Given that it
inverts the centre (a hypothesis of `cocycle_dual`), inversion in $\mu_3$ is negation in $\mathbb Z/3$. A conjugate lift has the same
cocycle provided the cocycle commutes with the conjugator (a hypothesis of `cocycle_conj_of_comm`, met because the cocycle is
central). These lemmas do not build an instance of the hypothesis class.
