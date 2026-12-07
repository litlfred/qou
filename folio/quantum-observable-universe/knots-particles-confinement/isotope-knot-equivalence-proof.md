The idea is that the isotope relation is defined as equality of one piece of data, the proton-quark block $w_{q^Z}$, at fixed $Z$. Any relation of the form "these two objects have the same value of $f$" is an equivalence relation, because equality of values is one. So the three properties are inherited from equality.

Write $K_1 \sim K_2$ when $Z(K_1) = Z(K_2)$ and $w_{q^Z}^{(1)} = w_{q^Z}^{(2)}$.

- **Reflexivity.** Every atom-knot $K$ has the same $Z$ and the same proton-quark block as itself, so $K \sim K$.
- **Symmetry.** If $Z(K_1) = Z(K_2)$ and $w_{q^Z}^{(1)} = w_{q^Z}^{(2)}$, the same two equalities read backwards give $K_2 \sim K_1$.
- **Transitivity.** If $K_1 \sim K_2$ and $K_2 \sim K_3$, chaining the equalities of $Z$ and of the proton-quark blocks through $K_2$ gives $K_1 \sim K_3$. $\square$

An equivalence class is therefore labelled by its common $Z$ and proton-quark block, and its members differ only in the neutron-quark block $w_{\bar q^N}$ and the inter-nucleon connector $w_{\mathrm{inter}}$. The quotient of atom-knots at fixed $Z$ by $\sim$ is the element class for $Z$: for $Z = 6$ it collects ${}^{12}\mathrm{C}$, ${}^{13}\mathrm{C}$, ${}^{14}\mathrm{C}$, and so on.

In Lean, `isIsotope_refl`, `isIsotope_symm` and `isIsotope_trans` are the three bullets, and `isIsotope_equivalence` packages them as an `Equivalence` on `AtomKnot`.
