# Where "knot" should say "braid": a sorted list (2027-01-02)

Research only. No page, label, file name or register changes here. Every change waits for an owner card.

**Question.** Owner, 2027-01-02, verbatim: *"inicial conditions are not knots... it is an ensamble of strands i think...  we dont know the the (inverese?) limit alawys exists...  and that if it did it was of clsoed strands/links/knots."* (10:05:38Z) and *"some knots languate is old leftover... needs to be braids"* (10:06:02Z).

**Result.**

- **Mostly words (class a): 574 sentences on 349 pages.** The mathematics there is already a braid, a braid word or a Hecke element. Each page must still be opened before it changes: the sentences were judged in their context, not with their proofs.
- **The mathematics uses a closed knot (class b): 276 sentences on 151 pages.** The clearest group is the initial conditions: 17 pages, where new words are not enough: the definition itself must change.
- **Truly about knots and links (class c): 1,768 sentences on 778 pages.** These stay.
- **Follows the titles: 372 sentences on 178 pages.** They only repeat a chapter title or are generated indices.

A page can hold sentences of several classes. The full list, one line per sentence, is [`hits.tsv`](2027-01-02-knot-wording/hits.tsv).

## 1. How the list was made, and what was not read

A script took every sentence, title, caption and description in `folio/` that shows the reader the word *knot* (also *knots*, *knotted*, *knotting*), after removing labels and link targets: 2,990 sentences, 3,425 uses.

| How a line was judged (column `basis`) | Lines |
|---|---|
| `context`: I read the sentence with the text around it | 1,678 |
| `rule`: sorted by the knot-theory term it names (trefoil, hyperbolic, Seifert, Jones, …) | 1,312 |

For the `rule` lines I read a random sample of 55; all 55 were rightly in class c.

**Corrected after an independent read (same day).** The reader found that some class-a sentences use a property of the closed knot, such as its volume, genus, type or mirror image, and that class c held old usage. I then went through every class-a sentence that names such a property (204), and every class-c sentence with a phrase such as "knot operation", "knot factor" or "knot–particle". 89 sentences left class a (56 to b, 33 to c) and 26 left class c (19 to a, 7 to b).

**Not read:**

- Whole pages, except fewer than a hundred behind the groups below. A sentence can look like class a and have a proof that needs the closure: each batch must open its pages.
- The Lean docstrings and the `authorNotes` fields (824 block files that have `authorNotes` also contain "knot").
- The texts inside the SVG figures. The simulators were searched, not run.
- The knot-theory sentences of the surreals annex that also name a particle.
- Sentences that say *link* or *unknot* without *knot*. I searched them by pattern and read 49 that seem to call a particle a link: most name the closure correctly. They are not in the list or the counts.

## 2. Class a: mostly words

| Group | Sentences | Pages | New words |
|---|---|---|---|
| a1 a particle is called a knot | 227 | 150 | *braid*, *braid word*; "whose closure is the knot …" where the knot is meant; the "constituent knots" of a hadron become *strands* |
| a2 knot–particle dictionary | 51 | 38 | *braid–particle dictionary* |
| a3 knot operator | 98 | 76 | *braid operator* (it is a Hecke element or a block of the Hecke algebra) |
| a4 knot factor | 50 | 30 | *braid factor*, see below |
| a5 interface knot, pair knot, confined knot | 34 | 25 | *interface crossing*, *strand pair*, *confined braid* |
| a6 knot eigenbasis, coordinates, index | 51 | 23 | *braid eigenbasis*, *braid coordinates*, *braid index set* |
| a7 atoms and nuclei as knots | 27 | 19 | *atom word*, *nuclear word* (ruling of 2026-12-15) |
| a8 knot gas and pressure | 36 | 23 | *gas of braids*; the proofs use only a finite set of states |

The groups were assigned by pattern, so a few lines sit in a neighbouring group.

**"Knot factor" is wrong, not only old.** [`knot-factor-spectral-derivation.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/knot-factor-spectral-derivation.md) defines it for "a knot with braid representative β". The value depends on the braid. Exact values at q = 2, z = q³/(q²+1) = 8/5, with the mirror that inverts each letter and keeps the order, on three strands:

| Braid | Closure | Factor |
|---|---|---|
| σ₁σ₂ | unknot | 19/25 |
| σ₁σ₂⁻¹ | unknot | 61/40 |
| σ₁³σ₂ | trefoil | 19/25 |
| σ₁³σ₂⁻¹ | trefoil | 44201/3200 |

So one knot has several factors, and the unknot and the trefoil can share one. [`chirality-self-pairing-values.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/chirality-self-pairing-values.md) already proves this for the pairing without the projection to the centre. The identity on the page is a statement about a braid and stays true. Status: proved in Lean over every commutative ring with q invertible, see [the follow-up note](2027-01-02-braid-factor-and-torus-pages.md). Script: [`knot_factor_check.py`](2027-01-02-knot-wording/knot_factor_check.py).

