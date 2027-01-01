# Measurement and Observation: new opening texts, without particles

Proposal for the owner's card. Nothing is changed in the book yet. Owner, by card, 2027-01-01: *"Volume 0, intro fixed first"*.

The chapter is the theory of observation. It is not the comparison with experiment, which stays in Volume 3.

## In short

- The definition of a *bundle initial condition* names no particle. It speaks only of a localized knot, which is defined in Volume 0. **It can move as it is.** Only the texts around it spoke of hadrons and photons.
- Seven texts change: three introductions, the chapter thread, the cell-expansion introduction, the closing text, and one remark.
- No definition, statement, proof, number or label changes.

## Three things to know first

1. **The old opening says the chapter proves two things. One of them stays in Volume 2**, because it uses the crossing energy: the observational uncertainty split. The new opening lists what the chapter proves once it is in Volume 0.
2. **"Finite".** The old thread calls a bundle initial condition a *finite* sum. The definition allows an infinite one. The new text says "formal sum".
3. **The photon.** The remark on position-only data calls the photon "the identity $\mathbf{1}_{B_4}$". The photon is now a class of elements on three strands (owner, 2026-12-15). The new remark leaves that sentence out. Five other places still have the old photon; they are listed at the end.

## 1. Chapter introduction (`measurement-observation-intro`)

**Before**

> This chapter treats measurement as an operation inside the state bundle rather than a postulate added from outside. The familiar picture is an observer who projects a quantum state and reads off one definite outcome. In the QOU framework the projection is carried by the fibre functor $\tau : \mathbf{C} \to \mathrm{Vect}_{\mathbb{C}}$, which extracts a complex vector space from the categorical state, and an observation acts on the braid that the state bundle carries over the brane.
>
> The chapter does not derive decoherence, the Born rule or the von Neumann measurement model. Its proved content is narrower and concrete: an observation that sorts two strands pays the fixed Hecke eigenvalue gap $q + q^{-1}$ per crossing in the colour fibre (sorting energy), and an observation run over a finite window of discrete steps has an error that splits into a dynamical switching residual, which smoothing removes, and a Berry holonomy floor, which it cannot (the observational uncertainty split). The remaining blocks are definitions and physical readings that set up these two results.

**After**

