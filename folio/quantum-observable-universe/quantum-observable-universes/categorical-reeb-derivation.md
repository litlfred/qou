Let $A$ be a :refterm[Frobenius--Hopf aether]{#frobenius-hopf-aether} in a :refterm[rigid monoidal category]{#rigid-monoidal-category} $\mathbf{C}$, with multiplication $\mu$, unit $\eta$ and contact form $\varTheta \colon A \to \mathbf{1}$.

A **Reeb step** is a morphism $\varphi_q \colon A \to A$ such that:

1. **Algebra automorphism:** $\varphi_q \circ \mu = \mu \circ (\varphi_q \otimes \varphi_q)$ and $\varphi_q \circ \eta = \eta$.
2. **Periodicity:** $\varphi_q^{\Omega_q} = \mathrm{id}_A$ for a positive integer $\Omega_q$, taken smallest; in particular $\varphi_q$ is invertible.
3. **Normalization:** the step preserves the contact form, $\varTheta \circ \varphi_q = \varTheta$.

When $\mathbf{C}$ is preadditive and $\otimes$ is additive in each variable, the **:defterm[categorical Reeb derivation]{#categorical-reeb-derivation}** of $\varphi_q$ is the difference
$$
\xi_q = \varphi_q - \mathrm{id}_A .
$$
It kills the unit, $\xi_q \circ \eta = 0$, annihilates the contact form, $\varTheta \circ \xi_q = 0$, and satisfies the **twisted Leibniz rule**
$$
\xi_q \circ \mu = \mu \circ (\xi_q \otimes \varphi_q) + \mu \circ (\mathrm{id}_A \otimes \xi_q),
$$
which is the shape of a $q$-difference operator. Its iterates are $\varphi_q^{k} = (\mathrm{id}_A + \xi_q)^{k}$, and $\Omega_q$ is the **period** of the Reeb derivation.

The derivation is a difference, not a derivative: an untwisted Leibniz rule $\xi \circ \mu = \mu \circ (\xi \otimes \mathrm{id} + \mathrm{id} \otimes \xi)$ forces $\xi \circ \eta = 0$, so no positive iterate of such a $\xi$ returns the unit, and $\xi^{\Omega} = \mathrm{id}_A$ with $\Omega > 0$ holds only on the zero algebra. The statement needs no division in the ground ring.