### The ten most visible cases

| # | Page | Before | After |
|---|---|---|---|
| 1 | [`intro-particles-as-knots.md`](../../folio/meqou-foundations/introduction/intro-particles-as-knots.md) | Particles are modelled as knots and links in this setting. | Particles are modelled as braids in this setting, except the photon, which is a blend of four braids; closing a braid gives a knot or a link. (Later on the page, "It is not a knot but a blend" becomes "It is not a single braid but a blend".) |
| 2 | [`intro-particles-as-knots.ts`](../../folio/meqou-foundations/introduction/intro-particles-as-knots.ts), title | State space and knots | State space and braids |
| 3 | [`intro-opening.md`](../../folio/meqou-foundations/introduction/intro-opening.md) | introduces the parameter $q$, the knot dictionary, and the pipeline | introduces the parameter $q$, the braid dictionary, and the pipeline |
| 4 | [`knot-particle-dictionary.ts`](../../folio/meqou-standard-model/knots-particles-confinement/knot-particle-dictionary.ts), title | Knot–particle dictionary | Braid–particle dictionary |
| 5 | [`particle-knot-catalogue.md`](../../folio/meqou-standard-model/particles-defined/particle-knot-catalogue.md) | Each particle of this volume is a knot, a link or (for the photon) a Hecke element | Each particle of this volume is a braid word or (for the photon) a Hecke element; the table also names the knot or link that closes the word |
| 6 | [`building-block-knots.md`](../../folio/meqou-empirics/observations/building-block-knots.md) | Every particle is built from knots and links embeddable on Bring's surface. | Every particle except the photon is built from braid words. This page lists their closures, which are knots and links. |
| 7 | [`knot-periodic-table.md`](../../folio/meqou-annexes/appendix-knot-periodic-table/knot-periodic-table.md) | Every neutral atom is a composite knot configuration built from protons, neutrons, and electrons | Every neutral atom is an atom word built from protons, neutrons, and electrons |
| 8 | [`hyperbolic-volumes-prose.md`](../../folio/meqou-empirics/predicted-spectra/hyperbolic-volumes-prose.md) | The framework identifies every particle with a knot or link $K$ | The framework identifies every particle except the photon with a braid word, and $K$ is the closure of that word |
| 9 | [`hadron.ts`](../../folio/meqou-standard-model/particles-defined/hadron.ts), title | Hadron (stable knot composite) | Hadron (pure braid with a non-split closure) |
| 10 | [`hadron-algebra-intro.md`](../../folio/meqou-standard-model/knots-particles-confinement/hadron-algebra-intro.md) | a set of prime knots joined by a linking braid whose crossing energy is negative | a pure braid word whose closure is non-split; it is crossing-stable when its crossing energy is negative |

Cases 6, 9 and 10 also correct a statement:

- Case 6 drops "embeddable on Bring's surface". The ruling of 2027-01-01 calls that an assumption.
- Cases 1, 6 and 8 set the photon apart: it is the conjugacy class of a four-term Hecke element (ruling of 2026-12-15).
- Case 9: the definition does not ask for stability. The tag `stable` in the same file goes too.
- Case 10: the definition has unknotted strands, not prime knots, and asks for a negative energy only for *crossing-stable*.

## 3. Class b: the mathematics uses a closed knot

### b1. Initial conditions: 38 sentences, 17 pages

