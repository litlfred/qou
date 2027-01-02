The $R$-matrix braiding ([R-matrix](#meqou-foundations:rem:r-matrix-braiding)) gives an asymmetry between positive and negative crossings. In the Skein relation

$$
  L_+ - L_-
  =  (q - q^{-1}) L_0
$$

the positive crossing is $L_+ = \sigma_i$ and the negative crossing is $L_- = \sigma_i^{-1}$. The relation gives the two crossings the coefficients $1$ and $-1$; the asymmetry comes from the braiding. On the symmetric channel $\sigma_i$ acts by its eigenvalue $q$ and $\sigma_i^{-1}$ by $q^{-1}$, so a positive crossing carries the weight $q$ and a negative crossing the weight $q^{-1}$, and the relation, read on that channel, says that the two weights differ by the bridge $q - q^{-1}$. Because $q > 1$, a positive crossing carries the larger weight. This asymmetry is the topological origin of electromagnetic repulsion.

**Emergent Coulomb repulsion.**
For a :refterm[hadron]{#hadron} $\mathfrak{H}$ with Coulomb charge $Q(\mathfrak{H})$ ([Coulomb charge](#meqou-foundations:def:writhe-character)), the crossing energy ([crossing energy](#def:crossing-energy)) decomposes into a symmetric (strong) baseline and an antisymmetric (Coulomb) correction. The per-crossing repulsive correction between composites of the same charge relative to a mixed-charge baseline is

$$
  \delta_{\mathrm{Coulomb}}
  =  q -  \tfrac{1}{2}(q + q^{-1})
  =  \tfrac{1}{2}(q - q^{-1})
  > 0.
$$

**Unification of strong and electromagnetic interactions.**
Electromagnetic repulsion does *not* operate as a separate force in the QOU framework. It is a **phase asymmetry** in the same Skein polynomial that dictates the strong binding. Both interactions stem from the $R$-matrix braiding of $\mathcal{U}_q(\mathfrak{su}(2))$. The parameter $q$ controls their relative strength:

- The strong binding scales with $\tfrac{1}{2}(q + q^{-1})$ (the baseline Skein weight).
- The electromagnetic repulsion scales with $\tfrac{1}{2}(q - q^{-1})$ (the crossing asymmetry).

Their ratio evaluates to

$$
  \frac{\text{Coulomb}}{\text{Strong}}
  =  \frac{q - q^{-1}}{q + q^{-1}}
  =  \tanh\!\left(\ln q\right).
$$

At $q = 1$ (:refterm[classical limit]{#meqou-foundations:classical-limit-functor}), the asymmetry vanishes and the electromagnetic interaction disappears. At $q \to \infty$ (deep-quantum regime), the ratio approaches $1$ and the two interactions balance.

The [Coulomb charge](#meqou-foundations:def:writhe-character) definition in [Knots, Particles, and Confinement](#chap:knots-particles-confinement) details the specific assignment of Coulomb charges to protons and neutrons, and its consequences for nuclear stability, which require the Descartes universe ($\chi = -6$).
