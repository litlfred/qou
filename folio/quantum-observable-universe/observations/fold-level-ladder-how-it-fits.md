The pieces of the symmetry term fit together as one picture, with a clear line between what is proved, what is a reading, and what is open.

**The picture.** Fold the nucleons in layers. A full layer is a closed shell of the tetrahedral fold (4, 16, 40, 80, 140 sites). Protons and neutrons fill their own ladders. Making the nucleus lopsided by $T$ moves $T$ nucleons up the ladder of one species and $T$ down the other, and the energy cost is the second difference of the ladder energy. The [Pauli-ladder conjecture](#conj:pauli-ladder-fermi-spacing) is this picture with the Fermi-gas spacing.

**What is proved** (all in the Lean file `FoldLevelLadder.lean`, over a generic ring or field, no measured value):

- The layer counts and the closed form $3\operatorname{cl}(n) = 2n(n+1)(n+2)$.
- Inside one layer the ladder is flat, so the second difference is zero. A smooth symmetry term needs the levels to split, so a closed shell alone gives nothing between closures.
- The flavour weight is log-linear: the exact second difference of $\ln K$ along an isobar is zero. Flavour gives the beta step, never a parabola.
- The classical Casimir $T(T+1)$ has a constant second difference, $2$. The $q$-Casimir has a second difference that grows by the factor $q^2$ at each step of $T$, so it does not stay parabolic. At a root of unity the values at $m$ and $2l - m$ coincide, which is the collapse of representations at special $q$.
- The same ladder describes both the saturating Fermi gas and the fold ladder. Level spacing times the number of sites is $\tfrac{2}{3}(n+2)\,\omega$. If the layer spacing $\omega$ falls like $1/(n+2)$ (the radius law), this is constant: the Fermi gas, with a coefficient independent of $A$. If $\omega$ is fixed, it grows like $A^{1/3}$.

**Classical recoveries.** Part 3 recovers the classical $T(T+1)$ of Wigner's supermultiplet theory. The constant spacing times level count of the saturating gas is the classical Fermi-gas statement that the symmetry coefficient is independent of $A$ at fixed density.

**What is a reading, not derived.** That the spacing per layer is a fixed $\omega$, or that it follows the radius law, are two named conditional classes with no instance. A numerical comparison with measured binding shows that the growth of the missing curvature with $A$ looks like the fixed-$\omega$ case, but a fixed $\omega$ means a density that keeps rising with $A$, which the saturating gas and the radius law exclude. This comparison is not part of any proof and is not significant against a null of random spacings.

**What is open.** The scale of the spacing, a block-by-block evaluation of the convention-D trace that would give the Casimir weight $T(T+1)$ from the braid algebra, and the light-nucleus steepness. The level of the fold is not yet tracked in the production folding code; the closures above are those of the layered fold kept for comparison, not of the production radial ordering.