> This chapter treats an observation as an operation inside the state bundle rather than a postulate added from outside. The familiar picture is an observer who projects a quantum state and reads off one definite outcome. Here the projection is carried by the fibre functor $\tau : \mathbf{C} \to \mathrm{Vect}_{\mathbb{C}}$, which extracts a complex vector space from the categorical state, and an [observation](#def:observation) acts on the braid that the state bundle carries over the brane.
>
> The chapter does not derive decoherence, the Born rule or the von Neumann measurement model. What it proves is narrower:
>
> 1. An observation that sorts two strands pays the fixed eigenvalue gap $q + q^{-1}$ of a Hecke generator for each crossing ([sorting energy](#prop:sorting-color-energy)).
> 2. The phase difference of two paths with the same ends does not depend on the gauge ([two paths](#prop:double-slit-aharonov-bohm)), and the curvature of a face is its holonomy minus one ([twisted face](#prop:twisted-plaquette-curvature)).
> 3. Every observable defined on all finite clusters has exactly one expansion into cell terms ([cell expansion](#thm:cell-expansion-exhaustive)).
>
> The other blocks are definitions and physical readings that prepare these results. The error of an observation that lasts a finite time needs the energy of a crossing, so it is treated in Volume 2 ([uncertainty split](#meqou-standard-model:thm:adiabatic-boundary-observational-uncertainty)).

If the theorem on the Greenberger–Horne–Zeilinger and Peres–Mermin laws moves too (see *One new theorem* below), a fourth item is added:

> 4. No assignment of fixed values can reproduce the products that the quantum operators give ([three-party and contextuality laws](#thm:ghz-peres-mermin-and-su2-braid)).

## 2. The thread of the chapter (`measurement-observation-chapter-thread`)

**Before**, second paragraph

> The first section builds the carrier. Starting from the Borromean reading of quarks and baryons, it defines a bundle initial condition: a finite formal sum of hadrons and photons pinned to base points of $\mathbb{P}(V)$, which records positions and leaves horizontal transport free. Because transport is not fixed by these data, an observation can act as an open map that inserts crossings the initial data do not determine (observation as an open map).

**After**

> The first section builds the carrier. Starting from [localized knots](#def:localized-knot), it defines a bundle initial condition: a formal sum of knots pinned to base points of $\mathbb{P}(V)$, which records positions and leaves horizontal transport free. Because transport is not fixed by these data, an observation can act as an open map that inserts crossings the initial data do not determine ([observation as an open map](#rem:observation-braid)).

**Before**, end of the third paragraph

> The chapter closes with the observational uncertainty split, which uses the eigenvalue gap of the sorting proposition as the gap scalar of a finite-window observation and proves, over general rings, that endpoint smoothing cancels the dynamical error up to a finite-tick saturation while a non-vanishing Berry holonomy floor remains.

**After**

> [The third section](#sec:cell-expansion) asks when a list of contributions to an observable is complete, and answers it with a unique expansion into cell terms. The sorting gap is used again in Volume 2, where the error of an observation that lasts a finite time is split into two parts ([uncertainty split](#meqou-standard-model:thm:adiabatic-boundary-observational-uncertainty)).

The first paragraph says "the argument has two stages"; it becomes "the argument has two stages, and a third section on completeness follows". The rest stays word for word.

## 3. Introduction of the first section (`bundle-observation-intro`)

**Before**

> This section uses *Particles*.
>
> The knot-particle dictionary assigns a particle to each knot composite but says nothing about where those composites sit or how an observation reaches them. This section supplies that carrier, as the setting the next section's energy computation needs.
>
> The physical starting point is the Borromean picture: quarks are unknots Borromean-linked in the three-sphere of the Reeb bundle over an exceptional divisor of Bring's surface, and proton and neutron differ by crossing orientation, not by knot type. A state of such composites over the brane is fixed by a bundle initial condition, the central definition of the section: a formal sum of hadrons and photons at base points of $\mathbb{P}(V)$. The accompanying remark explains why these data are position-only, with momentum left free.

**After**

> A localized knot is a knot type together with a point of $\mathbb{P}(V)$. One such knot says nothing about how several of them sit together or how an observation reaches them. This section supplies that carrier, as the setting the next section's energy computation needs.
>
> A state of several localized knots over the brane is fixed by a bundle initial condition, the central definition of the section: a formal sum of knots at base points of $\mathbb{P}(V)$. The accompanying remark explains why these data are position-only, with momentum left free. Volume 2 takes the knots to be those of particles ([knots and particles](#meqou-standard-model:rem:knot-particle-dictionary)).

The last paragraph, on the open-map remark, stays word for word up to its last sentence. That sentence now reads:

> The section ends with the curvature of a twisted face and the phase difference of two paths; the cost of an inserted crossing is in [the next section](#sec:observation-intention).

Its old form, "The section contains a definition and physical readings", was no longer true: the section already has proved propositions.

## 4. Introduction of the second section (`observation-intention-intro`)

**Before**, first line, and the start of the third paragraph

> This section uses *Knots, Particles, and Confinement*.
>
> The first remarks read an observation as an intentional act: sorting lowers classical disorder at a quantum cost, and the braid word of the universe interleaves crossings from the autonomous flow with crossings injected by observers.

**After** (the first line goes, because the blocks that needed that chapter stay in Volume 2)

> The first remark reads an observation as an intentional act: the braid word of the universe interleaves crossings from the autonomous flow with crossings injected by observers.

**Before**, end

> The section ends with its main theorem, the observational uncertainty split. It takes the sorting gap as the gap scalar of an observation run over $N$ discrete steps and proves that smoothing the switching boundaries cancels the dynamical error up to a sharp finite-tick saturation, while a Berry holonomy floor from non-commuting probe directions stays strictly positive.

**After**: this part is removed here. It goes, word for word, in front of the theorem in Volume 2. The quotation from Descartes and the rest stay.

## 5. Introduction of the third section (`cell-expansion-intro`)

**Before**, first paragraph

> Every observable in this book is computed by adding up contributions of small groups of constituents: bonds and faces in a nucleus, components of a link in a hadron, loops in a coupling. Such a sum is only trustworthy if nothing is missing from it. Without a check, a missing contribution shows up only afterwards, as a residual against measurement that has to be explained.

**After**

> Many observables in this book are computed by adding up contributions of small groups of constituents: bonds and faces of a lattice, components of a link, loops of a network. Such a sum is only trustworthy if nothing is missing from it. Without a check, a missing contribution shows up only afterwards, as a difference from experiment that has to be explained.

The second paragraph stays.

## 6. Closing text (`outro-measurement-observation`)

**Before**

> Quarks reside in a Borromean configuration. Bundle initial conditions fix the observable's pre-state, the observation braid sorts colour by energy, and the bundle-category-level isotopy equivalence pins the measurement classes. Together, these constitute the bundle-structure picture, identifying observation as a categorical torsion-knot flow on the state bundle $\mathcal{S}$.

**After**: the first sentence is removed. The rest stays word for word.

## 7. Remark on position-only data (`bundle-initial-conditions-remark`)

**Before**, second sentence

> The photon identity $\mathbf{1}_{B_4}$ is knot-trivial under Markov closure yet carries four internal polarisation/chirality components on the exceptional divisor.

**After**: this sentence is removed, for the reason in point 3 above. The rest stays word for word.

## One new theorem

The theorem on the Greenberger–Horne–Zeilinger and Peres–Mermin laws and on the $\mathrm{SU}(2)$ braid gate (`thm:ghz-peres-mermin-and-su2-braid`) was added to the chapter after request #21682 was written. It names no particle. It lists one result on photons (`prop:crystal-photon-collision-invariant`) among its sources, but neither its text, its proof nor its Lean file mentions it. Once that citation is dropped, the theorem can go to Volume 0. Its comparison table gives results of experiments, so that one remark belongs to the comparison with experiment.

Two small mentions stay, because they are examples and not assumptions: "for nucleons on a lattice" in the definition of a cell term, and "one number per nucleus" in the remark on finding cell terms.

## Places with the old photon $\mathbf{1}_{B_4}$

Besides the remark above: `recursive-atom-atlas-registry` (two places), `higgs-t28`, `knot-formula-table-table2-data`, `jet-horizon-remark`.