| Page | What breaks for open strands |
|---|---|
| [`localized-knot.md`](../../folio/meqou-foundations/lifting-and-descent/localized-knot.md) | $K$ is a circle in the 3-sphere up to deformation. An open strand with free ends can always be pulled straight, so it has no type. With $n$ strands and fixed ends the class is an element of the braid group $B_n$: that is the natural replacement. |
| [`localized-knot-remark.md`](../../folio/meqou-foundations/lifting-and-descent/localized-knot-remark.md) | The "knot sheaf" is a set of knot types at each place. It needs a set of braids, which also depends on the number of strands. |
| [`bundle-initial-conditions.md`](../../folio/meqou-foundations/measurement-observation/bundle-initial-conditions.md) and its remark | A sum of separate knots, one per point. Strands of one ensemble may cross each other, and then the state is one braid on all strands, not a sum. The sum covers only the case without crossings. |
| [`bundle-isotopy-equivalence.md`](../../folio/meqou-foundations/measurement-observation/bundle-isotopy-equivalence.md), [`bundle-category.md`](../../folio/meqou-foundations/measurement-observation/bundle-category.md) | Two states are equal when their closed knots deform into each other, point by point. For strands: equality in $B_n$, and a permutation of points must carry the strands with it. |
| [`torsion-knot-flow.md`](../../folio/meqou-foundations/measurement-observation/torsion-knot-flow.md) | The turning rate uses the crossing number $c(K)$, and the force uses the Alexander polynomial $\Delta_q(K)$. Both belong to a closed knot. A braid has its writhe, its shortest word length and its Burau matrix. Which one replaces them is a new choice. |
| [`big-bang-state.md`](../../folio/meqou-geometry-and-mass/mechanics-of-the-aether/big-bang-state.md) | The condition itself does not use $K$. It only inherits the definition above. |

Even with closed knots the flow says little about a hadron: each of its strands is an unknot, with $c = 0$, so the turning rate is 0.

The owner's sentence also gives the place of the old definition: closed strands, links or knots are what the ensemble would tend to *if* the limit exists. So "localized knot" could stay as that conditional limit. Session `session_01EucfRoDDZKZe7AcLxLm1US` writes the new definition; this note gives no text for it. That text is now on draft #22812 (open strands; the closed case beside it), together with the pages that depend on it and one change in `knot-particle-dictionary`. Those pages are left to #22812.

### b2 to b7

| Group | Sentences | Pages | What breaks |
|---|---|---|---|
| b2 crossing number: [`jet-planck-particle-spectrum.md`](../../folio/meqou-standard-model/information-theory/jet-planck-particle-spectrum.md), [`phase-transition-boundary.md`](../../folio/meqou-standard-model/information-theory/phase-transition-boundary.md) | 10 | 3 | The order in which particles appear is the crossing number of a closed knot. Word length gives another order: the electron word has 3 letters, its closure 2 crossings. |
| b3 torus-knot list as the source of the particles; "a fermion is a knot, a boson is a link" | 86 | 51 | Both need the closure. The ruling of 2027-01-01 says the list is not the source. The component rule holds for two strands only: the electron word closes to two components ([`fermion-boson-weight.md`](../../folio/meqou-standard-model/knots-particles-confinement/fermion-boson-weight.md)). |
| b4 force-carrier torus knots | 30 | 19 | "Genus 4" is a property of the closed knot. The fine-structure page already names it an assumption (N76). |
| b5 torus knots as a basis for decay energies: [`spectral-decomposition-qvalue.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/spectral-decomposition-qvalue.md) | 29 | 10 | The product runs over knots that fit on the surface. Without closure there is no genus, so no list. |
| b6 other: [`reidemeister-mass-invariance.md`](../../folio/meqou-standard-model/mass-theory/reidemeister-mass-invariance.md), [`neutrino-knot.md`](../../folio/meqou-standard-model/particles-defined/neutrino-knot.md), [`hadron-fibre-embedding.md`](../../folio/meqou-standard-model/knots-particles-confinement/hadron-fibre-embedding.md) | 24 | 9 | See below. |
| b7 volume, genus, knot type or mirror image of the closure, used for a particle: [`higgs-field.md`](../../folio/meqou-standard-model/particles-defined/higgs-field.md), [`topological-mass-trefoil.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/topological-mass-trefoil.md), [`quantum-volume-interpretation.md`](../../folio/meqou-geometry-and-mass/fluid-dynamics/quantum-volume-interpretation.md) | 59 | 48 | Changing the word alone would make the sentence false. Say "the closure of the word", or keep the knot. |

- **Reidemeister page:** the first move (removing a curl) changes a braid's strand number. The claim needs the closure, or a mass read from the trace with its framing correction.
- **Neutrino:** one strand with a full twist is well defined when open. Only "is the unknot" needs the closure.
- **Hadron in a fibre:** it asks to keep the volume of each constituent. Those are unknots, so the condition is empty.

**Not broken:** [`hadron.md`](../../folio/meqou-standard-model/particles-defined/hadron.md) and the trace mass. Both start from the word and then close it. "Non-split" needs the closure, and the ruling of 2026-12-27 keeps it.

