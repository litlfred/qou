# Brunnian Property of Borromean Link Probe

## Consequences of discharging it

A proof of `borromean_brunnian` upgrades the [topological mechanism of color confinement](#rem:borromean-topological-confinement) from an interpretive remark to a formal theorem. This strengthens several downstream results:

- [Borromean baryon mass formula](#ident:borromean-baryon-mass-formula): We invoke the formal property to justify why the volume contribution equals the full bare topological mass (with no residual sub-link binding to subtract).
- [Borromean Bloch-group element](#conj:borromean-bloch-group-element): We pin the dilog identities to formal sub-link triviality.
- Conditional-class hypotheses on downstream results citing this conjecture discharge automatically.

## Path to formalisation

The Mathlib implementation requires three components:

1. **Reidemeister moves on braid words.** Define R1, R2, and R3 as rewriting rules on `BraidWord.letters`. Prove they preserve link topology.
2. **Markov closure equivalence.** Two braid words represent the same link if and only if they are related by R-moves and stabilisation (conjugation and addition of $\sigma_{n}$ or $\sigma_{n}^{-1}$).
3. **`isUnlink` via Markov normal form.** Show that the empty braid in $B_n$ closes to $U_n$. Prove this property is preserved under the equivalence relation.

With these components, the proof of `borromean_brunnian` reduces to finite computation. Tracking the moving column of any single closed strand $c \in \{0, 1, 2\}$ through $(\sigma_0\sigma_1^{-1})^3 \in B_3$ leaves an opposite-sign pair ($\sigma_0\sigma_0^{-1}$ for $c = 0, 2$ and $\sigma_0^{-1}\sigma_0$ for $c = 1$) in $B_2$, which cancels to the empty braid in a single R2 move.

## Location of the computation

The energetic cost of the unlinking move defines the bare topological mass. This distinguishes a confined Borromean baryon from three free unknots. We compute this hyperbolic-volume contribution in the [Borromean baryon mass formula](#ident:borromean-baryon-mass-formula). The corresponding Bloch-group element appears in [Borromean Bloch-group element](#conj:borromean-bloch-group-element). 

The formal statement is [Brunnian property of $\mathcal{B}_3$](#meqou-geometry-and-mass:prop:borromean-brunnian-unlinking), proving that every two-component sub-link of the Borromean rings is Reidemeister–Markov equivalent to the two-component unlink $U_2$ while $\mathcal{B}_3$ itself is nontrivial.
