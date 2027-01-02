Let $G$ be the classical group of $G_q$. As $q \to 1$ in the $\mathbb{G}_m$-family, the [$q$-Geometric Langlands correspondence](#conj:q-geometric-langlands) specialises to the classical one.

1. **Torus.** If $G$ is a torus, the family $\mathbb{L}_q$ extends to $q = 1$, and its value there is the Fourier transform
   $$
     \mathbb{L}_1 \colon \mathcal{D}\text{-}\mathrm{mod}(\mathrm{Bun}_G(X))
     \xrightarrow{ \sim }
     \mathrm{QCoh}(\mathrm{LocSys}_{\check{G}}(X)).
   $$
   In two settings this is proved: on $\mathbb{P}^1$ [with conditions at $0$ and $\infty$](#prop:q-gl-torus-line), where the value at $q = 1$ is the Mellin transform, and on a curve of any genus [for local systems instead of $\mathcal{D}$-modules](#thm:q-gl-betti-torus). In both the family is defined at every unit $q$.
2. **General $G$.** If $G$ is not a torus, $\mathbb{L}_q$ cannot specialise to an equivalence with $\mathrm{QCoh}(\mathrm{LocSys}_{\check{G}}(X))$ in general, because there is none: it already fails for $\mathrm{SL}_2$ on $\mathbb{P}^1$ \cite{arinkin-gaitsgory2015}. The spectral side of $\mathbb{L}_q$ must first be enlarged to a $q$-version of ind-coherent sheaves with nilpotent singular support. The family then specialises to
   $$
     \mathbb{L}_1 \colon \mathcal{D}\text{-}\mathrm{mod}_{1/2}(\mathrm{Bun}_G(X))
     \xrightarrow{ \sim }
     \mathrm{IndCoh}_{\mathrm{Nilp}}(\mathrm{LocSys}_{\check{G}}(X)),
   $$
   the equivalence of the geometric Langlands theorem (proved in the series beginning with \cite{gaitsgory-raskin2024-glc1}). For local systems instead of $\mathcal{D}$-modules, a $q$-version of the spectral side is known: it is glued from the representations of the quantum group of $\check{G}$ along $X$ \cite{benzvi-nadler2016-betti}. A functor to it has been constructed \cite{bogdanova2026-quantum-betti}, and it is expected to be an equivalence.

The degeneration has three parts:

1. **Differential limit**: $d_q \to d$ and $d_q^2 \to 0$ ([non-vanishing of $d_q^2$](#meqou-foundations:prop:categorical-dq-squared)), so [quantum flat](#meqou-foundations:def:quantum-flatness) connections become flat connections.
2. **Hecke limit**: the relation $(T-q)(T+q^{-1}) = 0$ becomes $(T-1)(T+1) = 0$, the relation of the symmetric group.
3. **Dual group limit**: $\check{G}_q \to \check{G}$ as the deformation vanishes.

These limits concern the ingredients one at a time. They do not show that the family $\mathbb{L}_q$ has a limit. The point $q = 1$ is torsion, so it lies outside the locus on which the [conjecture](#conj:q-geometric-langlands) defines $\mathbb{L}_q$, and the limit is a separate statement. If a limit exists, is linear for the Hecke action and sends the vacuum Poincaré sheaf to $\mathcal{O}$, then for a torus it is the classical equivalence, by the [uniqueness of a normalised linear equivalence](#prop:normalised-linear-equivalence). In the other direction, a formal family of functors around $q = 1$ is [an equivalence as soon as its value at $q = 1$ is one](#prop:linear-deformation-equivalence), under conditions on its morphisms.

**With the twist definition of $\mathcal{D}_q$-modules.** Under the [definition](#def:dq-module-bun-g) the value $q = 1$ lies in the family of categories, and there it gives the sheaves on $\mathrm{Bun}_G(X)$ with nilpotent singular support ([support](#prop:dq-module-support), item 3). Its derived category is the automorphic side of the Betti form of the classical correspondence \cite{benzvi-nadler2016-betti}, not the category of $\mathcal{D}$-modules in item 2. The abelian categories do not vary continuously at $q = 1$. On $\mathbb{P}^1$ with a non-degenerate level and generic $q$ the category is that of $R$-modules, while at $q = 1$ every bundle contributes. In a formal family $q = 1 + \hbar$ over a ring containing $\mathbb{Q}$, each $q^n - 1$ with $n \neq 0$ is a nonzero polynomial in $\hbar$ that vanishes at $\hbar = 0$: it is a unit once $\hbar$ is inverted, and not at $\hbar = 0$. So the vanishing of stalks holds on the generic fibre and not at $q = 1$, and the limit cannot be read as a limit of the categories for generic $q$. A formal version does not follow directly from the [deformation criterion](#prop:linear-deformation-equivalence) either: over $R[[\hbar]]$ the stalks away from the open points are killed by $q^n - 1 \in \hbar R[[\hbar]]$, so they are $\hbar$-torsion, and that criterion assumes there is no such torsion.

