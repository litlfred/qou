# Measurement and Observation: new opening texts, without particles

Proposal for the owner's card. Nothing is changed in the book yet. Owner, by card, 2027-01-01: *"Volume 0, intro fixed first"*.

This is the theory of observation. The comparison with experiment stays in Volume 3.

## In short

- **33 blocks move to Volume 0, 4 stay in Volume 2, 1 goes to Volume 3.** The list is at the end.
- **Nine texts change,** each shown below, before and after. In the last three only one sentence, or part of one, goes.
- **No definition, statement or proof changes its meaning. No label changes.** Three citations go, two of them unused.
- The wording was checked by a second reader on 2027-01-01.

## For the owner to decide

1. **The uncertainty theorem.** *Recommended: it moves too.* It is pure algebra: its first part holds over any commutative ring and for any gap, and the later parts use an ordered ring. Its text, proof and Lean file use nothing from Volume 2. The only tie is one citation (`rem:observation-intent-energy`), which would go. The texts below are for this choice. If it stays in Volume 2, use the other wording in [the last section](#if-the-uncertainty-theorem-stays-in-volume-2).
2. **The title of the second section.** Now: *Intention and the Energetic Cost of Observation*. The remark on intention stays in Volume 2. *Recommended:* **The Cost of Observation**.

## The texts

"Before" is the text on main, with most links left out. The links in "After" are the ones for the new place. #21687 carries the move.

### 1. Chapter introduction (`measurement-observation-intro`)

The first paragraph stays. In the second:

**Before**

> The chapter does not derive decoherence, the Born rule or the von Neumann measurement model. Its proved content is narrower and concrete: an observation that sorts two strands pays the fixed :refterm[Hecke]{#meqou-annexes:hecke-algebra} eigenvalue gap $q + q^{-1}$ per crossing in the colour fibre ([sorting energy](#prop:sorting-color-energy)), and an observation run over a finite window of discrete steps has an error that splits into a dynamical switching residual, which smoothing removes, and a Berry holonomy floor, which it cannot ([the observational uncertainty split](#meqou-standard-model:thm:adiabatic-boundary-observational-uncertainty)). The remaining blocks are definitions and physical readings that set up these two results.

**After**

> The chapter does not derive decoherence, the Born rule or the von Neumann measurement model. Its main results are narrower and concrete:
>
> 1. A :refterm[Hecke]{#meqou-annexes:hecke-algebra} generator splits a pair of strands into two eigenspaces, with eigenvalue gap $q + q^{-1}$. Sorting a permutation needs as many crossings as it has inversions, so with this gap as the cost of a crossing the total cost is fixed ([sorting energy](#prop:sorting-color-energy)).
> 2. An observation run over a finite window of discrete steps has an error that splits in two: a dynamical switching residual, which smoothing reduces, and a Berry holonomy floor, which it cannot ([the observational uncertainty split](#thm:adiabatic-boundary-observational-uncertainty)).
> 3. The curvature of a face is its holonomy minus one ([twisted face](#prop:twisted-plaquette-curvature)), and the phase difference of two paths with the same ends does not depend on the gauge ([two paths](#prop:double-slit-aharonov-bohm)).
> 4. No assignment of fixed values $\pm 1$ can reproduce the products that the quantum operators give ([three-party and contextuality laws](#thm:ghz-peres-mermin-and-su2-braid)).
> 5. Every observable on finite clusters has exactly one expansion into cell terms ([cell expansion](#thm:cell-expansion-exhaustive)). For an observable that adds over separate parts, only connected clusters contribute ([separable observables](#thm:cell-expansion-connected)).
>
> The remaining blocks are definitions, readings and steps toward these results.

*Why "reduces" and not "removes": the theorem itself says that smoothing helps only up to a limit set by the number of steps.*

### 2. The thread of the chapter (`measurement-observation-chapter-thread`)

**Before**

> ... so the argument has two stages.
>
> The first section builds the carrier. Starting from the Borromean reading of quarks and baryons, it defines a bundle initial condition: a finite formal sum of hadrons and photons pinned to base points of $\mathbb{P}(V)$, ...
>
> The second section prices that insertion and gives the carrier its dynamics. A sorting step moves a pair of strands from the antisymmetric to the symmetric eigenspace of a Hecke generator, so its cost is the eigenvalue gap; this is the sorting-energy proposition. ...

**After**

> ... so the argument has two stages. A third section then asks when a list of contributions to an observable is complete.
>
> [The first section](#sec:bundle-observation) builds the carrier. Starting from [localized knots](#def:localized-knot), it defines a :refterm[bundle initial condition]{#bundle-initial-conditions}: a formal sum of knots pinned to base points of $\mathbb{P}(V)$, ...
>
> [The second section](#sec:observation-intention) prices that insertion and gives the carrier its dynamics. A sorting step is read as the passage of a pair of strands from the antisymmetric to the symmetric eigenspace of a Hecke generator, and its cost is the eigenvalue gap; [the sorting-energy proposition](#prop:sorting-color-energy) finds the two eigenspaces and counts the steps. ...

In the last sentence, "The chapter closes with" becomes "The section closes with". The rest stays.

### 3. Introduction of the first section (`bundle-observation-intro`)

**Before**

> This section uses *Particles*.
>
> The knot-particle dictionary assigns a particle to each knot composite but says nothing about where those composites sit or how an observation reaches them. This section supplies that carrier, as the setting the next section's energy computation needs.
>
> The physical starting point is the Borromean picture: quarks are unknots Borromean-linked in the three-sphere of the Reeb bundle over an exceptional divisor of Bring's surface, and proton and neutron differ by crossing orientation, not by knot type. A state of such composites over the brane is fixed by a bundle initial condition, the central definition of the section: a formal sum of hadrons and photons at base points of $\mathbb{P}(V)$. The accompanying remark explains why these data are position-only, with momentum left free.
>
> That freedom is what the open-map remark uses. Since a bundle initial condition does not fix horizontal transport, an observation can insert a crossing whose type the existing braid does not force, one crossing per discrete step. The section contains a definition and physical readings; the proved cost of such a crossing is in the next section.

**After**

> A [localized knot](#def:localized-knot) is a knot type together with a point of $\mathbb{P}(V)$. One such knot says nothing about how several of them sit together or how an observation reaches them. This section supplies that carrier, as the setting the next section's energy computation needs.
>
> A state of several localized knots over the :refterm[brane]{#meqou-annexes:brane} is fixed by a :refterm[bundle initial condition]{#bundle-initial-conditions}, the central definition of the section: a formal sum of knots at base points of $\mathbb{P}(V)$. The accompanying remark explains why these data are position-only, with momentum left free. Volume 2 takes the knots to be those of particles ([knots and particles](#meqou-standard-model:rem:knot-particle-dictionary)).
>
> That freedom is what [the open-map remark](#rem:observation-braid) uses. Since a bundle initial condition does not fix horizontal transport, an observation can insert a crossing whose type the existing braid does not force, one crossing per discrete step. The section ends with the phase of two paths, the curvature of a twisted face, and the three-party and contextuality laws. The cost of an inserted crossing is in [the next section](#sec:observation-intention).

This also removes the old sentence that proton and neutron "differ by crossing orientation".

### 4. Introduction of the second section (`observation-intention-intro`)

The first line, "This section uses *Knots, Particles, and Confinement*", goes. The quotation from Descartes, the paragraph after it and the last paragraph stay. In between:

**Before**

> The first remarks read an observation as an intentional act: sorting lowers classical disorder at a quantum cost, and the braid word of the universe interleaves crossings from the autonomous flow with crossings injected by observers. The cost is then made exact. The sorting-energy proposition proves that a sorting step, a transition from the antisymmetric eigenspace $\bigwedge^2(V)$ of a Hecke generator (eigenvalue $-q^{-1}$) to the symmetric eigenspace $\mathrm{Sym}^2(V)$ (eigenvalue $q$), deposits the gap $q + q^{-1}$ in the colour fibre; a table checks the count across the permutations of three strands.

**After**

> The first remark says that the braid is not fixed in advance: the braid word of the universe interleaves crossings from the autonomous flow with crossings injected by observers. The cost of a crossing is then made exact. A sorting step is read as a transition from the antisymmetric eigenspace $\bigwedge^2(V)$ of a :refterm[Hecke]{#meqou-annexes:hecke-algebra} generator (eigenvalue $-q^{-1}$) to the symmetric eigenspace $\mathrm{Sym}^2(V)$ (eigenvalue $q$), and its cost is the gap $q + q^{-1}$. [The sorting-energy proposition](#prop:sorting-color-energy) proves that these are the two eigenspaces and counts the steps; a table checks the count across the permutations of three strands.

### 5. Introduction of the third section (`cell-expansion-intro`)

**Before**

> Every observable in this book is computed by adding up contributions of small groups of constituents: bonds and faces in a nucleus, components of a link in a hadron, loops in a coupling. Such a sum is only trustworthy if nothing is missing from it. Without a check, a missing contribution shows up only afterwards, as a residual against measurement that has to be explained.

**After**

> Many observables in this book are computed by adding up contributions of small groups of constituents: bonds and faces of a lattice, components of a link, loops of a network. Such a sum is only trustworthy if nothing is missing from it. Without a check, a missing contribution shows up only afterwards, as a difference from experiment that has to be explained.

### 6. Closing text (`outro-measurement-observation`)

**Before**

> Quarks reside in a Borromean configuration. Bundle initial conditions fix the observable's pre-state, the observation braid sorts colour by energy, and the bundle-category-level isotopy equivalence pins the measurement classes. Together, these constitute the bundle-structure picture, identifying observation as a categorical torsion-knot flow on the state bundle $\mathcal{S}$.

**After**

> :refterm[Bundle initial conditions]{#bundle-initial-conditions} fix the observable's pre-state, the observation braid sorts colour by energy, and the bundle-category-level isotopy equivalence pins the measurement classes. Together, these constitute the bundle-structure picture: a state bundle $\mathcal{S}$ on which the torsion-driven knot flow acts between observations.

*Why the end changes: the chapter itself keeps the two apart. The flow runs by itself; observations are put in from outside.*

### 7. Remark on position-only data (`bundle-initial-conditions-remark`)

**This sentence goes:**

> The photon identity $\mathbf{1}_{B_4}$ is knot-trivial under Markov closure yet carries four internal polarisation/chirality components on the exceptional divisor.

It gives the old photon. Since 2026-12-15 the photon is a class of elements on three strands. The same old photon stands in four more files: `recursive-atom-atlas-registry` (two places), `higgs-t28`, `knot-formula-table-table2-data`, `jet-horizon-remark`.

### 8. The phase of two paths (`def:double-slit-q-phase`)

**Before**

> ... broadens the single-slit diffraction envelope by $q^2$ for controlled comparison with relativistic $600\;\mathrm{eV}$ electron interferometry \cite{bach2013}. At $q = 1$, ...

**After**

> ... broadens the single-slit diffraction envelope by $q^2$. At $q = 1$, ...

Nothing is lost: the comparison with this experiment is already in Volume 3 (`double-slit-massive-pattern`).

### 9. The sorting energy (`def:sorting-color-energy-gap`)

**This sentence goes to Volume 2,** to the end of the remark on the cost of observation (`rem:observation-intent-energy`), because $q_0$ is a calibrated value:

> At $q = q_0$, $\Delta E = 2.011$ action units per crossing.

There it reads: "At $q = q_0$, the [sorting energy](#meqou-foundations:def:sorting-color-energy-gap) is $\Delta E = 2.011$ action units per crossing."

## Citations that go

| Block | Citation | Why |
|---|---|---|
| `thm:adiabatic-boundary-observational-uncertainty` | `rem:observation-intent-energy` | not used in text, proof or Lean |
| `thm:ghz-peres-mermin-and-su2-braid` | `prop:crystal-photon-collision-invariant` | not used in text, proof or Lean |
| `def:double-slit-q-phase` | the paper `bach2013` | its sentence goes |

## Lean files: comments, and one split

- The file of `def:bundle-initial-conditions` speaks of "hadrons and photons" in its header and has a section "Hadron decomposition". These comments are reworded to "knots" and "knots at one point". No code changes.
- The Lean file of the Greenberger–Horne–Zeilinger theorem also holds the records of two experiments. The theorem does not use them. They go, with the two small theorems that use them, to a file of their own, next to the comparison remark. The theorem on the page and its proof do not change.

**Two things to know, no change proposed.** The page allows a bundle initial condition to be an infinite sum; its Lean file takes a finite list with at least one knot. And the flow and the category of bundles later in the chapter use finite sums only.

## What moves and what stays

**To Volume 0 (33 blocks)**

| Section | Blocks |
|---|---|
| State-bundle initial conditions and projective observation (12) | the three opening texts; `def:bundle-initial-conditions` and its remark; `rem:observation-braid`; `def:double-slit-q-phase`; `prop:curved-hodge-dirac-square`; `prop:twisted-plaquette-curvature`; `prop:double-slit-aharonov-bohm`; `thm:ghz-peres-mermin-and-su2-braid` and its proof |
| The Cost of Observation (13) | opening text; `rem:observation-braid-not-predetermined`; `def:sorting-color-energy-gap`; `prop:sorting-color-energy` with its table and proof; `def:bundle-isotopy-equivalence` and its remark; `def:torsion-knot-flow` and its remark; `rem:bundle-category`; `thm:adiabatic-boundary-observational-uncertainty` and its proof |
| The cell expansion of an observable (8) | opening text; `def:cell-term`; `thm:cell-expansion-exhaustive` and its proof; `thm:cell-expansion-connected` and its proof; `rem:cell-expansion-catalogue`; closing text |

Of these, #21687 already has 29. New are the two theorems with their proofs.

**Stay in Volume 2 (4):** `rem:quarks-borromean-picture`; `rem:observation-intent-energy`; `prop:crystal-photon-collision-invariant` and its proof.

**To Volume 3 (1):** `rem:ghz-peres-mermin-and-su2-braid-comparison`, which compares with experiments.

Two small mentions stay as examples: "for nucleons on a lattice" in the definition of a cell term, and "one number per nucleus" in the remark on finding cell terms.

## If the uncertainty theorem stays in Volume 2

Then 31 blocks move and 6 stay, and three places differ:

1. *Chapter introduction:* item 2 goes. After the list: "The error of an observation that lasts a finite time is treated in Volume 2 ([uncertainty split](#meqou-standard-model:thm:adiabatic-boundary-observational-uncertainty))."
2. *Thread:* the last sentence becomes the same sentence.
3. *Second section:* the part from "The section ends with its main theorem" goes. In Volume 2 it stands before the theorem and begins: "The observational uncertainty split takes the sorting gap as the gap scalar of an observation run over $N$ discrete steps and proves that ...".
