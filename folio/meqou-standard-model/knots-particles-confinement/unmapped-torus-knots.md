The particle dictionary assigns physical identities to five of the seven :refterm[torus knot generators]{#torus-knot-generators}. Two have no derived assignment; candidates are given below:

| Generator | Knot | Genus | Crossings | Assignment |
|-----------|------|-------|-----------|------------|
| $T_{2,9}$ | $9_1$ | $4$ | $9$ | Strong binding (a reading) |
| $T_{3,5}$ | $10_{124}$ | $4$ | $10$ | Vertex of beta decay (an assumption) |

Both saturate the Seifert genus limit of :refterm[Bring's surface]{#meqou-foundations:brings-surface}. Their crossing numbers maximize complexity within $\mathcal{G}$.

**The assignment gap.**
Within the Bring-surface torus-knot generator set $\mathcal{G}$ (which supplies the quark-generation winding partners and the two-strand backup lepton tower alongside the primary three-strand charged-lepton link ladder $2^2_1, 4^2_1, 5^2_1$), the mapping uses:

- $\unknot$: :refterm[neutrino]{#neutrino-knot} $\nu$ (genus 0)
- $T_{2,3}$: winding partner of the :refterm[up quark]{#up-quark} $\mathfrak{u}$; two-strand backup $e^-$ (primary $e^-: \sigma_0\sigma_1\sigma_0 \to 2^2_1$, genus 1)
- $T_{2,5}$: winding partner of the charm quark $\mathfrak{c}$; two-strand backup $\mu^-$ (primary $\mu^-: \sigma_0^4\sigma_1^{-1} \to 4^2_1$, genus 2)
- $T_{2,7}$: winding partner of $\mathfrak{b}^{\sigma}$; two-strand backup $\tau^-$ (primary $\tau^-: \sigma_0^6\sigma_1^{-1} \to T(2,6)$, genus 3)
- $T_{3,4}$: Hopf${}^2$ color binding (genus 3, force carrier)

Standard Model fermions exhaust at genus 3. Bring's surface supplies two additional genus-4 generators. Known matter particles do not require them.

**The three-fold cover structure of $T_{2,9}$.**

The longitudinal winding number of $T_{2,9}$ factors as $9 = 3 \times 3$. This factorization is unique among $T_{2,n}$ generators:

| Generator | $n$ | $n/3$ | Role |
|-----------|-----|-------|------|
| $T_{2,3}$ | $3$ | $1$ | Matter (winding partner of up quark; two-strand backup $e^-$) |
| $T_{2,5}$ | $5$ | — | Matter (winding partner of charm; two-strand backup $\mu^-$) |
| $T_{2,7}$ | $7$ | — | Matter (winding partner of bottom; two-strand backup $\tau^-$) |
| $T_{2,9}$ | $9$ | $\mathbf{3}$ | **Three-fold cover of $T_{2,3}$** |

On the torus, $T_{2,9}$ traces the trefoil pattern three times around the longitude. It is the unique three-fold cover of $T_{2,3}$ within $\mathcal{G}$. The knot group relation $x^2 = y^9 = (y^3)^3$ reflects this factorization: the longitudinal generator $y$ completes three $T_{2,3}$ periods before closing.

This three-fold structure aligns with the three color tubes. Each color fiber carries one copy of the trefoil pattern. $T_{2,9}$ wraps once through each :refterm[color tube]{#meqou-geometry-and-mass:color-tube-fibers} per longitudinal period, interpolating all three simultaneously.

**Force interpretation.**
The Standard Model matter/force distinction aligns with winding numbers:

- **Matter generators** ($T_{2,3}$, $T_{2,5}$, $T_{2,7}$) have prime winding numbers. They do not factor through a lower generator.
- **Force and vertex generators** ($T_{3,4}$, $T_{3,5}$, $T_{2,9}$) populate the $H^{0,1}$ antiholomorphic sector. The composite winding $9 = 3 \times 3$ of $T_{2,9}$ factors through $T_{2,3}$. The knot $T_{3,4}$ provides Hopf-squared color binding. The knot $T_{3,5}$ carries three-strand colour at the second-generation column; it is taken as the vertex of beta decay, not as a carrier of the weak force.

A generator whose winding interpolates three matter copies binds rather than acts as a standalone particle. This yields the identification:

$$
  T_{2,9} \longleftrightarrow \text{strong force (strong-binding knot)}.
$$

The 9 crossings of $T_{2,9}$ provide exactly three crossing triples, one per color tube. In the :refterm[Borromean baryon]{#borromean-baryon}, the three color fibers thread the three quark components. As their three-fold cover, $T_{2,9}$ supplies the topological rigidity that holds the configuration together. The zero hyperbolic volume of $T_{2,9}$ fits a massless carrier.

**The structure of $T_{3,5}$.**

The torus knot $T_{3,5}$ has 3-strand meridional winding. This places it in the same winding family as $T_{3,4}$. Its longitudinal winding $n = 5$ matches $T_{2,5}$ (muon, charm). This creates a cross-link between the two winding families:

| $m \backslash n$ | $3$ | $4$ | $5$ | $7$ | $9$ |
|------------------|-----|-----|-----|-----|-----|
| $2$ | $e^-, u$ | — | $\mu, c$ | $\tau, b^{\sigma}$ | **force** |
| $3$ | — | **force** | **vertex** | — | — |

The knot $T_{3,5}$ sits at the intersection of the $m = 3$ (quark) row and the $n = 5$ (second-generation) column. Its knot group relation $x^3 = y^5$ intertwines the three-strand color structure with five-fold longitudinal winding.

If $T_{2,9}$ carries the strong force, $T_{3,5}$ is the natural candidate for a flavor-changing vertex. It topologically connects the $m = 2$ and $m = 3$ families. The weak force changes quark flavor (e.g., $u \leftrightarrow d$ via $W^{\pm}$) and requires precisely this link between the families. Accordingly [the definition of beta decay](#def:beta-decay-skein) takes $T_{3,5}$ as its vertex, as an assumption. The knot is not a carrier: $W$, $Z$ and Higgs are read as [the links $T(2,4)$, $T(2,6)$, $T(2,8)$](#ident:electroweak-higgs-torus-link-triplet).

**Rejected alternative: $T_{3,5}$ as the $gg \to c\bar{c}$ vertex.**
Another reading takes $T_{3,5}$ from the pair production of quarks. Dominant second-generation quark production is gluon fusion $gg \to c\bar{c}$. On that reading each incoming [gluon](#def:gluon) is a two-strand state, a quark strand and an antiquark strand in the colour octet, and the Frobenius Gram matrix selects the emergent pair by the colour-tube threading operation, which attaches the three-strand ($m = 3$) colour structure to the second-generation longitudinal winding $n = 5$. There $T_{3,5}$ is the production vertex, and the second-generation quark is its coloured outgoing leg: a colour-threaded $T_{2,5}$. The uncoloured $T_{2,5}$ would be the generation label the quark shares with the muon, and $T_{3,5}$ its coloured realisation under threading. This reading is not adopted, because the definition of beta decay and the calculations built on it take the same knot as the vertex of beta decay. That the $W$ is read as the link $T(2,4)$ speaks against $T_{3,5}$ as a carrier, not against it as a vertex. The rejected reading would also fix a channel, not a mass: $T_{3,5}$ has zero hyperbolic volume, and no second-generation quark mass is derived from it.

**Summary of candidate assignments.**

| Generator | Structure | Candidate | Rationale |
|-----------|-----------|-----------|-----------|
| $T_{2,9}$ | Three-fold cover of $T_{2,3}$ | Strong force / strong-binding knot | Interpolates 3 color copies of the trefoil; zero volume = massless |
| $T_{3,5}$ | Cross-link of $m = 3$, $n = 5$ | Vertex of beta decay (an assumption) | Connects the $m = 2$ and $m = 3$ families; the $gg \to c\bar{c}$ vertex is a rejected alternative |

**Open problem.**
Make the force interpretation precise. Derive the roles of $T_{2,9}$ and $T_{3,5}$, which are assumed here. Compute their Skein interaction terms with matter generators. Compare coupling constants derived from the mass functional with Standard Model values.
