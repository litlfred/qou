The three QOU hyperbolic volumes are $\mathbb{Q}$-linearly independent:

$$
  a_1 \,\mathrm{Vol}(4_1) + a_2 \,\mathrm{Vol}(5_2)
  + a_3 \,\mathrm{Vol}(\mathcal{B}_3) = 0,
  \quad a_i \in \mathbb{Q}
  \;\;\Longrightarrow\;\;
  a_1 = a_2 = a_3 = 0.
$$

This represents a special case of the Borel--Zagier conjecture. The Borel--Zagier conjecture asserts the $\mathbb{Q}$-linear independence of volumes of pairwise non-commensurable hyperbolic 3-manifolds.

#### Non-commensurability

Two manifolds are commensurable if they share a finite-sheeted cover. The three QOU complements occupy distinct commensurability classes:

- $S^3 \setminus 4_1$: The unique arithmetic hyperbolic knot complement. It is commensurable with $\mathrm{PSL}_2(\mathcal{O}_3)$.
- $S^3 \setminus 5_2$: A non-arithmetic complement with a cubic trace field. This field breaks commensurability with $4_1$.
- $S^3 \setminus \mathcal{B}_3$: An arithmetic link complement with invariant trace field $\mathbb{Q}(i)$. The three invariant trace fields $\mathbb{Q}(\sqrt{-3})$, the cubic field of $5_2$, and $\mathbb{Q}(i)$ are distinct, and the invariant trace field is a commensurability invariant, so the three complements are pairwise non-commensurable. The ratios $\mathrm{Vol}(\mathcal{B}_3)/\mathrm{Vol}(4_1) \approx 3.610$ and $\mathrm{Vol}(\mathcal{B}_3)/\mathrm{Vol}(5_2) \approx 2.592$ confirm the link volume is not a simple rational multiple of either knot volume.

#### $K$-theoretic formulation

The Borel regulator maps $K_3(\overline{\mathbb{Q}}) \to \mathbb{R}$. Volumes of hyperbolic 3-manifolds lie in its image. The conjecture equates to the statement that the Borel regulator acts injectively (modulo torsion) on the $K_3$-elements corresponding to these three complements.

Linear independence is strictly weaker than [algebraic independence](#conj:hyperbolic-volume-transcendence) but strictly stronger than [irrationality](#conj:single-volume-irrationality).

**Lean statement.** `QOU.Transcendental.Volumes.FigureEightBorromeanLinIndep` says that $2\,\mathrm{Cl}_2(\pi/3)$ and $8G$ (the series values of $\mathrm{Vol}(4_1)$ and $\mathrm{Vol}(\mathcal{B}_3)$, with $G$ Catalan's constant) are linearly independent over $\mathbb{Q}$. `QOUVolumesLinIndep` is the full statement: $2\,\mathrm{Cl}_2(\pi/3)$, $3D(z)$ (with $z$ the root of $z^3 - z^2 + 1$ in the upper half plane, so $3D(z) = \mathrm{Vol}(5_2)$) and $8G$ are linearly independent over $\mathbb{Q}$. `QOUVolumesLinIndep.twoVolumes` proves that it implies the two-volume statement. The general claim that pairwise non-commensurable manifolds have $\mathbb{Q}$-independent volumes is not a standard conjecture in that form; the claim here is a specific open transcendence statement, at least as hard as the irrationality of $G$.