## 4. Class c: stays

Cited knot theory, torus-knot theorems, the figure-eight and 5₂ results, hyperbolic volume, Seifert genus, coloured Jones, Chern–Simons, real vortex knots, the bibliography, and the history of Kelvin and Tait. Some of these sentences are theorems or proofs about closures on pages whose reading is class b.

## 5. Titles, labels, file names, Lean names, simulators

Default: keep labels, file names and Lean names.

| What | Count | Cost of changing |
|---|---|---|
| Sentences that repeat a chapter title | 175 on 171 pages | One title change touches them all. |
| Lines in generated indices | 197 in 7 files | Follow by themselves. |
| Labels with "knot" | 263 | `def:electron-knot` alone is used in 68 files, `rem:knot-particle-dictionary` in 44. |
| Files with "knot" in their own name | 249 `.md`, 253 `.ts`, 156 `.lean` | Links, attestations and graph nodes move with them. |
| Lean declarations with "knot" in the name | 340 | Each use must be rebuilt. |

The ruling of 2026-12-15 on "atom word" did rename labels, files and Lean names. That was one family.

**Simulators with leftover text:**

- `quantum_brings_surface.html` runs the knot flow of b1. Its table of closed knots makes the electron a trefoil and the muon a figure-eight, both superseded.
- `knot_periodic_table.html` says "each nucleon is a spin-½ knot".
- `knot_atom_diagrams.html` has the title "Knot Diagrams of Light Atoms".
- `beta_decay_halflife.html` says "Knot operator".
- `q_double_slit.html` says "knot carrier".
- `knot_exceptional_divisor.html` still has the title "A knot in the exceptional divisor". The ruling of 2027-01-01 changed that title for the figure.

## 6. Errors found on the way

These are wrong today, apart from the wording question:

1. [`hydrogen-knot-structure.md`](../../folio/meqou-empirics/observations/hydrogen-knot-structure.md) gives the electron as the trefoil. [`electron-knot.md`](../../folio/meqou-standard-model/particles-defined/electron-knot.md) closes to the Hopf link.
2. [`knot-particle-generation-interpretation.md`](../../folio/meqou-standard-model/knots-particles-confinement/knot-particle-generation-interpretation.md) says "figure-eight knot 4₁ (muon)". The muon word is σ₀⁴σ₁⁻¹.
3. [`knot-particle-generation.md`](../../folio/meqou-standard-model/knots-particles-confinement/knot-particle-generation.md) still has the cutoff "m + n ≤ N(χ)", dropped by the ruling of 2027-01-01, and still says the spectrum is generated from torus knots.
4. [`nuclear-spin-parity.md`](../../folio/meqou-standard-model/knots-particles-confinement/nuclear-spin-parity.md) says a nucleon "is a single-component knot". The Borromean closure has three components. The page uses this sentence as its reason for spin ½, so it needs another one: three strands of spin ½, an odd number.

## 7. Suggested order of work

1. The four errors of section 6.
2. The ten cases of section 2, then the rest of a1, a2, a7 and a8.
3. The initial conditions (b1), with the session that writes the definition.
4. One decision each for the names *knot operator* (a3) and *knot factor* (a4).
5. b2 to b7, page by page: each is a question of content, not of words.

Pages that leave the book and the flavour pages belong to other sessions and should be taken out of each batch first.

- The plans for pages that leave are in draft #22647, page by page. Pages already moved are in #22744, #22772 and #22789.
- The list still contains planned pages that have not moved yet. 23 of its lines, 3 of them class a, are in `speculative-open-problems`, outside the main volumes.

## 8. Literature and earlier rulings

- **A braid is strings with fixed ends, up to deformation:** Artin 1925, 1947 (`artin1925`, `artin1947`). Classical.
- **Every link is the closure of a braid:** Alexander 1923 (`alexander1923`). Classical. **Two braids have the same closure exactly when conjugation and adding or removing an end strand connect them:** Markov 1936 (`markov1936`). So a braid carries more than its knot, and "particle = knot" loses data.
- These are textbook facts recalled from the bibliography entries; I did not open the papers again or search for new literature.
- **Rulings** ([`owner-rulings.md`](../coordination/owner-rulings.md)): 2026-12-15 atom word; 2026-12-27 a hadron is the closure of a pure braid; 2026-12-29 ∅ is the empty strand; 2027-01-01 the torus-knot list is not the source of the particles.
