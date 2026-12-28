Let $G$ be the classical group of $G_q$. As $q \to 1$ in the $\mathbb{G}_m$-family, the [$q$-Geometric Langlands correspondence](#conj:q-geometric-langlands) specialises to the classical one.

1. **Torus.** If $G$ is a torus, the family $\mathbb{L}_q$ extends to $q = 1$, and its value there is the Fourier transform
   $$
     \mathbb{L}_1 \colon \mathcal{D}\text{-}\mathrm{mod}(\mathrm{Bun}_G(X))
     \xrightarrow{ \sim }
     \mathrm{QCoh}(\mathrm{LocSys}_{\check{G}}(X)).
   $$
   In [rank one on $\mathbb{P}^1$](#prop:q-gl-rank-one), with conditions at $0$ and $\infty$, this is proved: the family is defined at every unit $q$, and its value at $q = 1$ is the Mellin transform.
2. **General $G$.** If $G$ is not a torus, $\mathbb{L}_q$ cannot specialise to an equivalence with $\mathrm{QCoh}(\mathrm{LocSys}_{\check{G}}(X))$ in general, because there is none: it already fails for $\mathrm{SL}_2$ on $\mathbb{P}^1$ \cite{arinkin-gaitsgory2015}. The spectral side of $\mathbb{L}_q$ must first be enlarged to a $q$-version of ind-coherent sheaves with nilpotent singular support. The family then specialises to
   $$
     \mathbb{L}_1 \colon \mathcal{D}\text{-}\mathrm{mod}_{1/2}(\mathrm{Bun}_G(X))
     \xrightarrow{ \sim }
     \mathrm{IndCoh}_{\mathrm{Nilp}}(\mathrm{LocSys}_{\check{G}}(X)),
   $$
   the equivalence of the geometric Langlands theorem \cite{gaitsgory-raskin2024-glc1}.

The degeneration has three parts:

1. **Differential limit**: $d_q \to d$ and $d_q^2 \to 0$ ([non-vanishing of $d_q^2$](#quantum-observable-universe:prop:categorical-dq-squared)), so [quantum flat](#quantum-observable-universe:def:quantum-flatness) connections become flat connections.
2. **Hecke limit**: the relation $(T-q)(T+q^{-1}) = 0$ becomes $(T-1)(T+1) = 0$, the relation of the symmetric group.
3. **Dual group limit**: $\check{G}_q \to \check{G}$ as the deformation vanishes.

These limits concern the ingredients one at a time. They do not show that the family $\mathbb{L}_q$ has a limit. The point $q = 1$ is torsion, so it lies outside the locus on which the [conjecture](#conj:q-geometric-langlands) defines $\mathbb{L}_q$, and the limit is a separate statement. If a limit exists, is linear for the Hecke action and sends the vacuum Poincaré sheaf to $\mathcal{O}$, then for a torus it is the classical equivalence, by the [uniqueness of a normalised linear equivalence](#prop:normalised-linear-equivalence).
