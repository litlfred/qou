The brane-tower model writes the **transient component** of the :refterm[Hecke mass element]{#hecke-mass-element} as a sum $\Phi_{\mathrm{mass}}^{\mathrm{trans}}(\beta) = \sum_{i=1}^{N} \Phi_q(z_i)$ over the $N$ generators of a braid, where $z_i$ are the traced-volume magnitudes and $\Phi_q(z) = \prod_{k \ge 1}(1 - q^{-k}z)^{-1}$ is the [quantum dilogarithm product](#meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation). The sum is finite, so its convergence in $N$ is not a question. This block shows that the [$z$-Habiro ring](#def:z-habiro-ring) does not contain an element that could replace $\Phi_q(z)$.

*Let $R$ be a non-trivial commutative ring, $q \in R$ a unit, $P_n(z) = \prod_{k=1}^n (1 - q^{-k}z)$, and $\widehat{R[z]}_z = \varprojlim_n R[z]/(P_n)$.*

1. *For every $k \ge 1$ the substitution $z = q^k$ is a ring homomorphism $\widehat{R[z]}_z \to R$.*
2. *It sends $1 - q^{-k}z$ to $0$. So no factor $1 - q^{-k}z$, $k \ge 1$, is a unit of $\widehat{R[z]}_z$.*
3. *For $n \ge 1$ there are no elements $E$, $F$ of $\widehat{R[z]}_z$ with $E \cdot P_n(z) \cdot F = 1$.*

**The quantum dilogarithm.** By (1), $E \cdot P_n(z)$ has the value $0$ at $z = q^n$ for every element $E$ of the ring, whatever its coefficients. For a number $q$ with $|q| > 1$ the function $\Phi_q(z)\,P_n(z) = \prod_{k > n}(1 - q^{-k}z)^{-1}$ has the value $\prod_{j \ge 1}(1 - q^{-j})^{-1} \ne 0$ there. So no element of the $z$-Habiro ring has the values of $\Phi_q$.

*Proof.* $P_k$ vanishes at $z = q^k$, so the substitution factors through $R[z]/(P_k)$, which is a quotient of the completion. A ring homomorphism to a non-trivial ring sends no unit to $0$, and the image of $E\,P_n\,F$ at $z = q^n$ is $0$. $\square$

**What the ring does contain.** Every sum $\sum_m c_m P_m(z)$ with $c_m \in R$ converges in $\widehat{R[z]}_z$. At $z = q^k$ only the terms with $m < k$ remain, so the value there is finite, while $\Phi_q$ has a pole at each $z = q^k$. An expansion of this form that agrees with the Taylor coefficients of $\Phi_q$ at $z = 0$ is a different object.

A level-selection rule $n_\star$ for the truncation depth is [a reading](#rem:brane-tower-level-selection-reading), with the six probed families and the light-isotope comparison.
