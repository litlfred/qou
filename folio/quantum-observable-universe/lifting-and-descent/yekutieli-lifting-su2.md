Two different questions arise for $G = \mathrm{SU}(2)$, and both have the answer that objects lift. This example extends [quantum characteristic classes for SU(2)](#ex:quantum-characteristic-classes-su2).

**The brane tower.** At level $0$ the extension is $1 \to \mathfrak{su}(2) \to T\,\mathrm{SU}(2) \to \mathrm{SU}(2) \to 1$. It splits by the zero section, and $\mathrm{SU}(2)$ acts on $\mathfrak{su}(2)$ by the adjoint representation, which is not trivial. So the extension is not central, and the [lifting criterion](#prop:yekutieli-lifting) does not apply to it. By [tangent torsor lifting](#prop:tangent-torsor-lifting) every smooth $\mathrm{SU}(2)$-bundle on $S^2$ lifts to a $T\,\mathrm{SU}(2)$-bundle, uniquely up to isomorphism, and the same holds at every level.

**Extensions banded by $\mathcal{O}^{\times}$.** Now let
$$
  1  \longrightarrow  \mathcal{O}^{\times}_{\mathbb{CP}^1}
   \longrightarrow  \mathfrak{G}'
   \longrightarrow  \mathfrak{G}
   \longrightarrow  1
$$
be a central extension of gerbes on $\mathcal{S} = \mathbb{CP}^1$. An object $x$ of $\mathfrak{G}$ lifts if and only if its class $\kappa(x) \in H^2(\mathbb{CP}^1, \mathcal{O}^{\times})$ vanishes.

The exponential sequence $0 \to \mathbb{Z} \to \mathcal{O} \to \mathcal{O}^{\times} \to 0$ gives an exact segment
$$
  H^2(\mathbb{CP}^1, \mathcal{O})
   \longrightarrow 
  H^2(\mathbb{CP}^1, \mathcal{O}^{\times})
   \longrightarrow 
  H^3(\mathbb{CP}^1, \mathbb{Z}).
$$
Both outer groups vanish: $H^2(\mathbb{CP}^1, \mathcal{O}) = 0$ because $\mathbb{CP}^1$ has complex dimension 1, and $H^3(\mathbb{CP}^1, \mathbb{Z}) = 0$ because $\mathbb{CP}^1$ has real dimension 2. Hence
$$
  H^2(\mathbb{CP}^1, \mathcal{O}^{\times}) = 0.
$$

So $\kappa(x) = 0$, and every object lifts.

**Where the non-triviality lives.** The Hopf fibration $\mathrm{SU}(2) \to \mathbb{CP}^1$ is a non-trivial principal $\mathrm{U}(1)$-bundle with $c_1 = 1$. That integer is a class in $H^1(\mathbb{CP}^1, \mathcal{O}^{\times}) \cong \mathbb{Z}$ (the Picard group), mapped to $H^2(\mathbb{CP}^1, \mathbb{Z})$ by $c_1$. It is one cohomological degree below the obstruction group of a gerbe banded by $\mathcal{O}^{\times}$, so it does not obstruct the lift. A perpetual obstruction for $\mathrm{SU}(2)$ would need a different band, for instance $\mathbb{Z}$ or the centre $\mathbb{Z}/2$ of $\mathrm{SU}(2)$. This example does not establish one.
