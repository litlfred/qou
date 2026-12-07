**Proof.** The Hodge star is obtained by turning a pairing of $k$-forms with $k$-forms into a map from $k$-forms to $(n-k)$-forms. That conversion is possible exactly when $(n-k)$-forms are dual to $k$-forms through the wedge product, which is hypothesis 2, with top forms identified with the unit through $\mathrm{vol}$ by hypothesis 1. Neither hypothesis follows from the axioms of a [quantum universe](#def:quantum-universe) or from the non-degeneracy of the [Frobenius pairing](#def:frobenius-pairing), which concerns $A$ rather than $\Omega^\bullet(A)$; this is why the statement assumes them.

*The pairing to be represented.* The right-hand side of the [defining identity](#def:categorical-hodge-star) is the morphism $g \colon \Omega^k(A) \otimes \Omega^k(A) \to \mathbf{1}$, $\alpha \otimes \beta \mapsto \int_A(\alpha^* \cdot \beta)$, built from the antipode, the product and the Frobenius form, all of which are morphisms of $\mathbf{C}$; the identity asks for $\star$ with $\varepsilon \circ (\mathrm{id} \otimes \star) = g$.

*Existence and uniqueness by the snake identities.* Write $X = \Omega^k(A)$ and $Y = \Omega^{n-k}(A)$, and define $\star$ as the mate of $g$:
$$
  \star \;=\; (\mathrm{id}_Y \otimes g) \circ (\eta \otimes \mathrm{id}_X) \colon X \longrightarrow Y \otimes X \otimes X \longrightarrow Y ,
$$
so that $g$ pairs the $X$-factor produced by $\eta$ with the argument. In $\varepsilon \circ (\mathrm{id}_X \otimes \star)$ the maps $\varepsilon$ and $g$ act on disjoint factors, so by the interchange law it equals $g \circ \bigl(((\varepsilon \otimes \mathrm{id}_X) \circ (\mathrm{id}_X \otimes \eta)) \otimes \mathrm{id}_X\bigr)$, and the snake identity $(\varepsilon \otimes \mathrm{id}_X) \circ (\mathrm{id}_X \otimes \eta) = \mathrm{id}_X$ reduces it to $g$. This is the defining identity. If $\star'$ also satisfies it, the other snake identity $(\mathrm{id}_Y \otimes \varepsilon) \circ (\eta \otimes \mathrm{id}_Y) = \mathrm{id}_Y$ gives
$$
  \star' = (\mathrm{id}_Y \otimes \varepsilon) \circ (\eta \otimes \mathrm{id}_Y) \circ \star' = \bigl(\mathrm{id}_Y \otimes \varepsilon \circ (\mathrm{id}_X \otimes \star')\bigr) \circ (\eta \otimes \mathrm{id}_X) = (\mathrm{id}_Y \otimes g) \circ (\eta \otimes \mathrm{id}_X) = \star ,
$$
so the defining identity determines $\star$. Being a composite of morphisms of $\mathbf{C}$, $\star$ is a morphism of $\mathbf{C}$, and in particular $R$-linear.

The involutivity drawn in the definition is not part of this statement and is not used. The Lean declaration `QOU.CategoricalHodgeStar.exists` proves only that every object carries an involution, witnessed by the identity; it does not involve forms, the volume form or the defining identity. $\square$
