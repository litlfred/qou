# The "knot factor" belongs to the braid, and the 80 torus-knot pages sorted

Date: 2027-01-02. Follow-up to the [knot-wording audit](2027-01-02-knot-wording-audit.md). Bean: qou-kwa1.
No page is changed here. Every "before" text below was checked against `main` on this date and occurs exactly once.

## 1. Result

1. **The "knot factor" is not a property of the knot (proved in Lean, over every commutative ring with q invertible).** The braids σ₀σ₁ and σ₀σ₁⁻¹ both close to the unknot, and their factors differ. In the other direction, σ₀σ₁ (unknot) and σ₀³σ₁ (trefoil) have the same factor. So the pages must say "braid".
2. **Of the 80 pages that take torus knots as the source of the particles, 66 need no new decision**: 19 already agree with the rulings, 28 are settled and only their text has to follow, 19 are on the lists of pages that leave the book. The other 14 come down to three questions.
3. **New errors found:** four, in section 5.

## 2. The Lean file

[`BraidFactorNotKnotInvariant.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/BraidFactorNotKnotInvariant.lean), no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` only. Write h = q − q⁻¹, let z be the parameter of the Markov trace, and let C(β) = 2[3]·a(β), which clears the denominators of a.

| Braid | Closure | C(β) |
|---|---|---|
| σ₀σ₁ | unknot | 2(h²+3) − 3(1+hz−z²) |
| σ₀σ₁⁻¹ | unknot | 2(h²+3) + (1+hz−z²)((1+h²)² − 4) |
| σ₀³σ₁ | trefoil | the same as σ₀σ₁ |
| σ₀³σ₁⁻¹ | trefoil | 2(h²+3) + (1+hz−z²)((1+3h²+h⁴)² − 4) |
| (σ₀σ₁⁻¹)² | figure-eight | 2(h²+3) + (1+hz−z²)(((1+h²)²−2)² − 4) |

- `braid_factor_not_knot_invariant`: the two braids of each knot are joined by Markov moves, and the differences of their values are (1+hz−z²)h²(h²+2) and (1+hz−z²)((1+3h²+h⁴)²−1).
- `mirrorFactor_unknot_ne`: at the Jones value z(q²+1) = q³, in an ordered commutative ring, the two values of the unknot differ for every q > 0 with q ≠ 1.
- `chi21_figureEight`, `mirrorFactor_figureEight_at_one`: used for the corrections below.

The file works with C, not with a: the two agree up to the factor 2[3] by `h3_cleared_EZ_exact_universal_properties`, which is in the corpus. That the figure-eight word closes to the figure-eight knot is classical and not proved there.

## 3. Before and after: the "knot factor" pages

The words stand for three different things:

| Now called | What it is | Proposed name |
|---|---|---|
| knot factor a_𝒦 | pairing of the central part of a braid with its mirror | **braid factor** a(β) |
| knot factor κ | central element with t(x) = τ(xκ), for a trace t | **central factor** κ |
| knot factor F(τ(r,s), N) | factor of one shell in the decay-energy formula | none: that page leaves |

On the pages of the first meaning, β_𝒦 becomes β and a_𝒦 becomes a(β) in every formula. Labels, file names and Lean names stay, as proposed in section 5 of the audit. The other changes:

### The definition

- [`knot-factor-spectral-derivation.ts`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-spectral-derivation.ts)
  - Before: `Knot factor $a_K$ as a central Gram pairing`
  - After: `Braid factor $a(\beta)$ as a central Gram pairing`
- [`knot-factor-spectral-derivation.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-spectral-derivation.md)
  - Before: `*Let $\mathcal{K}$ be a knot with braid representative $\beta_\mathcal{K} \in B_n$ and mirror $\beta_\mathcal{K}^*$.`
  - After: `*Let $\beta \in B_n$ be a braid, and let $\beta^*$ be its mirror: every letter inverted, the order kept.`
- [`knot-factor-spectral-derivation.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-spectral-derivation.md)
  - Before: `Define the knot factor as the Gram pairing of the central part of $\beta_\mathcal{K}$ with its mirror,*`
  - After: `Define the braid factor as the Gram pairing of the central part of $\beta$ with its mirror,*`
- [`knot-factor-spectral-derivation.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-spectral-derivation.md)
  - Before: `The identity holds exactly in $R$.*`
  - After: `The identity holds exactly in $R$.* The braid factor belongs to the braid and not to its closure: $\sigma_0\sigma_1$ and $\sigma_0\sigma_1^{-1}$ both close to the unknot, and their factors differ (proved).`

### The corollary for conjugate mirrors

- [`knot-factor-amphicheiral.ts`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-amphicheiral.ts)
  - Before: `Knot factor for Markov-amphicheiral knots: sum of positive squares`
  - After: `Braid factor when the mirror is conjugate to the braid: sum of squares`
- [`knot-factor-amphicheiral.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-amphicheiral.md)
  - Before: `*Let $\mathcal{K}$ be Markov-amphicheiral. Its mirror braid representative $\beta_\mathcal{K}^*$ is conjugate to $\beta_\mathcal{K}$ in $H_n(R, q)$. There exists $w \in H_n(R, q)^{\times}$ such that:*`
  - After: `*Let $\beta \in B_n$ be a braid whose mirror $\beta^*$ is conjugate to it in $H_n(R, q)$: there is $w \in H_n(R, q)^{\times}$ such that*`
- [`knot-factor-amphicheiral.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-amphicheiral.md)
  - Before: `*The knot factor is therefore a sum of squares`
  - After: `*The braid factor is therefore a sum of squares`
- [`knot-factor-amphicheiral-proof.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-amphicheiral-proof.md)
  - Before: `so for a Markov-amphicheiral knot the mirror contributes the same number`
  - After: `so for a braid conjugate to its mirror the mirror contributes the same number`

### The composite and the shell-closed case

- [`knot-factor-borromean-composite.ts`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-borromean-composite.ts)
  - Before: `Borromean-$k$ composite knot factor is`
  - After: `Borromean-$k$ composite braid factor is`
- [`knot-factor-borromean-composite.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-borromean-composite.md)
  - Before: `the composite knot factor is the product of the components' factors, with no cross-term,*`
  - After: `the composite braid factor is the product of the components' factors, with no cross-term,*`
- [`knot-factor-borromean-composite.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-borromean-composite.md)
  - Before: `In particular, with each component at the figure-eight pairing $a_{4_1} = 1 - h^2$,*`
  - After: `In particular, if each component has the assumed factor $a = 1 - h^2$,*`
- [`knot-factor-shell-closed.ts`](../../folio/meqou-standard-model/mass-archimedean-realisation/knot-factor-shell-closed.ts)
  - Before: `Under the shell-closure equilibrium hypothesis the knot factor is`
  - After: `Under the shell-closure equilibrium hypothesis the braid factor is`
- [`knot-factor-shell-closed.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/knot-factor-shell-closed.md)
  - Before: `*Let $\mathcal{K}$ be a knot with braid representative $\beta_\mathcal{K} \in B_n$, $n \geq 2$, mirror $\beta_\mathcal{K}^*$, and knot factor $a_\mathcal{K}$ as in the [spectral form of the knot factor]`
  - After: `*Let $\beta \in B_n$, $n \geq 2$, be a braid with mirror $\beta^*$ and braid factor $a(\beta)$ as in the [spectral form of the braid factor]`

### The figure-eight example: a wrong number

- [`knot-factor-amphicheiral-comparison.md`](../../folio/meqou-standard-model/mass-habiro-plancherel/knot-factor-amphicheiral-comparison.md)
  - Before: `| $(2,1)$ | $-1$ | $-1$ | yes |`
  - After: `| $(2,1)$ | $(1+h^2)^2-2$ | $(1+h^2)^2-2$ | yes |`
- [`knot-factor-amphicheiral-comparison.md`](../../folio/meqou-standard-model/mass-habiro-plancherel/knot-factor-amphicheiral-comparison.md)
  - Before: `w_{(2,1)}\cdot \tfrac{1}{4}`
  - After: `w_{(2,1)}\cdot \tfrac{1}{4}\bigl((1+h^2)^2-2\bigr)^2`
- [`knot-factor-amphicheiral-comparison.md`](../../folio/meqou-standard-model/mass-habiro-plancherel/knot-factor-amphicheiral-comparison.md)
  - Before: `for the figure-eight knot $4_1$ in $B_3$, evaluated at`
  - After: `for the figure-eight word $(\sigma_1\sigma_2^{-1})^2 \in B_3$, evaluated at`

### The summary table: two rows do not follow

- [`knot-factor-spectral-summary.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/knot-factor-spectral-summary.md)
  - Before: `These corollaries replace empirical per-isotope fits with derived expressions:`
  - After: `The table sets the empirical values beside the corollaries. The first two rows assume the factor $1 - h^2$ for one figure-eight block. It is not the braid factor of the word $(\sigma_0\sigma_1^{-1})^2$: at $q = 1$ that factor is $5/8$, and $1 - h^2$ is $1$.`
- [`knot-factor-spectral-summary.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/knot-factor-spectral-summary.md)
  - Before: `| Knot family |`
  - After: `| Braid |`
- [`knot-factor-spectral-summary.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/knot-factor-spectral-summary.md)
  - Before: `Amphicheiral self-pairing on $e_{(1^n)}$`
  - After: `Assumed`
- [`knot-factor-spectral-summary.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/knot-factor-spectral-summary.md)
  - Before: `Independent product of two figure-eight pairings`
  - After: `Product of two assumed factors`

### The other meaning: the central element of a trace

Here nothing is attached to a knot or a braid. κ is the element with t(x) = τ(xκ) for a trace t, so the word "knot" goes, and "central factor" replaces it.

- [`markov-trace-hecke-functional.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/markov-trace-hecke-functional.md)
  - Before: `**Remark on the knot factor and trace differences**`
  - After: `**Remark on the central factor and trace differences**`
- [`markov-trace-hecke-functional.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/markov-trace-hecke-functional.md)
  - Before: `with one knot factor. On a split element $x \cdot y^{\uparrow m}$ the pairing with the knot factor of $H_n$ equals the product of the pairings with the knot factors of the two smaller algebras.`
  - After: `with one central factor. On a split element $x \cdot y^{\uparrow m}$ the pairing with the central factor of $H_n$ equals the product of the pairings with the central factors of the two smaller algebras.`
- [`markov-trace-hecke-functional-proof.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/markov-trace-hecke-functional-proof.md)
  - Before: `*The knot factor.*`
  - After: `*The central factor.*`
- [`knot-factor-frobenius-pairing.ts`](../../folio/meqou-standard-model/mass-archimedean-realisation/knot-factor-frobenius-pairing.ts)
  - Before: `"Knot factor as Frobenius self-pairing ratio"`
  - After: `"Binding as a difference of braid traces"`
- [`knot-factor-frobenius-pairing.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/knot-factor-frobenius-pairing.md)
  - Before: `The categorical knot factor is given by the central Skein eigenvalue product over signed proton--neutron crossings.`
  - After: `The Markov trace is the symmetrising trace paired with a central factor $\kappa$, $\mathrm{tr}_M(x) = \tau(x\kappa)$ (proved).`

### Pages that only mention it

On these, and on `intro-hecke-baer-star-chirality`, `exchange-criticality-frobenius-lp-duality-intro`, `light-isotope-mass-formula-wigner-pairing-intro`, `frobenius-codim-universal-proof` and `gram-matrix-spectral-connection` (whose sentences must be read with the meaning in mind), the two words "knot factor" become "braid factor" and nothing else changes.

- [`knot-eigenbasis-intro.md`](../../folio/meqou-foundations/braids-and-knots/knot-eigenbasis-intro.md)
  - Before: `[knot factor]`
  - After: `[braid factor]`
- [`braids-and-knots-chapter-thread.md`](../../folio/meqou-foundations/braids-and-knots/braids-and-knots-chapter-thread.md)
  - Before: `with the knot factor as a Gram pairing`
  - After: `with the braid factor as a Gram pairing`
- [`bar-involution-table3-data.md`](../../folio/meqou-standard-model/stochastic-mechanics/bar-involution-table3-data.md)
  - Before: `| knot factor |`
  - After: `| braid factor |`
- [`mass-tower-coefficient-stratification-table1-data.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-coefficient-stratification-table1-data.md)
  - Before: `(knot factor)`
  - After: `(braid factor)`
- [`mass-tower-coefficient-stratification-table2-data.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-coefficient-stratification-table2-data.md)
  - Before: `[knot factor]`
  - After: `[braid factor]`
- [`plancherel-knot-factor-mass-tower-intro.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/plancherel-knot-factor-mass-tower-intro.md)
  - Before: `The knot factor and the mass-tower coefficients`
  - After: `The braid factor and the mass-tower coefficients`
- [`plancherel-knot-factor-mass-tower-intro.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/plancherel-knot-factor-mass-tower-intro.md)
  - Before: `[knot factor is the trivial-block weight]`
  - After: `[braid factor is the trivial-block weight]`
- [`mass-archimedean-realisation.ts`](../../folio/meqou-standard-model/mass-archimedean-realisation/mass-archimedean-realisation.ts)
  - Before: `Jet-Filtered Knot Factors,`
  - After: `Jet-Filtered Braid Factors,`
- [`mass-archimedean-realisation.ts`](../../folio/meqou-standard-model/mass-archimedean-realisation/mass-archimedean-realisation.ts)
  - Before: `Plancherel Knot-Factor and Mass-Tower Closure`
  - After: `Plancherel Braid-Factor and Mass-Tower Closure`
- [`confined-knot-binding.md`](../../folio/meqou-standard-model/mass-theory/confined-knot-binding.md)
  - Before: `the total knot factor to be`
  - After: `the total braid factor to be`
- [`mass-complements-plancherel-intro.md`](../../folio/meqou-standard-model/mass-habiro-plancherel/mass-complements-plancherel-intro.md)
  - Before: `[the Plancherel knot factor]`
  - After: `[the Plancherel braid factor]`
- [`comparisons-mass-theory-intro.md`](../../folio/meqou-empirics/observations/comparisons-mass-theory-intro.md)
  - Before: `knot-factor binding routes`
  - After: `braid-factor binding routes`

The hypothesis of the corollary changes as well as its words. "The knot is equal to its mirror image" is not enough: the unknot is, but σ₀σ₁ and its mirror have exponent sums 2 and −2, so the one-dimensional block gives q² and q⁻² and they are not conjugate. The formula and its proof use only the conjugacy, which the new text states.

Mass is called a knot invariant on two more pages, `reidemeister-mass-invariance` and `wedderburn-trace-staircase-catalan-intro`. That is a conjecture about the trace and not about this factor, so nothing here refutes it. It belongs to class b of the audit.

## 4. The 80 pages

The first version had 77. The independent read of the audit led to three more, all about one table, "Torus-knot particle spectrum".

The full list is in [`torus-pages.tsv`](2027-01-02-knot-wording/torus-pages.tsv). Numbers in the column "Ruling" are rows of [`owner-rulings.md`](../coordination/owner-rulings.md) in this branch (new rulings shift them, so the date is given too):

| Row | Date | Ruling |
|---|---|---|
| 2863, 2865 | 2027-01-01 | the list is "Seifert genus at most 4"; it is a theorem about surfaces and not the source of the particles; that a knot of the model lies on Bring's surface is an assumption |
| 2866, 18 | 2027-01-01, 2027-01-02 | the two genus-4 torus knots in the fine-structure constant are a named free choice; "the force readings elsewhere go" |
| 1559 | 2026-12-07 | T(3,4), T(3,5), T(2,9) leave the particle list |
| 2869, 2868 | 2027-01-01, 2027-01-02 | W, Z, Higgs stay a conjecture without the dropped premise; beta decay names T(3,5) as an assumption |
| 1495 | 2026-12-07 | "fermions are knots" is a conjecture on T(2,n) only |
| 2565 | 2026-12-27 | a hadron is a pure-braid closure, one unknot per strand |
| 752, 861 | 2026-11-21, 2026-11-22 | the electron is σ₀σ₁σ₀; the trefoil and the two-strand ladder are kept as backup |
| 2853 | 2027-01-01 | the theorem on two-component closures is narrowed |

"Page leaves" means that the page is on the lists of draft #22647, or is the continuation of such a page. These need no rewording here.

### General rule (Volumes I and II)

| Page | Verdict | Ruling | What it says, or what is left |
|---|---|---|---|
| [`embeddability-closure-interpretation`](../../folio/meqou-geometry-and-mass/brings-surface/embeddability-closure-interpretation.md) | owner question 1 |  | "a genus-5 particle would be unobservable" |
| [`embeddability-closure-spectral-filter`](../../folio/meqou-geometry-and-mass/brings-surface/embeddability-closure-spectral-filter.md) | owner question 1 |  | the filter itself; one reason given for it is wrong |
| [`generation-completeness-interpretation`](../../folio/meqou-geometry-and-mass/brings-surface/generation-completeness-interpretation.md) | owner question 1 |  | "projection onto knots of genus at most 4" |
| [`knot-exhaustiveness`](../../folio/meqou-foundations/braids-and-knots/knot-exhaustiveness.md) | owner question 1 |  | "the spectral filter excludes knots with genus above 4" |
| [`descartes-knot-eigenbasis-derivation`](../../folio/meqou-geometry-and-mass/brings-surface/descartes-knot-eigenbasis-derivation.md) | owner question 3 |  | "knot-labelled summands" |
| [`vertex-algebra-relations-catalogue`](../../folio/meqou-geometry-and-mass/climax-volume-mass/vertex-algebra-relations-catalogue.md) | owner question 3 |  | "every observable is a combination of 6 torus-knot words" |
| [`embeddability-closure`](../../folio/meqou-geometry-and-mass/brings-surface/embeddability-closure.md) | settled, text to follow | 2865 | a true statement; the title "under knot-particle generation" goes |
| [`generation-completeness`](../../folio/meqou-geometry-and-mass/brings-surface/generation-completeness.md) | settled, text to follow | 2865 | true for all knots; "generation scheme" goes |
| [`intro-sm-26-parameters`](../../folio/meqou-foundations/introduction/intro-sm-26-parameters.md) | settled, text to follow | 2866 | "T(2,9) strong-binding knot" |
| [`step-geometric`](../../folio/meqou-foundations/models-of-qous/step-geometric.md) | settled, text to follow | 2865 | "the mass of every knot on one fixed surface": name the assumption, and say braid |
| [`archimedean-condition-genus-completeness-genus-ideal-characterisation-intro`](../../folio/meqou-geometry-and-mass/brings-surface/archimedean-condition-genus-completeness-genus-ideal-characterisation-intro.md) | agrees already |  | mathematics |
| [`archimedean-preamble`](../../folio/meqou-geometry-and-mass/brings-surface/archimedean-preamble.md) | agrees already |  | mathematics |
| [`cohomological-embedding`](../../folio/meqou-geometry-and-mass/brings-surface/cohomological-embedding.md) | agrees already | 2865 | restated as a theorem on surfaces |
| [`cohomological-embedding-chebyshev-genus-intro`](../../folio/meqou-geometry-and-mass/brings-surface/cohomological-embedding-chebyshev-genus-intro.md) | agrees already |  | the match is called a reading on its page |
| [`cohomological-embedding-hodge`](../../folio/meqou-geometry-and-mass/brings-surface/cohomological-embedding-hodge.md) | agrees already |  | says "a reading, not a theorem" |
| [`cohomological-embedding-table2-data`](../../folio/meqou-geometry-and-mass/brings-surface/cohomological-embedding-table2-data.md) | agrees already |  | table of that reading |
| [`fivefold-symmetry-table2-data`](../../folio/meqou-geometry-and-mass/brings-surface/fivefold-symmetry-table2-data.md) | agrees already |  | counts the six knots |
| [`generation-completeness-proof`](../../folio/meqou-geometry-and-mass/brings-surface/generation-completeness-proof.md) | agrees already |  | mathematics |
| [`genus-filtration-ideal-derivation`](../../folio/meqou-geometry-and-mass/brings-surface/genus-filtration-ideal-derivation.md) | agrees already |  | mathematics |
| [`step-algebraic`](../../folio/meqou-foundations/models-of-qous/step-algebraic.md) | agrees already |  | names knot groups only as a topic |
| [`torus-knot-generators`](../../folio/meqou-geometry-and-mass/brings-surface/torus-knot-generators.md) | agrees already | 2865 | the theorem of the ruling |

### Standard model, empirics and appendices

| Page | Verdict | Ruling | What it says, or what is left |
|---|---|---|---|
| [`fermion-boson-knot-link-table-data`](../../folio/meqou-standard-model/knots-particles-confinement/fermion-boson-knot-link-table-data.md) | owner question 2 |  | the columns Fermion and Boson |
| [`fermion-boson-weight`](../../folio/meqou-standard-model/knots-particles-confinement/fermion-boson-weight.md) | owner question 2 | 1495 | the conjecture itself |
| [`knot-periodic-table-sim`](../../folio/meqou-annexes/appendix-knot-periodic-table/knot-periodic-table-sim.md) | owner question 2 |  | "fermions are knots, bosons are links" for all T(2,n) entries |
| [`knot-operator-selection-multichannel`](../../folio/meqou-empirics/predicted-spectra/knot-operator-selection-multichannel.md) | owner question 3 |  | blocks labelled by six torus knots |
| [`rj-inner-product-interpretation`](../../folio/meqou-empirics/predicted-spectra/rj-inner-product-interpretation.md) | owner question 3 |  | weights on two torus knots |
| [`spectral-decomposition-qvalue-interpretation`](../../folio/meqou-empirics/predicted-spectra/spectral-decomposition-qvalue-interpretation.md) | owner question 3 |  | "every irrep is recoverable from the torus knots" |
| [`spectral-decomposition-qvalue-table1-data`](../../folio/meqou-empirics/predicted-spectra/spectral-decomposition-qvalue-table1-data.md) | owner question 3 |  | table of the six knots |
| [`spectral-qvalue-shell-rules-intro`](../../folio/meqou-empirics/predicted-spectra/spectral-qvalue-shell-rules-intro.md) | owner question 3 |  | opens that section |
| [`borromean-nucleon-pair-skein-flavor-intro`](../../folio/meqou-standard-model/mass-theory/borromean-nucleon-pair-skein-flavor-intro.md) | settled, text to follow | 2865, 752 | points to that table as "the torus-knot particle spectrum" |
| [`borromean-quark`](../../folio/meqou-standard-model/mass-theory/borromean-quark.md) | settled, text to follow | 2865, 752 | same name |
| [`borromean-quark-table-data`](../../folio/meqou-standard-model/mass-theory/borromean-quark-table-data.md) | settled, text to follow | 2865, 752 | the title goes; the two-strand leptons are already marked as a second model |
| [`archimedean-hartree-crystal-alpha-em-categorical-intro`](../../folio/meqou-empirics/predicted-spectra/archimedean-hartree-crystal-alpha-em-categorical-intro.md) | settled, text to follow | 2866 | "force-carrier knots" becomes "the two torus knots of genus 4" |
| [`calibration-inputs`](../../folio/meqou-standard-model/mass-theory/calibration-inputs.md) | settled, text to follow | 2865 | "the dictionary is determined by χ = −6, no choice" goes |
| [`e-hartree-categorical-derivation`](../../folio/meqou-empirics/predicted-spectra/e-hartree-categorical-derivation.md) | settled, text to follow | 2866 | same words |
| [`e-hartree-categorical-derivation-table6-data`](../../folio/meqou-empirics/predicted-spectra/e-hartree-categorical-derivation-table6-data.md) | settled, text to follow | 2866 | same words |
| [`electroweak-higgs-torus-link-triplet-table2-data`](../../folio/meqou-standard-model/knots-particles-confinement/electroweak-higgs-torus-link-triplet-table2-data.md) | settled, text to follow | 2869 | row U2, "matter = knots, force = links": the premise the owner dropped |
| [`em-coupling-chern-simons`](../../folio/meqou-empirics/predicted-spectra/em-coupling-chern-simons.md) | settled, text to follow | 2866 | same words |
| [`em-coupling-projection-discussion`](../../folio/meqou-empirics/predicted-spectra/em-coupling-projection-discussion.md) | settled, text to follow | 2866 | assumption named; the words "force-carrier" remain once |
| [`force-carrier-bring-uniqueness`](../../folio/meqou-standard-model/knots-particles-confinement/force-carrier-bring-uniqueness.md) | settled, text to follow | 2866 | keep the classification; "form the force-carrier sector of any QOU" goes |
| [`force-carrier-bring-uniqueness-proof`](../../folio/meqou-standard-model/knots-particles-confinement/force-carrier-bring-uniqueness-proof.md) | settled, text to follow | 2866 | same words |
| [`force-knot-identification`](../../folio/meqou-standard-model/knots-particles-confinement/force-knot-identification.md) | settled, text to follow | 2866, 1559 | only the part on electromagnetism stays |
| [`higgs-t28`](../../folio/meqou-empirics/observations/higgs-t28.md) | settled, text to follow | 1495, 2869 | name the conjecture when it calls even links bosons |
| [`intro-spectral-sequence-chirality-confinement`](../../folio/meqou-standard-model/mass-habiro-plancherel/intro-spectral-sequence-chirality-confinement.md) | settled, text to follow | 2866 | "each force-carrying torus knot" |
| [`intro-stable-nucleus-torus-knots`](../../folio/meqou-empirics/predicted-spectra/intro-stable-nucleus-torus-knots.md) | settled, text to follow | 2866 | "force-carrier knots" in the last sentence |
| [`knot-particle-dictionary`](../../folio/meqou-standard-model/knots-particles-confinement/knot-particle-dictionary.md) | settled, text to follow | 2865, 1559 | particles are words in the strands V, W, L |
| [`knot-periodic-table`](../../folio/meqou-annexes/appendix-knot-periodic-table/knot-periodic-table.md) | settled, text to follow | 2865 | "the particle spectrum is complete" goes: the list of torus knots is not the source. The boson sentence waits for question 2 |
| [`lepton-number-categorical-properties`](../../folio/meqou-empirics/predicted-spectra/lepton-number-categorical-properties.md) | settled, text to follow | 2865, 752 | "torus knots exhaust the fermion spectrum" goes; the trefoil electron stays as backup |
| [`lepton-tower-witness`](../../folio/meqou-empirics/predicted-spectra/lepton-tower-witness.md) | settled, text to follow | 2865, 752 | same sentence |
| [`linking-relations-table`](../../folio/meqou-empirics/predicted-spectra/linking-relations-table.md) | settled, text to follow | 2865 | "construct every particle from the seven generators" goes |
| [`outro-predicted-spectra`](../../folio/meqou-empirics/predicted-spectra/outro-predicted-spectra.md) | settled, text to follow | 2866 | "genus-4 torus-knot force carriers" |
| [`photon-ir-zero-mode-bring-mechanism`](../../folio/meqou-empirics/predicted-spectra/photon-ir-zero-mode-bring-mechanism.md) | settled, text to follow | 2866 | "carries the force-carrier pair" |
| [`predicted-spectra`](../../folio/meqou-empirics/predicted-spectra/predicted-spectra.ts) | settled, text to follow | 2565, 2865 | section title "Stable nucleus and torus knots": a nucleus closes to a link, one unknot per strand |
| [`archimedean-functor-uniqueness-context`](../../folio/meqou-standard-model/mass-archimedean-realisation/archimedean-functor-uniqueness-context.md) | settled or retired, page leaves | 2865 | "the spectrum consists entirely of knots" |
| [`binding-alpha-shift-extension`](../../folio/meqou-standard-model/mass-habiro-plancherel/binding-alpha-shift-extension.md) | settled or retired, page leaves |  | retired route, says so |
| [`binding-alpha-shift-extension-context`](../../folio/meqou-standard-model/mass-habiro-plancherel/binding-alpha-shift-extension-context.md) | settled or retired, page leaves |  | retired route, says so |
| [`fine-structure-data`](../../folio/meqou-empirics/observations/fine-structure-data.md) | settled or retired, page leaves | 2866 | the labels "strong" and "weak" on T(2,9) and T(3,5) go |
| [`frobenius-norm-collapse-magic-shell-resolvent-intro`](../../folio/meqou-standard-model/mass-habiro-plancherel/frobenius-norm-collapse-magic-shell-resolvent-intro.md) | settled or retired, page leaves |  | section opening |
| [`knot-particle-generation`](../../folio/meqou-standard-model/knots-particles-confinement/knot-particle-generation.md) | settled or retired, page leaves | 2863, 2865 | the cutoff m + n ≤ N(χ) is still there |
| [`knot-particle-generation-table-data`](../../folio/meqou-standard-model/knots-particles-confinement/knot-particle-generation-table-data.md) | settled or retired, page leaves | 1559 | T(3,4) and T(3,5) still carry force names |
| [`lepton-bring-surface-h3-3channel`](../../folio/meqou-standard-model/mass-archimedean-realisation/lepton-bring-surface-h3-3channel.md) | settled or retired, page leaves | 752 | two-strand backup |
| [`magic-A-binding-formula`](../../folio/meqou-standard-model/mass-habiro-plancherel/magic-A-binding-formula.md) | settled or retired, page leaves |  | retired route, says so |
| [`magic-A-binding-formula-context`](../../folio/meqou-standard-model/mass-habiro-plancherel/magic-A-binding-formula-context.md) | settled or retired, page leaves |  | goes with it |
| [`mass-from-generators`](../../folio/meqou-standard-model/mass-archimedean-realisation/mass-from-generators.md) | settled or retired, page leaves | 2865 | "seven basic generators" as an input |
| [`nucleon-nf-observability`](../../folio/meqou-standard-model/nuclear-interactions/nucleon-nf-observability.md) | settled or retired, page leaves |  | rests on an older rule |
| [`pion-mass-hyperbolic-threshold`](../../folio/meqou-standard-model/knots-particles-confinement/pion-mass-hyperbolic-threshold.md) | settled or retired, page leaves |  | no source claim of its own |
| [`skein-particle-generation-intro`](../../folio/meqou-standard-model/knots-particles-confinement/skein-particle-generation-intro.md) | settled or retired, page leaves | 2865 | half of its section leaves |
| [`spectral-decomposition-qvalue`](../../folio/meqou-standard-model/mass-archimedean-realisation/spectral-decomposition-qvalue.md) | settled or retired, page leaves |  | product over the six knots |
| [`symmetry-preserving-leptons`](../../folio/meqou-standard-model/nuclear-interactions/symmetry-preserving-leptons.md) | settled or retired, page leaves | 752 | two-strand backup |
| [`torus-knot-generators-interpretation`](../../folio/meqou-standard-model/knots-particles-confinement/torus-knot-generators-interpretation.md) | settled or retired, page leaves | 861 | backup family, so labelled |
| [`torus-knot-prime-powers`](../../folio/meqou-standard-model/knots-particles-confinement/torus-knot-prime-powers.md) | settled or retired, page leaves | 2865, 1559 | strong, weak and colour names on torus knots |
| [`unmapped-torus-knots`](../../folio/meqou-standard-model/knots-particles-confinement/unmapped-torus-knots.md) | settled or retired, page leaves | 2865, 1559 | "assigns identities to five of the seven" |
| [`alpha-em-shift-multiplicative-chain-proof`](../../folio/meqou-empirics/predicted-spectra/alpha-em-shift-multiplicative-chain-proof.md) | agrees already | 2866 | assumption named |
| [`beta-decay-skein`](../../folio/meqou-standard-model/particles-defined/beta-decay-skein.md) | agrees already | 2869 | T(3,5) named as an assumption |
| [`categorical-meson`](../../folio/meqou-standard-model/particles-defined/categorical-meson.md) | agrees already | 2565 | the Hopf link is a pure-braid closure |
| [`hydrogen-knot-structure`](../../folio/meqou-empirics/observations/hydrogen-knot-structure.md) | agrees already | 2868 | already reworded |
| [`three-generations-even-ladder`](../../folio/meqou-standard-model/knots-particles-confinement/three-generations-even-ladder.md) | agrees already |  | conditional, and says so |
| [`torus-genus-index-reading`](../../folio/meqou-annexes/appendix-standard-model/torus-genus-index-reading.md) | agrees already | 2866, 18 | says it is a reading and that the choice is open |
| [`two-component-seifert-orbital-and-spin-stats`](../../folio/meqou-standard-model/knots-particles-confinement/two-component-seifert-orbital-and-spin-stats.md) | agrees already | 2853 | counts spin-1/2 strands; the model for question 2 |
| [`winding-eigenforms-proof`](../../folio/meqou-standard-model/knots-particles-confinement/winding-eigenforms-proof.md) | agrees already | 1495 | a theorem on T(2,n) |

## 5. Errors found

1. `knot-factor-amphicheiral-comparison`: the two-dimensional character of the figure-eight word is given as −1. It is (1+h²)² − 2, which is −1 only at q = 1. The weight 1/4 is wrong for the same reason (proved).
2. `knot-factor-spectral-summary`: the value 1 − h² is called derived. It is not the factor of the figure-eight word: at q = 1 the factor is 5/8 and 1 − h² is 1 (proved). `knot-factor-borromean-composite` already calls this value a hypothesis.
3. `embeddability-closure-spectral-filter`: it says that states of genus 5 and more vanish "because the fibre functor τ cannot evaluate them". The Markov trace evaluates every braid. Example: σ₀¹¹ closes to T(2,11), of genus 5, and at q = 1 its trace is z = 1/2, because σ₀² = 1 there.
4. The same page says that only knots of genus at most 4 contribute to the physical states. Taken for whole nuclei this would remove every nucleus with five or more nucleons. The closure of the canonical word of A nucleons is a connected sum of A hyperbolic two-component links ([chain decomposition](../../folio/meqou-standard-model/mass-archimedean-realisation/canonical-closure-nucleon-chain.md)). A connected spanning surface of genus 0 for such a link is an annulus, and then the link is not hyperbolic, so each piece has genus at least 1. Genus adds under connected sum, so the closure has genus at least A. (Classical and cited; that the pieces are hyperbolic is read from the link tables, as on the page on the torus chain.)

## 6. Questions for the owner

General rule first. Each has a default; nothing changes before the answer.

**Question 1. Must everything in the model have genus at most 4?** Four pages say so, as a filter on states. Ruling 2865 made "a knot of the model lies on Bring's surface" an assumption. Error 4 shows that it cannot hold for whole nuclei.
- **A (recommended, default): the filter goes.** The bound stays a theorem about surfaces. For: no contradiction with nuclei, one assumption less. Against: the sentence "no dark particles of genus 5" goes too.
- B: keep it for single particles only, as a named assumption. For: keeps the link to Bring's surface. Against: nothing uses it, and an open strand has no genus.
- C: keep it as it is. Against: removes carbon.

**Question 2. What makes a particle a fermion?** Three pages use "knot = fermion, link = boson". The electron σ₀σ₁σ₀ closes to a link. Counting strands does not work either: the photon class has three strands.
- **A (recommended, default): an odd number of spin-1/2 strands.** The knot/link rule stays only as a theorem about two-strand closures. For: `two-component-seifert-orbital-and-spin-stats` already uses it, and its list comes out right: electron 3 such strands, nucleon 3 or 9, meson 6, photon 0. Against: these counts are assigned by the model, not derived.
- B: non-zero winding of the closed braid (ruling of 2026-12-07, row 611). For: computed from the braid. Against: every braid on three strands has non-zero winding, so the photon would be a fermion.
- C: leave it open, and say so on the three pages.

**Question 3. What labels the blocks of the algebra?** Seven pages label them by the six torus knots. For five or more strands there are more than six blocks, so six labels cannot be enough.
- **A (recommended, default): Young diagrams, the standard labels.** A braid is then a way to detect a block. For: a theorem, and it works for every number of strands. Against: the picture "one knot per shell" goes. Three of the seven pages stand beside a formula that leaves the book anyway.
- B: keep the knots as names for two and three strands only. Against: a choice without a reason.

**Question 4. Names.** "Braid factor" for a(β) and "central factor" for κ?
- **A (recommended, default): yes, with the texts of section 3.**
- B: "mirror factor" for a(β), the rest as in A.
- C: keep "knot factor", and add one sentence that it depends on the braid.

## 7. Literature

- Markov's theorem: two braids have isotopic closures exactly when Markov moves join them (Birman 1974; Kassel and Turaev 2008, chapter 2). Hence a function of the braid is a link invariant only if these moves leave it unchanged. The Markov trace is, after rescaling (Jones 1987). The projection onto the centre does not commute with adding a strand, which is why the factor fails.
- Genus is additive under connected sum (Schubert 1949 for knots; Gabai 1983 for links and their spanning surfaces).
- Blocks of the Hecke algebra are labelled by partitions when it is semisimple (Hoefsmit 1974; Geck and Pfeiffer 2000).
- These references are from memory and the corpus; no new search was run for this note.

## 8. Checks

- Lean compiled directly, one job; 16 strangler ratchets clean against `main`.
- Not done: the witnesses of the "knot factor" pages were not run again; no page text was changed, so no number moves.
