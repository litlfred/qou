# One wording for the points the paper told two ways: before and after

Four decisions of 2027-01-01 and two one-sentence points. Every changed passage is here. No number, formula for a mass, proof or Lean statement changes.

## Generations and the 3+2 split together

### [`intro-key-results.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/introduction/intro-key-results.md)

Before:

> and three families (proved modulo strand-split and surface rules).** Splitting five strands into one chiral and one order-sensitive group uniquely forces $3 + 2$, giving $\mathrm{SU}(3)_c \times \mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$ ([colour strand count](#prop:split-bundle-five-unique)).

After:

> and three families (from the axioms).** The Standard Model has a strand of degree two, a strand of degree three and a line; this is its first axiom ([the Standard Model](#meqou-standard-model:def:standard-model)), and it gives $\mathrm{SU}(3)_c \times \mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$. Among the ways to split five strands into two non-abelian blocks, $3 + 2$ is the only one whose first block differs from its conjugate ([colour strand count](#prop:split-bundle-five-unique)).

### [`intro.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/introduction/intro.md)

Before:

> colours, three generations of matter, three-fold handedness. Later
> chapters trace these threes back to five strands split as three plus
> two ([colour strand count](#prop:split-bundle-five-unique)). Many

After:

> colours, three generations of matter, three-fold handedness. In the
> Standard Model the three colours are the three states of a strand of
> degree three, and the three generations are an axiom
> ([the Standard Model](#meqou-standard-model:def:standard-model)). Many

## Three generations: an axiom, with a reason

### [`intro-key-results.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/introduction/intro-key-results.md)

Before:

> Null-homologous two-strand links on the genus-$4$ surface allow exactly three generations ([three generations](#meqou-standard-model:prop:three-generations-even-ladder)), and weight symmetry pairs

After:

> That there are three generations is the third axiom. Bring's surface offers a reason for the number. Suppose a generation is a link $T(2,2k)$, and its Seifert surface is drawn on Bring's surface so that each boundary curve bounds but cannot be shrunk. Then $k$ is $1$, $2$ or $3$ ([three generations](#meqou-standard-model:prop:three-generations-even-ladder)). Weight symmetry pairs

### [`intro-eightfold-status.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/introduction/intro-eightfold-status.md)

Before:

> | **Three generations**, read as windings on Bring's surface $\Sigma_4$ of genus $4$ | For the torus link $T(2,n)$, ask that its minimal Seifert surface $F \subset \Sigma_4$ have an essential separating boundary, $0 < g(F) < 4$. This removes $n = 1$ and $n = 9$ and leaves the odd windings $n \in \{3, 5, 7\}$, which number $g - 1 = 3$. | Essentiality of $\partial F$ is a topological stability premise (former named choice N39, retired); the odd windings are superseded as the generation assignment by the even lepton ladder $T(2,2g)$ ([named choice](#sec:introduction-named-choices) N5); complement involution $k \mapsto 4 - k$ pairs $3 \leftrightarrow 7$ into $\lfloor g/2 \rfloor = 2$ unoriented curve types unless Seifert-side orientation is fixed, and $T(3,4)$ also passes the curve filter (*Conditional / Open*). | :refterm[N5]{#named-choice-n5} (supersedes the retired N39 premise); complement involution and curve filter: none beyond the stated premises |

After:

> | **Three generations** | Bring's surface offers a reason for the number. Suppose a generation is a link $T(2,2k)$, and its Seifert surface is drawn on Bring's surface so that each boundary curve bounds but cannot be shrunk. Then $k$ is $1$, $2$ or $3$ ([three generations](#meqou-standard-model:prop:three-generations-even-ladder)). | That there are three generations is the third axiom of the Standard Model. That a generation is such a link, drawn in this way, is assumed (*Assumed*). | Axiom S2 of [the Standard Model](#meqou-standard-model:def:standard-model); the link of a generation: :refterm[N5]{#named-choice-n5} |

### [`intro-sm-26-parameters.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/introduction/intro-sm-26-parameters.md)

Before:

> | Multiplet & $N_g = 3$ :refterm[derived]{#meqou-annexes:estimate-status-derived} from $K^5$;

After:

> | Multiplet :refterm[derived]{#meqou-annexes:estimate-status-derived} from $K^5$; $N_g = 3$ is an axiom (S2 of [the Standard Model](#meqou-standard-model:def:standard-model));

- before: `$g(\Sigma_4) - 1 = 3$ windings ([five strands from Bring]`
- after: `([five strands from Bring]`

- before: `($16$ Weyl states/gen across $g(\Sigma_4)-1=3$ windings)`
- after: `($16$ Weyl states in each of the three generations)`

### [`three-generations-even-ladder.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-standard-model/knots-particles-confinement/three-generations-even-ladder.md)

Before:

> The bound uses only $g = 4$;

After:

> In the Standard Model the number three is an axiom (S2 of [the Standard Model](#def:standard-model)); this proposition offers a reason for it. The bound uses only $g = 4$;

### [`eightfold-open-problems.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-standard-model/eightfold-way/eightfold-open-problems.md)

Before:

>    *Superseded as the generation assignment by the even lepton ladder
>    $T(2,2g)$ (named choice N5); the odd-winding
>    reduction below is kept as the record of the earlier route, and former
>    N39 (essential boundary) is retired.*
>    The $A_2$ root system and eightfold-way classification are
>    generation-independent.  Why there are exactly three generations
>    of fermions is a separate open problem, not addressed here.
>
>    **Reduction to one premise.**  The Seifert-genus filter
>    $g(T(2,n)) = (n-1)/2 \le g(\Sigma_4) = 4$ admits $n \in \{3,5,7,9\}$.
>    Refine its own premise rather than adding a filter: the minimal Seifert
>    surface $F$ of the lepton sits in the aether surface $\Sigma_4$, so
>    $\partial F$ is a separating curve with sides of genus $k = g(K)$ and
>    $4 - k$.  *Premise (labelled, not derived):* a lepton is stable on the
>    aether only if $\partial F$ is essential (not null-homotopic).  By the
>    cited classification (a separating curve is null-homotopic iff it bounds a
>    disk; Epstein 1966, Farb--Margalit §1.3), this means $0 < k < 4$, so
>    $n \in \{3, 5, 7\}$, and for a genus-$g$ aether there are exactly $g - 1$
>    generations.  The single criterion removes both ends: $n = 1$ (the
>    Seifert side is a disk) and $n = 9$ (the complement is a disk).  Among all
>    torus knots the essential ones are $T(2,3), T(2,5), T(2,7), T(3,4)$.
>    All of this is proved, with no empirical input.
>
>    *What stays open.*  (i) The essentiality premise itself.  (ii) The count
>    is of curves with a chosen side; the complement involution $k \mapsto 4-k$
>    pairs $n = 3 \leftrightarrow 7$ and fixes $n = 5$, so up to that
>    involution there are only $2$ curve types.  Whether the electron and the
>    tau are distinct or complementary views of one curve type is not settled,
>    and this is the same three-versus-two tension that the $S_5$-equivariant
>    filter exhibits.  (iii) Why leptons are the two-strand
>    ladder is the dictionary's premise; $T(3,4)$ also passes.

After:

>    The $A_2$ root system and eightfold-way classification are
>    generation-independent.  That there are three generations is the third
>    axiom of [the Standard Model](#def:standard-model).  Bring's surface
>    offers a reason for the number.  Suppose a generation is a link
>    $T(2,2k)$, and its Seifert surface is drawn on Bring's surface so that
>    each boundary curve bounds but cannot be shrunk.  Then $k$ is $1$, $2$
>    or $3$ ([three generations](#prop:three-generations-even-ladder)).
>    *Open:* why a generation should be such a link, drawn in this way.

## The 3+2 split: an axiom, with a remark

### [`split-bundle-five-unique.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/quantum-observable-universes/split-bundle-five-unique.md)

Before:

> Given them and five strands, the $3 + 2$ split follows with no count chosen to match empirical data.

After:

> Given them and five strands, the $3 + 2$ split follows. In the Standard Model the strand of degree two and the strand of degree three are the first axiom (S0 of [the Standard Model](#meqou-standard-model:def:standard-model)), and this proposition is a remark on that choice.

## The baryon: the Borromean word alone

### [`borromean-baryon.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-standard-model/particles-defined/borromean-baryon.md)

Before:

> A **:defterm[Borromean baryon]{#borromean-baryon}** is a :refterm[hadron]{#hadron} whose three constituents are unknots $\unknot$ joined by the Borromean link $\mathcal{B}_3$ and bound by the Hopf link $\mathcal{L}_H$:
>
> $$
>   B = 
>   \mathcal{B}_3(\unknot, \unknot, \unknot)
>    \oplus  \mathcal{L}_H
> $$

After:

> A **:defterm[Borromean baryon]{#borromean-baryon}** is a :refterm[hadron]{#hadron} of three quark strands joined by the Borromean word $(\sigma_0\sigma_1^{-1})^3$, [the commutator of the two neighbouring full turns](#meqou-foundations:def:bodies-by-turns). Each strand closes to an unknot $\unknot$, and the three together close to the Borromean link $\mathcal{B}_3$:
>
> $$
>   B = 
>   \mathcal{B}_3(\unknot, \unknot, \unknot)
> $$

### [`particle-knot-notation.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-standard-model/particles-defined/particle-knot-notation.md)

Before:

> is written $[\mathfrak{K}_1, \mathfrak{K}_2, \mathfrak{K}_3]_p \oplus \mathcal{L}_H$, where the subscript designates colour-tube coupling and $\oplus$ denotes linking.

After:

> of three strands is written $[\mathfrak{K}_1, \mathfrak{K}_2, \mathfrak{K}_3]_p$, where the subscript designates colour-tube coupling. For a Borromean baryon the strands are joined by the Borromean word $(\sigma_0\sigma_1^{-1})^3$.

Before:

> [\mathfrak{K}_u, \mathfrak{K}_u, \mathfrak{K}_d]_p
>   \oplus \mathcal{L}_H.

After:

> [\mathfrak{K}_u, \mathfrak{K}_u, \mathfrak{K}_d]_p.

### [`borromean-baryon-mass-formula.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-standard-model/mass-archimedean-realisation/borromean-baryon-mass-formula.md)

- before: `(\unknot, \unknot, \unknot) \oplus \mathcal{L}_H`
- after: `(\unknot, \unknot, \unknot)`

### [`borromean-quark.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-standard-model/mass-theory/borromean-quark.md)

- before: `, bound by the Hopf link $\mathcal{L}_H$:`
- after: `:`

Before:

> (\nu_r, \nu_g, \nu_b)
>    \oplus  \mathcal{L}_H,

After:

> (\nu_r, \nu_g, \nu_b),

- before: `the Hopf link. It links two of the three Borromean unknots, and there are $\binom{3}{2} = 3$ such pairs.`
- after: `the Hopf link. No two of the three Borromean unknots form one: their pairwise linking numbers are zero.`

### [`quarks-borromean-picture.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-standard-model/measurement-observation/quarks-borromean-picture.md)

- before: `$\mathcal{B}_3(\nu_r, \nu_g, \nu_b)$ bound by the Hopf link $\mathcal{L}_H$:`
- after: `$\mathcal{B}_3(\nu_r, \nu_g, \nu_b)$:`

- before: `(\nu_r, \nu_g, \nu_b) \oplus \mathcal{L}_H`
- after: `(\nu_r, \nu_g, \nu_b)`
- 2 places

### [`electron-immortality.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-standard-model/nuclear-interactions/electron-immortality.md)

- before: `[u,d,d]_p \oplus \mathcal{L}_H`
- after: `[u,d,d]_p`

- before: `[u,u,d]_p \oplus \mathcal{L}_H`
- after: `[u,u,d]_p`

### [`hydrogen-partition-function.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-standard-model/information-theory/hydrogen-partition-function.md)

- before: `($6$ crossings), its Hopf binding $\mathcal{L}_H$, and one electron word`
- after: `($6$ crossings) and one electron word`

### [`knot-periodic-table.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-annexes/appendix-knot-periodic-table/knot-periodic-table.md)

- before: `\mathfrak{d}]_p \oplus \mathcal{L}_H`
- after: `\mathfrak{d}]_p`
- 2 places

- before: `(color-linked quark triple)`
- after: `(three quark strands joined by the Borromean word)`

### [`particle-nf-table.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-annexes/appendix-knot-periodic-table/particle-nf-table.md)

Before:

> This is the
>    Hopf link $\mathcal{L}_H$ from [Definition](#meqou-standard-model:def:borromean-baryon):
>    $B = \mathcal{B}_3 \oplus \mathcal{L}_H$.

After:

> It closes to the
>    Borromean link $\mathcal{B}_3$ of the [Borromean baryon](#meqou-standard-model:def:borromean-baryon).

### [`building-block-knots-table7-data.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-empirics/observations/building-block-knots-table7-data.md)

- before: `$\mathcal{B}_3(u,u,d) \oplus \mathcal{L}_H`
- after: `$\mathcal{B}_3(u,u,d)`

- before: `$\mathcal{B}_3(u,d,d) \oplus \mathcal{L}_H`
- after: `$\mathcal{B}_3(u,d,d)`

### [`mass-comparison-table-table2-data.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-empirics/observations/mass-comparison-table-table2-data.md)

- before: `$[u,u,d]_p \oplus \mathcal{L}_H`
- after: `$[u,u,d]_p`

- before: `$[u,d,d]_p \oplus \mathcal{L}_H`
- after: `$[u,d,d]_p`

### [`hydrogen-knot-structure.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-empirics/observations/hydrogen-knot-structure.md)

- before: `(\nu_r, \nu_g, \nu_b) \oplus \mathcal{L}_H`
- after: `(\nu_r, \nu_g, \nu_b)`

- before: `**1 Borromean** + **2 Hopf** links`
- after: `**1 Borromean** + **1 Hopf** link`

### [`hydrogen-knot-structure-table1-data.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-empirics/observations/hydrogen-knot-structure-table1-data.md)

Before:

> | $\mathcal{B}_3$ | Borromean link | 1 | Color confinement |
> | $\mathcal{L}_H$ | Hopf link $T(2,2)$ | 1 | Baryon binding |

After:

> | $\mathcal{B}_3$ | Borromean link | 1 | Baryon binding, color confinement |

### [`chirality-trefoil-electron-positron.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-empirics/predicted-spectra/chirality-trefoil-electron-positron.md)

- before: `\bar d]_p \oplus \mathcal{L}_H ,`
- after: `\bar d]_p ,`

### [`knot-formula-table.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-empirics/predicted-spectra/knot-formula-table.md)

Before:

> are color-tube-linked triples bound by Hopf links:

After:

> are triples of quark strands joined by the Borromean word $(\sigma_0\sigma_1^{-1})^3$ ([Borromean baryon](#meqou-standard-model:def:borromean-baryon)):

- before: `\mathfrak{d}]_p \oplus \mathcal{L}_H`
- after: `\mathfrak{d}]_p`
- 2 places

### [`knot-formula-table-table4-data.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-empirics/predicted-spectra/knot-formula-table-table4-data.md)

- before: `]_p \oplus \mathcal{L}_H`
- after: `]_p`
- 4 places

## The time-reversal page, which argued with the Hopf link

### [`time-reversal-energy-barrier.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-empirics/observations/time-reversal-energy-barrier.md)

Before:

> \mathfrak{d}]_p \oplus \mathcal{L}_H$, three unknot strands joined by the Borromean word $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$ and bound by the Hopf link $\mathcal{L}_H$.

After:

> \mathfrak{d}]_p$, three unknot strands joined by the Borromean word $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$.

Before:

> 3. **The Hopf summand.** The oriented Hopf link $\mathcal{L}_H$ carries linking number $+1$ and its mirror $-1$. As for the electron, this separates the two only as oriented links.

After:

> *(removed)*

Before:

> which is charge conjugation and not a chirality reversal; and, if its orientation is part of the proton's data, the sign of the Hopf summand $\mathcal{L}_H$. The same holds for the neutron $[\mathfrak{u}, \mathfrak{d}, \mathfrak{d}]_p \oplus \mathcal{L}_H$.

After:

> which is charge conjugation and not a chirality reversal. The same holds for the neutron $[\mathfrak{u}, \mathfrak{d}, \mathfrak{d}]_p$.

- before: `does not follow from the link type of the Borromean core: its chirality reversal`
- after: `does not follow from the link type: the chirality reversal of the Borromean word`

- before: `no barrier from the Borromean core (amphichiral); only the oriented Hopf summand`
- after: `no barrier from the link type (the Borromean link is amphichiral)`

- before: `does not carry over to the Borromean core:`
- after: `does not carry over to the Borromean word:`

- before: `the proton's Borromean core are amphichiral`
- after: `the proton's Borromean link are amphichiral`

## The two fitted things, named everywhere

The last sentence, on rows marked as selected, was added after a further decision of 2027-01-01 (*"A Add it (Recommended)"*, relayed by the swarm manager).

### [`intro-sm-26-parameters.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/introduction/intro-sm-26-parameters.md)

Before:

> Exactly three physical measurements calibrate the framework ($m_e$ [$\mathrm{Cal}_e$], $m_{\mathfrak{p}}/m_e$ fixing $q_0^{(p)}$ [$\mathrm{Cal}_q$], and $m_{\pi^\pm}$ [$\mathrm{Cal}_\pi$]); zero parameters are fitted (

After:

> Three measured numbers calibrate the model: the electron mass ($\mathrm{Cal}_e$), the proton-to-electron mass ratio ($\mathrm{Cal}_q$, which fixes $q_0^{(p)}$) and the pion mass ($\mathrm{Cal}_\pi$). Two further things were chosen to match a measurement: the whole number $12$ in the proton relation, and the channel of the kaon ratio. They are marked as fitted wherever they are used (…). Other rows of the accuracy table also rest on a choice made after a comparison; they are marked as selected.

- before: `\mathrm{Cal}_\pi$), $0$ fitted parameters**`
- after: `\mathrm{Cal}_\pi$), $2$ fitted choices (the $12$ of the proton relation, the kaon channel)**`

### [`intro-model-and-measurement.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/introduction/intro-model-and-measurement.md)

Before:

> Nothing else is fitted. In particular no object (a knot, a partition,
> a truncation order) is chosen because it reproduces a measured value;
> such a choice would be a fourth calibration in disguise
> (

After:

> Two further things were chosen to match a measurement: the whole number
> $12$ in the proton relation, and the channel of the kaon ratio. They are
> marked as fitted wherever they are used. Other rows of the accuracy table also rest on a choice made after a comparison; they are marked as selected. Any other object (a knot, a
> partition, a truncation order) chosen because it reproduces a measured
> value would be a fourth calibration in disguise
> (

### [`intro-gg-hadron-highlights.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/introduction/intro-gg-hadron-highlights.md)

Before:

> Every other number in the table is computed, not fitted (

After:

> Two further things were chosen to match a measurement: the whole number $12$ in the proton relation, and the channel of the kaon ratio. They are marked as fitted wherever they are used (…). Other rows of the accuracy table also rest on a choice made after a comparison; they are marked as selected.

### [`intro-opening.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/introduction/intro-opening.md)

Before:

> It also uses **one fitted whole number**, the $12$ in the proton identity that fixes $q_0$.

After:

> **Two further things were chosen to match a measurement**: the whole number $12$ in the proton relation, and the channel of the kaon ratio. They are marked as fitted wherever they are used. Other rows of the accuracy table also rest on a choice made after a comparison; they are marked as selected.

## The muon mass, one sentence

### [`intro-model-and-measurement.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/introduction/intro-model-and-measurement.md)

Before:

> the figure-eight muon relation
>   $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$ is recorded as a labelled
>   calibration, not a derivation, and $m_\mu/m_e$ is scored as a
>   forward comparison at $q_0$

After:

> the muon mass is chosen, not derived: it is set equal to a multiple of a
>   hyperbolic volume, $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$. No braid
>   has that mass as a function of $q$
>   ([vacuum volume scale](#meqou-standard-model:prop:vacuum-volume-scale-not-mass)).
>   The chosen value is compared with the measured one at $q_0$

## Bring's surface, one sentence

### [`strand-chapter-intro.md`](https://github.com/litlfred/qou/blob/claude/two-ways-one-wording-2027-01-01/folio/meqou-foundations/one-strand-of-any-degree/strand-chapter-intro.md)

Before:

> The last section says how hyperbolic volume arises

After:

> The strands live on a base curve. The axioms for strands do not fix this curve; the :refterm[Descartes condition]{#meqou-geometry-and-mass:archimedean-condition} and the $S_5$ symmetry do, and the curve is then [Bring's surface](#def:brings-surface) ([Descartes theorem](#meqou-geometry-and-mass:thm:descartes)). The last section says how hyperbolic volume arises

## After the second reading, 2027-01-01

Another session read all changes against the pages. These places were corrected:

- `eightfold-open-problems.md`, the row "Three generations" of the inventory. Before: it said that the count was "superseded as the generation assignment" and that the older filter "is kept below as a record". After:

> **axiom** (S2 of the Standard Model), with a reason: on the ladder $T(2,2g)$ the count of three is proved, *conditional* on null-homologous components; why a generation should be such a link is open

- `hydrogen-partition-function.md`, two places. The proton is the Borromean link, without "with Hopf binding". The writhe now reads:

> The electron word has writhe $3$, so the two together have writhe $0 + 3 = 3$. The Hopf link that joins electron and proton in the atom adds $\pm 2$, so the total writhe of $K_H$ is odd and hence not zero.

- `deconfinement-golden-threshold.md`: "the Hopf binding energy per baryon" is now "the binding energy of the Borromean word per baryon", and the number of links is "the number of crossings of the Borromean word". Both counts are six.
- Author notes and declared dependencies of five pages.

The removed passage on the odd windings is in the Recycle Bin word for word, in the copy `retired-blocks/2026-12-23-seven-cited-results/eightfold-way/eightfold-open-problems.md`.

## Two pages that still make the claim

Not changed, for the owner:

- `symmetry-preserving-leptons.md`: "The genus saturation at $T_{2,9}$ excludes fourth and higher generations." The accepted plan moves this page to the speculations.
- `t211-ideal-annihilation.md`: it calls the fourth-generation candidate "topologically annihilated".

## The owner's two answers, 2027-01-02

**The kaon ratio.** On the four introduction pages, before: "They are marked as fitted wherever they are used." After:

> The $12$ is marked as fitted and the kaon ratio as selected, which is also a fit.

On the page that compares the kaon ratio with the measurement, "($0$ fitted parameters)", "zero-fit" and "a conditional representation-theoretic prediction whose algebraic $(3, 4)$ channel is uniquely forced" are gone. It now says:

> The channel was chosen to match the measured ratio, so the ratio is selected, which is also a fit.

> Accordingly, $m_{K^\pm} / m_{\pi^\pm}$ is a selected value and not a prediction. The $(3, 4)$ channel is the unique one of its kind at the minimal degree $k = 3$, but it was chosen to match the measurement

**A fourth generation.** "The algebra forbids a fourth generation" left the key results. The two annex theorems behind it keep their inequality, without "forbids $N_g \ge 4$", and say:

> This concerns the odd torus links $T(2,n)$ only. A generation is a link of the even ladder $T(2,2g)$, and that there are three is axiom S2 of the Standard Model; this inequality does not derive it.

The same claim stood on three more pages, and was corrected there too: `intro-sm-completeness-synopsis.md` ("The same count explains why there is no fourth generation"), `intro-sm-26-parameters.md` ("eliminating fourth-generation ... freedoms") and `sm-operator-comparison-tables.md` ("forbids $N_g \ge 4$"). The title of the first annex theorem, and of its proof, no longer says "algebraic exclusion of fourth-generation"; it names "the winding-$9$ inequality of the odd ladder".

**Not changed:** `quarks-borromean-picture.md` on flavour and crossings belongs to the flavour audit (bean qou-flv1). `nucleon-borromean-topology.md` states its separate Hopf link as a model. `split-bundle-five-unique` links forward to the Standard Model in its text only, because a declared dependency would point from Volume 0 to Volume 2.
