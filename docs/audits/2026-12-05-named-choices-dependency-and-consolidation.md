# Named choices: dependency map, consolidation, derivability (2026-12-05)

Owner, 2026-12-05: *"Can we combine the named choices so that they are the same, show that they are dependent on each other? Can we consolidate to the last named choices. Can we derive the rules so we don't need the named choice?"*

Register read: [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md) on `main` `bc2301c08`: 29 active (N1 to N42), 13 retired. Scripts and Lean: [`dependency_map.py`](../../computations/probes/named-choices/dependency_map.py), [`NamedChoiceReductions.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NamedChoiceReductions.lean) (lean-direct exit 0, no `sorry`, axioms `propext`, `Quot.sound`, `Classical.choice`). No register, content or number changes in this PR. Labels: Derived, Reading (an argument, not a proof), Negative, Open.

## 0. Literature first

The corpus holds the sources behind the SM-side choices: Georgi–Glashow 1974 (`5̄ ⊕ 10`, `10 = Λ²5`), Baez–Huerta 2010 (`baez-huerta2010`: `Λ^even ℂ⁵` is the 16 of Spin(10)), Etingof–Ostrik and Bichon (fibre functors on `Rep U_q(sl₂)`, used for rank two). None of them treats the braid-word choices (N1 to N5, N8, N26) or the mass-tower principles (N17 to N25); those have no outside source to cite. The "pure-braid constituent principle" (one strand per constituent, shortest pure braid with prescribed pairwise linking) is the corpus's own candidate ([closure candidates, 2026-12-04](2026-12-04-named-choices-closure-candidates.md)); its owner card is open in the outside swarm, so this note does not decide it.

## 1. The graph says less than it seems

The register's "Rests on" column means *stated in terms of*. It is context, not implication. A choice that rests on another is still an independent assumption unless a separate argument derives it. So the graph cannot reduce the count by itself; only merging equal content or deriving can.

Measured by `dependency_map.py` (integers only):

| Quantity | Value |
|---|---|
| Active choices | 29 |
| With no "Rests on" (roots) | 11: N1, N8, N12, N13, N15, N17, N18, N20, N28, N29, N34 |
| Nothing rests on them (leaves) | 13: N11, N12, N15, N17, N20, N24, N25, N28, N31, N33, N37, N40, N42 |
| Most downstream | N1 (12), N2 (11), N29 (11), N3 (10), N8 (10), N9 (9), N34 (7, counting the N30 edge below) |
| Most direct dependents | N9 (5), N34 (4 with N30), N1 (3) |

One edge is missing from the register column: N30 reads the colour singlet `Λ³W ≅ 1`, so it rests on N34 as well as N13 (strangler audit §4). The older statistic (N1, N2, N3, N8, N29 most dependents) still holds, and N9 and N34 join them.

## 2. Which pairs are the same, or one a special case of another

| Pair or group | Relation | Evidence | Label |
|---|---|---|---|
| N41 into N37 | one binary choice (done, 2026-12-05) | complementation negates every charge | Derived |
| N38 | forced given N8, N35, N37 (done) | `slot_forced` | Derived |
| **N4** (nucleon quark typing) | **follows from N9, N37, N42** | In thirds an up strand has charge 2 and a down strand −1, so a three-strand baryon has charge `2nu − nd`. Charge `+1` forces `uud`, charge `0` forces `udd`. `proton_typing`, `neutron_typing`, `baryon_charge_values`. The charges are conditional on class `HyperchargeInputs` (no instance). The names proton and neutron mean the charge-`+1` and charge-`0` baryons; no measured value enters. Scope: the multiset of weights, not which strand of the Borromean word is the down one | Derived given N9, N37, N42 |
| N1, N2 | same rule: the four-term word is neutral term by term; the weights `±q^{±1}h` follow from both together | register "Derived" table | Reading (merge by content) |
| N35, N36 | same module: Fermi antisymmetry on matter pairs is what turns `5 = W ⊕ V` into the exterior algebra; N36 is already narrowed to "every pair uses that channel" | strangler audit §6; `prop:hecke-sign-channel-is-fermi` | Reading (merge by content) |
| N12, N15 | both are inputs of one conjecture, `conj:electroweak-higgs-torus-link-triplet`, which lists four unfixed choices | register rows | Reading (one Conditional row) |
| N37 | a convention, not a theory choice: reversing the sign of the hypercharge keeps every input and reverses every charge, so the two sign choices give isomorphic theories with the names electron and positron exchanged | `QuarkHyperchargeFromDeterminant`, `BraidChiralityBlindToHyperchargeSign` | Reading (reclassify) |
| N17 | the logarithm is forced | PR #11733 waits on the owner tap "Reword N17" | Derived (pending tap) |
| N24, given N18 | half derived: if mass is additive under split union and the unknot absorbs itself, the unknot has mass 0, so an unsubtracted slot form is excluded. `unknot_mass_zero`. The overall sign of the subtracted form is not decided by N18 | Lean | Derived (subtraction); sign stays in N24 |
| N3, N5, N8, N26 | one proposed rule, the pure-braid constituent principle: `n = 1` gives the unknot (N8), `n = 2` with `lk = g` gives `T(2,2g)` (N5), `n = 3` with pairwise `lk = 0` gives the Borromean word (N3), `lk = ±1` gives the Hopf meson (N26) | closure candidates; brute-force table over 3-strand braids | Reading, with two open tensions (what the two constituents of a lepton are; why pairwise `lk = 0` in a baryon). Owner card open elsewhere |
| N32 and the antiparticle clause of N9 | not the same: dual weights (antiparticle) and crossing reversal (time reversal) are independent involutions, and the Borromean word is conjugate to its crossing reversal. N32 is the bridge that reads the antiparticle at `q⁻¹` | `antiparticle.md`, `mass3_mirror` | Negative for a merge |
| N30, N31, N33 | not mergeable: three different readouts (colour factor, annular label, β functional) | blocks | Negative for a merge |
| N33 | a definition of the compared observable, but it moves scored rows; reclassifying it would hide a choice that changes numbers | register | Not proposed |
| N40 | not a choice: the `(3,4)` pair was selected against the measured ratio, which the no-fitting rule does not allow as a derived input | register text | Open (a selection; derive or drop) |

## 3. Consolidation proposal

Merge table (old to new). Nothing is applied until the owner taps.

| Old | New | Tier |
|---|---|---|
| N4 | retired as derived, given N9, N37, N42 | Derived |
| N17 | retired as derived (waits on its own tap) | Derived |
| N1, N2 | P1: neutral four-term word, neutral term by term | merge by content |
| N35, N36 | M1: matter is the Fermi exterior module on `5 = W ⊕ V`; N37 stays as the half | merge by content |
| N12, N15 | E1: one Conditional row on the electroweak conjecture | merge by content |
| N37 | convention (not counted) | reclassify (Option B only) |
| N3, N5, N8, N26 | pure-braid principle | held by the outside owner card; not in this proposal |

Count: 29 active. Option A (rows 1 to 5): **24**. Option B (A plus N37 as convention): **23**. With the pure-braid principle adopted later: 20 or 19.

## 4. Derivability of the remaining independent choices

| Choice | Attempts on record | Verdict |
|---|---|---|
| N29 (root `ζ`, `ζ^Ω = 1`) | nothing upstream picks a root of unity | genuine choice |
| N1, N2 | no route found (strangler §6) | genuine; N3 may follow from N2 by the pure-braid reading |
| N8, N5, N3, N26 | pure-braid principle (above) | candidate derivation, owner card open |
| N13 (centre state Markov) | `z` is derived given rank two; Markov compatibility stays | genuine |
| N12, N15 | none found | genuine |
| N18, N20 | none; N24 subtraction derived here | genuine; N24 sign open |
| N25 (fugacity is the fidelity, not its inverse) | bound `0 < x_k ≤ 1` is proved; the orientation is a naturalness argument | genuine |
| N28 (Palatini identification) | none | genuine |
| N34 (`Λ³W ≅ 1`) | an axiom field, not a choice inside the theory (owner ruling 2026-11-27) | axiom |
| N42 | equivalent to `6 yQ = ±1`, to the level-one `ℤ/6` glue being isotropic, to one neutral lepton; integrality of colour singlets does *not* force it (`integral_singlets_without_neutral_line`, Negative) | genuine; the forms are Readings of one input |
| N11 | superseded wording after the 2026-11-15 γγ rescope; redo waits on #7876 | stale; derive by the γγ rule per nucleus |
| N30, N31, N32, N33 | none; N30 needs "hadrons are colour singlets", and the link to N2 is a conjecture | genuine readouts |
| N40 | selected against the measured ratio | not a derived input |

## 5. Not done

No derivation of N29, N1, N2, N13, N12, N15, N18, N20, N25, N28 or N42 was found, and none was claimed. The pure-braid derivation of N3, N5, N8, N26 is not carried out here. The N4 reduction does not fix which Borromean strand carries the down weight, and its charges rest on `HyperchargeInputs`, which has no instance.

## 6. Applied (owner tap, 2026-12-05 14:30Z: Option B)

The register now has **24** active rows. Applied: N4 retired as derived; N1+N2, N12+N15, N35+N36 each one row; N37 marked a convention and not counted. **N17 is not yet retired**: its derivation is PR #11733, which waits on its own tap, so retiring it here would cite a proof not on `main`. When #11733 lands the count is 23, the figure on the card. IDs are not renumbered; merged IDs keep their names in the combined row.
