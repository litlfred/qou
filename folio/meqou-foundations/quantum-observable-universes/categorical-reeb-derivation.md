Let $A$ be a :refterm[Frobenius--Hopf aether]{#frobenius-hopf-aether} in a :refterm[rigid monoidal category]{#rigid-monoidal-category} $\mathbf{C}$, with multiplication $\mu$, unit $\eta$, contact form $\varTheta \colon A \to \emptystrand$, and a $\mathbb{Z}$-grading $A = \bigoplus_n A_n$ by algebra morphisms, the *weight grading*.

A **Reeb step** is a morphism $\varphi_u \colon A \to A$ such that:

1. **Algebra automorphism:** $\varphi_u \circ \mu = \mu \circ (\varphi_u \otimes \varphi_u)$, $\varphi_u \circ \eta = \eta$, and $\varphi_u$ is invertible.
2. **Normalization:** the step preserves the contact form, $\varTheta \circ \varphi_u = \varTheta$.

The subscript $u$ names the unit by which the step acts on the weight grading: on a weight-$n$ element, $\varphi_u$ multiplies by $u^{n}$. No periodicity is required. The two definitions that follow name two specialisations: the thermal step $\varphi_{q^{-2}}$, which is never periodic on a nonzero element of nonzero weight when $q > 1$, and the loop step $\varphi_\zeta$ with $\zeta$ of finite order $\Omega$, for which $\varphi_\zeta^{\Omega} = \mathrm{id}_A$. They use different weight gradings of $A$. The steps act on $A$, so they belong to the picture after transcription; the [clock](#def:categorical-time) of the category is the time operator $T$ and needs neither $A$ nor a grading.

When $\mathbf{C}$ is preadditive and $\otimes$ is additive in each variable, the **:defterm[categorical Reeb derivation]{#categorical-reeb-derivation}** of $\varphi_u$ is the difference
$$
\xi_u = \varphi_u - \mathrm{id}_A .
$$
It kills the unit, $\xi_u \circ \eta = 0$, annihilates the contact form, $\varTheta \circ \xi_u = 0$, and satisfies the **twisted Leibniz rule**
$$
\xi_u \circ \mu = \mu \circ (\xi_u \otimes \varphi_u) + \mu \circ (\mathrm{id}_A \otimes \xi_u),
$$
which is the shape of a $q$-difference operator. This is the same construction as the [time difference](#def:time-difference) $d_T = T_A - \mathrm{id}_A$, with the step $\varphi_u$ in place of the time operator. Its iterates are $\varphi_u^{k} = (\mathrm{id}_A + \xi_u)^{k} = \varphi_{u^k}$. When a period is needed, it is the order $\Omega$ of a finite-order unit $\zeta$.

The derivation is a difference, not a derivative: an untwisted Leibniz rule $\xi \circ \mu = \mu \circ (\xi \otimes \mathrm{id} + \mathrm{id} \otimes \xi)$ forces $\xi \circ \eta = 0$, so no positive iterate of such a $\xi$ returns the unit, and $\xi^{\Omega} = \mathrm{id}_A$ with $\Omega > 0$ holds only on the zero algebra. The statement needs no division in the ground ring.
