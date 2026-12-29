Let $(\mathbf{C}, A, \tau)$ be a model of a :refterm[quantum universe]{#quantum-universe} over a commutative counting ring $R$, with transcribed $R$-linear category $\mathcal{D}_R$ and transcribed aether $A_R = \tau_{\mathcal{D}}(A)$. Let $V = \tau_{\mathcal{D}}(V_{\mathrm f})$ be the image of a distinguished :refterm[fundamental object]{#fundamental-object} $V_{\mathrm f}$. It is a model of a **:defterm[quantum observable universe]{#quantum-observable-universe}** if the following axioms hold.

**Vacuum axioms (Noether)**

- **N0** *(Noether's vacuum axiom)* The transcribed :refterm[vacuum algebra]{#vacuum-algebra} of $V$ is Noetherian.
- **N1** *(No hidden symmetry)* The reduced adjoint $\mathrm{Ad}(A_R) \hookrightarrow \ker \varepsilon_{A_R}$ has no non-zero invariant state: $\mathrm{Hom}_{\mathcal{D}_R}(\varnothing_R, \mathrm{Ad}(A_R)) = 0$.

**Observability axioms (Wigner)**

- **W0** *(Antiparticles)* Every object of $\mathcal{D}_R$ whose fibre is a finitely generated projective $R$-module has left and right duals. An antiparticle keeps the time of its particle: $T_{X^{\vee}} = (T_X)^{\vee}$ for every object $X$ of $\mathbf{C}$ with a dual $X^{\vee}$.
- **W1** *(Detectability)* The aether has an [invariant integral](#def:quantum-universe) $\int \colon A \to \varnothing$, and it detects every element: for $a \in A_R$, if $\int ab = 0$ for every $b$, then $a = 0$.
- **W2** *(Antisymmetry)* A crossing acts on the volume form $\pi \colon V \otimes V \twoheadrightarrow \Lambda^2 V \cong \varnothing_R$ by $\pi \circ \beta_{V,V} = -s^{-1}\, \pi$, where the unit $s \in R$ is one turn of $V$ in time, $T_V = s \cdot \mathrm{id}_V$.
- **W3** *(Chirality)* One strand carried once around another is not the identity: $\tau(\beta_{V_{\mathrm f},V_{\mathrm f}})^2 \neq \mathrm{id}$.

If $(\mathbf{C}, A, \tau)$ is a [model with a chosen frame](#def:quantum-universe-model) and the axioms hold, it is a model of a quantum observable universe *with a chosen frame*. None of N0 to W3 mentions the frame, so whatever follows from them alone holds in this case too.

In W1 the integral of the unit, $\int 1$, need not be invertible. If it is, the integral can be normalised to $\int 1 = 1$, and it is then [unique](#prop:haar-integral-facts). The object $A$ with its integral is also called the *Hopf–Haar object* of the universe.
