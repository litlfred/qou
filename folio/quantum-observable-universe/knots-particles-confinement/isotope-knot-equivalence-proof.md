**Proof.** The relation compares two atom-knots through a single feature, the
proton-quark block of their normal forms, and asks only that the two blocks be
equal. Any relation of the form "$f(K_1) = f(K_2)$" for a function $f$ is an
equivalence relation, because equality is one; here $f$ sends an atom-knot of
fixed $Z$ to its block $w_{q^Z}$. On atom-knots of any proton count the same
argument applies to $f(K) = (Z, w_{q^Z})$, which records the proton count as
well; restricted to fixed $Z$ it gives back agreement of the blocks. The three
properties are checked against that observation; both forms are checked in Lean
as `QOU.BraidsAndKnots.IsotopeKnot.equivalence`.

*Reflexivity.* $f(K) = f(K)$, so $K \sim K$. The definition of isotopes allows
$N_1 = N_2$, so a knot is an isotope of itself.

*Symmetry.* $f(K_1) = f(K_2)$ implies $f(K_2) = f(K_1)$.

*Transitivity.* $f(K_1) = f(K_2)$ and $f(K_2) = f(K_3)$ give $f(K_1) = f(K_3)$.

The same observation describes the classes: each class is a fibre of $f$, so it
is labelled by its common proton-quark block $w_{q^Z}$, and its members differ
only in the remaining factors of the normal form, the neutron-quark block
$w_{\bar q^{N}}$ and the connector $w_{\mathrm{inter}}$. For fixed $Z$ the
quotient by $\sim$ is the set of these labels, the element classes; for
example, at $Z = 6$ the class of the carbon block contains the knots for
${}^{12}\mathrm{C}$, ${}^{13}\mathrm{C}$, ${}^{14}\mathrm{C}$ and the other carbon
isotopes. $\square$
