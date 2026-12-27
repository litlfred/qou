This example verifies the [Quantum lifting condition](#def:yekutieli-lifting-condition) for line bundles on $\mathbb{CP}^1 \cong \mathrm{SU}(2)/\mathrm{U}(1)$, the base of the Hopf fibration of [SU(2) as a QOU](#ex:qou-su2).

**The site.** Let $\mathcal{S} = \mathbb{CP}^1$ with the analytic topology.

**The extension.** The exponential sequence
$$
  0 \longrightarrow \underline{\mathbb{Z}} \longrightarrow \mathcal{O} \xrightarrow{\; f \mapsto e^{2\pi i f} \;} \mathcal{O}^{\times} \longrightarrow 1
$$
is a central extension of sheaves of groups, since all three are abelian. Let $\mathfrak{G}$ be the gerbe of $\mathcal{O}^{\times}$-torsors on $\mathcal{S}$, that is, of holomorphic line bundles, and let $\mathfrak{G}'$ be the gerbe of $\mathcal{O}$-torsors. The map $\mathfrak{G}' \to \mathfrak{G}$ induced by the exponential is a central extension of gerbes banded by $\mathcal{B} = \underline{\mathbb{Z}}$.

**The obstruction class.** The long exact sequence contains
$$
  H^1(\mathbb{CP}^1, \mathcal{O})
  \longrightarrow
  H^1(\mathbb{CP}^1, \mathcal{O}^{\times})
  \xrightarrow{\; c_1 \;}
  H^2(\mathbb{CP}^1, \mathbb{Z})  \cong  \mathbb{Z}.
$$
A line bundle $L$ lifts to an $\mathcal{O}$-torsor exactly when its class comes from $H^1(\mathbb{CP}^1, \mathcal{O})$, and by exactness that happens exactly when $\kappa(L) = c_1(L) \in H^2(\mathbb{CP}^1, \mathcal{B})$ vanishes. This is the condition.

**The lifts.** Since $H^1(\mathbb{CP}^1, \mathcal{O}) = 0$, the only line bundle that lifts is the trivial one:

- The tautological line bundle $\mathcal{O}(-1)$, the line bundle associated with the Hopf fibration, has $c_1 = -1 \neq 0$. It does not lift.
- The trivial bundle has $c_1 = 0$. It lifts to the trivial $\mathcal{O}$-torsor.

The band matters. For an extension banded by $\mathcal{O}^{\times}$ the obstruction group is $H^2(\mathbb{CP}^1, \mathcal{O}^{\times}) = 0$, and every object lifts ([lifting for SU(2)](#ex:yekutieli-lifting-su2)).
