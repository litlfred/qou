Quarks are not fundamental knots. A quark is a neutrino (an unknot) trapped in a :refterm[color tube]{#meqou-geometry-and-mass:color-tube-fibers} of :refterm[Bring's surface]{#meqou-foundations:brings-surface}. It links Borromean-style with two other unknots in the three-sphere of the :refterm[Reeb bundle]{#meqou-foundations:reeb-bundle} over the :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor}.

The **colour-tube realisation** of a [Borromean baryon](#def:borromean-baryon) threads its three unknots through the color tubes $(r, g, b)$ of the Bring's surface ([color tube coordinates](#meqou-geometry-and-mass:def:color-tube-coordinates)), bound by the Hopf link $\mathcal{L}_H$:

$$
  \mathfrak{p}
  = 
  \mathcal{B}_3(\nu_r, \nu_g, \nu_b)
   \oplus  \mathcal{L}_H,
$$

where the unknots $\nu_r$, $\nu_g$, $\nu_b$ ([neutrino](#def:neutrino-knot)) lie in the red, green, and blue color tubes, respectively. A **Borromean quark** is one of these three unknots, and its flavour, up or down, is its strand weight $I_3 = \pm\tfrac12$, the [nuclear isospin](#def:nuclear-isospin), within the Borromean structure.

**Borromean rather than Hopf.**

The Borromean link $\mathcal{B}_3$ requires that no two components link, yet all three together remain inseparable. Removing any one component frees the other two. This enforces color confinement. No isolated quark (a single unknot removed from $\mathcal{B}_3$) can exist. No two-quark bound state (a diquark) is stable. Only the three-quark composite remains confined. 

The Hopf link $\mathcal{L}_H$, by contrast, links any two components pairwise. A Hopf chain of three unknots permits diquark states (remove one, and the other two remain linked), contradicting confinement. The two cases are told apart by link-homotopy invariants: three-component links in $S^3$ are classified up to link homotopy by their pairwise linking numbers and Milnor's triple linking number, and the Borromean rings have all pairwise numbers zero and triple number $\pm 1$ \cite{dgkmsv2013}.

**Up and down from the strand weight.**

Within $\mathcal{B}_3$, the cyclic symmetry of the color tubes relates the three components. The $S_3$ permutation symmetry acts on the color assignment $(r, g, b)$. Breaking this symmetry into a $2 + 1$ partition yields two components with one strand weight (up quarks) and one with the other (:refterm[down quark]{#down-quark}):

- **:refterm[Up quark]{#up-quark}** ($u$): Unknot in a color tube with strand weight $I_3 = +\tfrac12$ within $\mathcal{B}_3$. It contributes $+2/3$ to the proton charge.
- **Down quark** ($d$): Unknot in a color tube with strand weight $I_3 = -\tfrac12$ within $\mathcal{B}_3$. It contributes $-1/3$ to the proton charge.

The proton $\mathfrak{p} = [\mathfrak{u}, \mathfrak{u}, \mathfrak{d}]_p$ exhibits the $2 + 1$ partition: two up-weight unknots and one down-weight. The :refterm[neutron]{#categorical-neutron} $\mathfrak{n} = [\mathfrak{u}, \mathfrak{d}, \mathfrak{d}]_p$ exhibits the $1 + 2$ partition.

**Crossing orientation is not writhe.**
The $\pm$ labels denote the exponent sign of the braid generator at each crossing of $\mathcal{B}_3$ (explicitly, $\sigma_i$ for positive and $\sigma_i^{-1}$ for negative). The generator index $i \in \{0, 1\}$ identifies which adjacent pair of strands crosses, independently of the sign. These crossings occur between distinct strands, not as self-crossings of any single strand. In the standard braid projection, each strand maintains zero self-writhe. The free neutrino remains the same unknot drawn outside any Borromean context. All three pairwise linking numbers vanish (the Brunnian property), while the triple Milnor invariant $\bar{\mu}_{123} = \pm 1$ encodes confinement.

**The three-sphere over the exceptional divisor as quark habitat.**

Borromean linking occurs in the three-sphere of the Reeb bundle over the exceptional divisor of the :refterm[brane]{#meqou-annexes:brane} tower, the divisor at a point where color tubes of Bring's surface meet. The divisor itself is a two-sphere, in which circles cannot link. The unknots (neutrinos) lie over the pair coordinates. Their Borromean linking is a fiber phenomenon existing exclusively in that three-sphere. A free neutrino (an unknot outside a color tube) lacks Borromean partners and acquires no mass from linking.

This framework explains why quarks never appear in isolation. The Borromean structure requires the three-sphere over the exceptional divisor. Pulling a quark out of the baryon means extracting an unknot from $\mathcal{B}_3$. This action unlinks the remaining two components and destroys the baryon. The energy required for this separation exceeds the threshold to create a new quark-antiquark pair (a new Borromean triple). Consequently, the extracted quark immediately re-confines.

**The T(2,n) family.**

The torus knot/link family $T(2,n)$ on the Bring's surface splits into two parallel ladders. The torus-knot particle spectrum is tabulated in [Table: Torus-knot particle spectrum](#tbl:borromean-quark-table-data).

- **Odd $n$:** Knots (1 component) yield fermions (matter).
- **Even $n$:** Links (2 components) yield bosons (force carriers).

The first even case is $T(2,2)$, the Hopf link. It links two of the three Borromean unknots, and there are $\binom{3}{2} = 3$ such pairs. The [gluon](#def:gluon) is not a member of this family: it is not a braid word.

**Consistency with the Skein mass relation.**

Under the mass reading of [hadron reading of skein generation](#rem:skein-generation-hadron-reading), the skein resolution of [skein generation](#prop:skein-generation) writes the mass of a hadronic link as a polynomial in unknot and Hopf-link masses. That reading needs a specialisation of the skein relation in which the Hopf link is not identified with the unknot, and [skein generation](#prop:skein-generation) does not fix one, so the decomposition below is conditional on that choice:

$$
  \mathfrak{m}(\mathcal{H})
  = 
  \sum_j P_j(q)\mathfrak{m}(\nu)
  +  \sum_k Q_k(q)\mathfrak{m}(\mathcal{L}_H).
$$

In the Borromean picture, $\mathfrak{m}(\nu) \approx 0$ since unknot mass is vacuum drag only. Thus, the $Q_k(q)\mathfrak{m}(\mathcal{L}_H)$ terms dominate the hadronic mass. These represent the Hopf link mass contributions from the Borromean structure. This is consistent with the Borromean volume entering the hadronic mass through the Skein resolution.
