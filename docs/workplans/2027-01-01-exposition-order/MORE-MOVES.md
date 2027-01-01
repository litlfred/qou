# The last forward references

After the moves of plan A, and after the citations that could honestly be dropped, 28 forward references between chapters remain. Two go with the lemmas and one waits (see the end). The other 25 are real: the text needs them. So the blocks must move.

This list solves them. **25 blocks move, 5 of them to another volume** (bold numbers). Each keeps its label, statement, proof and numbers, and its proof goes with it. These moves come on top of the 66 of plan A, so they need the owner's word.

I recounted on the order of chapters that plan A gives, with #21687 merged. With this list, the [two lemmas](LEMMAS.md) and one citation that waits for #22604, **no forward reference between chapters is left**. Glossary terms are not counted.

| | Block | From volume, chapter | To volume, chapter | Why |
|---|---|---|---|---|
| 1 | The $q$-Casimir element of $\mathcal{U}_q(\mathfrak{su}(2))$ (`def:q-casimir`) | 0, Braids and Knots | 0, Dynamics of the Vacuum | the Laplacian there uses it |
| 2 | The coproducts of $\mathcal{O}_q(SU(2))$, the Sweedler algebra and $R[X]$ are matrix-coefficient coproducts (`prop:matrix-coefficient-coproducts`) | 0, Braids and Knots | 0, Lifting and Descent | the formal group law uses it |
| 3 | The bialgebra $\mathcal{U}_q(\mathfrak{su}(2))$ and the uniqueness of its coproduct (`prop:uq-sl2-bialgebra`) | 0, Braids and Knots | 0, Lifting and Descent | goes with it |
| 4 | Existence of the $q$-Casimir element (`prop:q-casimir-exists`) | 0, Braids and Knots | 0, Lifting and Descent | goes with it |
| 5 | The colour ladder is a massive one-dimensional Kenyon chain (`prop:colour-ladder-massive-kenyon-chain`) | 0, Braids and Knots | 0, Quantum Networks and Entanglement | uses electrical networks |
| 6 | The decaying Green function of the massive chain on Z is unique (`prop:colour-ladder-green-function-unique`) | 0, Braids and Knots | 0, Quantum Networks and Entanglement | uses number 5 |
| 7 | The colour-ladder number c_k is the cosine of a hyperbolic right-triangle angle (`prop:colour-ladder-hyperbolic-right-triangle`) | 0, Braids and Knots | 0, Quantum Networks and Entanglement | uses number 5 |
| 8 | Stiffness, damping and dissipation in the braid operations (`prop:braid-stiffness-damping`) | 0, Braids and Knots | 0, Quantum Networks and Entanglement | uses number 5 |
| 9 | The Reeb derivation at an infinitesimal step (`prop:reeb-derivation-weights`) | 0, Quantum Observable Universes | 0, Valuations, Surreal Gradings, Periods | uses the standard part |
| 10 | Canonical Rosso--Jones bilinear form on $R(H_r(q))$ and two-row non-degeneracy (`prop:rosso-jones-hecke-canonical-bilinear-form`) | 1, Bring's Surface | 1, The Mass Endomorphism | its proof uses the Markov trace |
| 11 | Exact writhe-difference ratio law for braid values and positive-rescaling invariance of Gram linear programmes (`prop:braid-jones-ratio-writhe-and-gram-invariance`) | 1, Bring's Surface | 1, The Mass Endomorphism | uses the Markov trace |
| 12 | W boson (`def:w-boson`) | 2, Particles | 2, Knots, Particles, and Confinement | its words need the torus links; the Higgs already moves there |
| 13 | Z boson (`def:z-boson`) | 2, Particles | 2, Knots, Particles, and Confinement | the same |
| 14 | The muon-ratio aether proxy as a mass-mechanism volume coupling (`rem:cal2-higgs-knot-coupling`) | **Annexes**, Standard Model Interface (Annex) | **2**, Knots, Particles, and Confinement | the calibration rule there uses it |
| 15 | Pachner $2$–$3$ invariance of a $\Phi_q$ state sum is the pentagon identity (`prop:pachner-pentagon-borromean`) | 2, Habiro Completion and Crystal Tower | 2, Archimedean Period | uses the Borromean complement |
| 16 | Unique nuclear normal form via Gröbner reduction in $H_n(q)$ (`prop:nuclear-groebner-reduction`) | 2, Nuclear Interactions and Binding | 2, Habiro Completion and Crystal Tower | the shell normal form uses it |
| 17 | Energy as a Gröbner--Shirshov invariant of the nuclear braid (`thm:groebner-shirshov-energy`) | 2, Nuclear Interactions and Binding | 2, Habiro Completion and Crystal Tower | the same |
| 18 | Branch-mean volume linearity of nucleon braids (`prop:branch-mean-volume-linearity`) | 2, Knots, Particles, and Confinement | 2, Habiro Completion and Crystal Tower | uses the shift per nucleon |
| 19 | The proton identity before the archimedean step (`prop:proton-borromean-assembly-pre-archimedean`) | 2, Knots, Particles, and Confinement | 2, Mass Analysis | uses the calibration inputs |
| 20 | The electron–muon connector is a figure-eight monodromy (`rem:vol41-from-connector`) | 2, Mass Analysis | 2, Particles | three results there use it |
| 21 | The meson octet via $\mathbf{3} \otimes \bar{\mathbf{3}}$ (`prop:meson-octet-decomposition`) | 2, The Eightfold Way and Flavor Structure | 2, Particles | the definition of a meson uses it |
| 22 | Gauge content of a charged-lepton word (`rem:lepton-word-gauge-ledger`) | **Annexes**, Standard Model Interface (Annex) | **2**, Particles | the lepton words use it |
| 23 | One neutral lepton fixes every first-generation charge (`prop:neutral-lepton-fixes-charges`) | **Annexes**, Standard Model Interface (Annex) | **2**, Particles | the neutrino uses it |
| 24 | The shape factor of concentric charged shells does not change under dilations (`prop:charged-shells-shape-factor`) | **2**, Nuclear Interactions and Binding | **3**, Physical Observations | uses the error cancellation there |
| 25 | The cut at dimension four from the error order of the lattice action (`thm:lattice-weight-cut`) | **1**, Bring's Surface | **Annexes**, Standard Model Interface (Annex) | uses the operator count of the Annex |

## Two places where the new home is a compromise

- **The meson octet** would suit the chapter on the eightfold way. But seven blocks in earlier chapters use the definition of a meson, and that definition uses the octet.
- **The connector remark** still points ahead to the calibration inputs in *Mass Analysis*. It is a remark, so the count leaves it out. The alternative, moving the three results to *Mass Analysis*, would create four new forward references.

## The one citation that waits

`thm:ew-triplet-charge-spin-from-involution` cites `prop:vdw-pskew-isolation`. Its text, proof and Lean do not use it. Request #22604 is changing the same file, so the correction comes after it.
