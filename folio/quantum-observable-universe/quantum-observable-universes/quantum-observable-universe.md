Let $(\mathbf{C}, A, \tau)$ be a model of a :refterm[quantum universe]{#quantum-universe} over a commutative counting ring $R$, with transcribed $R$-linear category $\mathcal{D}_R$ and transcribed aether $A_R = \tau_{\mathcal{D}}(A)$. It is a model of a **:defterm[quantum observable universe]{#quantum-observable-universe}** if the following axioms hold.

**The strand**

- $\mathbf{C}$ contains a :refterm[fundamental strand]{#fundamental-strand} $V_{\mathrm f}$ of degree two. Its image is written $V = \tau_{\mathcal{D}}(V_{\mathrm f})$.

So continuum **N0**, one volume **N2**, antisymmetry **W2** and chirality **W3** hold for $V_{\mathrm f}$. They are conditions on one strand, and the [definition of a fundamental strand](#def:fundamental-object) states them.

**The aether and its category**

- **N1** *(No hidden symmetry)* The reduced adjoint $\mathrm{Ad}(A_R) \hookrightarrow \ker \varepsilon_{A_R}$ is not zero and has no non-zero invariant state: $\mathrm{Ad}(A_R) \neq 0$ and $\mathrm{Hom}_{\mathcal{D}_R}(\varnothing_R, \mathrm{Ad}(A_R)) = 0$.
- **W0** *(Antiparticles)* Every object of $\mathcal{D}_R$ whose fibre is a finitely generated projective $R$-module has left and right duals. An antiparticle keeps the time of its particle: $T_{X^{\vee}} = (T_X)^{\vee}$ for every object $X$ of $\mathbf{C}$ with a dual $X^{\vee}$.
- **W1** *(Detectability)* The aether has an [invariant integral](#def:quantum-universe) $\int \colon A \to \varnothing$, and it detects every element: for $a \in A_R$, if $\int ab = 0$ for every $b$, then $a = 0$.

N0 to N2 are the vacuum axioms, named after Noether. W0 to W3 are the observability axioms, named after Wigner.

If $(\mathbf{C}, A, \tau)$ is a [model with a chosen frame](#def:quantum-universe-model) and the axioms hold, it is a model of a quantum observable universe *with a chosen frame*. None of N0 to W3 asks the frame to be universal, so whatever follows from them alone holds in this case too.

In W1 the integral of the unit, $\int 1$, need not be invertible. If it is, the integral can be normalised to $\int 1 = 1$, and it is then [unique](#prop:haar-integral-facts). The object $A$ with its integral is also called the *Hopf–Haar object* of the universe.
