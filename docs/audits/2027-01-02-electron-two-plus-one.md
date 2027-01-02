# The electron as two lepton strands and one antilepton strand: what it touches

2027-01-02. Working note, bean `qou-vwl3`. Owner card answer of 2027-01-02, relayed by swarm manager #2, verbatim option *"Yes, one sentence (Recommended)"* for `def:beta-decay-skein`, with the assumption that the nucleon strands keep their
charge. The card adds: "Other electron pages must then be checked against it." This note is that check. None of the pages listed is changed. All arguments here are by hand.

## 1. What the reading forces

Call the three strands `a, b, c`. Two are lepton strands of hypercharge `y`, one is an antilepton strand of hypercharge `-y`. The total is `y`, as for one lepton strand.

- **The antilepton strand of the electron is the middle one.** The word `σ₀σ₁σ₀` exchanges the first and the third strand and keeps the second. A closed word, or a word that takes a state back to itself, needs the same label below and above. So the first and the third
  strand are alike, and the odd one is the second.
- **For the muon word `σ₀⁴σ₁⁻¹` and the tau word `σ₀⁶σ₁⁻¹`** the last two strands are exchanged, so the odd one is the first.
- **The oriented link changes its sign.** In these words the odd strand is a whole component of the closure. If its orientation is reversed, as for an antistrand, the linking number changes sign: `+1` becomes `-1` for the electron, `+2` becomes `-2` for the muon, `+3` becomes `-3` for the tau. The writhe of the
  electron word changes from `3` to `1 - 2 = -1`.
- **What does not change.** The part `V` of a strand is its own dual. Everything computed on `V` alone, such as the image in `H₃(q)`, the trace masses and the crossing count, is computed with three strands `V` and stays as it is, if `V* = V` is used and the word is drawn as on the pages.
  Only data that see the orientation or the hypercharge are affected.

So the conflict is between two ways to read the same word: as an oriented link, or as a word on `V` with a separate hypercharge. It is not a conflict of numbers.

## 2. Pages that conflict if strands are oriented

| Page | What it says | Conflict |
|---|---|---|
| `def:electron-knot` | closure is the positive Hopf link, linking number `+1` | sign of the linking number. The page does not say that the three strands are alike |
| `def:positron-knot` | the electron's word on the dual strands; mirror picture with writhe `-3`, linking number `-1` | writhe and linking number of the mirror picture. "Every strand is dualised" still fits: one lepton and two antilepton strands |
| `rem:lepton-word-gauge-ledger` | the generation is the linking number `1, 2, 3`; `w = 2 lk + s` | sign: the generation would be the absolute value |
| `lepton-ladder-details`, `sm-params-lepton-masses` | positive `T(2,2g)`, the generation is the linking number | the same |
| `three-strand-lepton-and-baryon-words-scope` | "Read lepton number as the sign of the writhe" | the sign turns round, since the electron's writhe would be `-1`. It is a trial rule there, and `lepton-number-categorical-properties` already refutes it |
| `def:annular-particle-label`, `rem:lepton-boson-strand-label` | the electron winds three times round the axis, weight `3` | **real**: with one strand reversed the winding is `1`, and the class is not in the ring of the `A_m` with positive winding only |
| `time-reversal-energy-barrier` | the oriented closure is the positive Hopf link and turns into the negative one | the signs exchange; the argument needs only that the two differ |
| `electron-braid-closure-figure`, `pair-creation-energy`, `hydrogen-knot-structure-table1-data`, `physics-names-knot-operations-table-data`, `knot-periodic-table` | "positive Hopf link" | sign, wording only |
| `prop:linking-does-not-fix-charge` | item 1 gives the leptons the linking sums `2, 2, 4` | signs: `-2, -2, -4`. The page also uses other muon and tau words than `def:lepton` |
| `rem:chirality-trefoil-electron-positron` | writhe `+3`/`-3` and linking number `+1`/`-1` tell the electron from the positron | the linking signs exchange and the writhes become `-1`/`+1`; they still differ |
| `def:lepton`, `tau-candidates-braid-closure-figure` | the linking number equals the generation | absolute value |
| `lepton-number-categorical-properties`, `fundamental-particles-intro`, `electron-knot-example`, `intro-gg-hadron-highlights`, `metallic-character-knot-interpretation`, `hydrogen-partition-function` | "positive Hopf link" | sign, wording only |
| `hydrogen-orbitals`, `hydrogen-shell-writhe` | ground state has writhe `3`, shells counted by writhe | with orientations the writhe is `-1`; the count of crossings stays `3` |

## 3. Pages to read again, no conflict seen

- `charge-average-details` and the pages on the fine-structure constant average over the electron's own three strands. If the average weights the strands by their hypercharge, one of them enters with the opposite sign. If it uses only `H₃`, nothing changes.
- `electron-immortality` says that the electron has a single degree of freedom and no flavour partition to rearrange. Two kinds of lepton strand are an inner partition, so its argument must be read again.
- `np-bound-electron-linking` compares the three-strand electron with the two-strand one by a Markov trace. That is a statement on `V` and stays.
- `antiquark-channel-ledger`, `lepton-number-additive`, `lepton-number-categorical`: they count the electron as one lepton. The signed count `2 - 1 = 1` agrees.
- `def:fixed-strand-q-ilp` labels a lepton strand by `V` alone and gives no hypercharge. The sentence on beta decay supplies it.

**Not checked one by one:** about 350 blocks use the electron word or link to its definition. They were searched for the words writhe, linking number, orientation, Hopf link, winding and lepton number; the tables hold what this search found.

## 4. The word with three equal strands

If all three strands had hypercharge `y`, the electron and the antineutrino together would carry `3y - y = 2y`. With the nucleon unchanged this is not zero, and two inactive pairs cannot supply it. So in beta decay the three strands cannot be alike under the stated assumption. The choice left is
whether the word is read as an oriented link (section 2 applies) or as a word on `V` with separate hypercharges (then no row of section 2 is a conflict, and the pages only need to say that writhe and winding are
taken on `V`).

**Decided 2027-01-02.** Owner card answer, relayed by swarm manager #2, verbatim option *"On V, charge kept apart (Recommended)"*. `def:electron-knot` now says so, and seven pages link to it where they count linking, writhe or winding. So no row of section 2 is a conflict. Still open, for the
owner:

- **`rem:beta-decay-skein-separation` puts the electron on one strand, strand 4,** and `def:beta-decay-skein` gives it three. Both hold if the fourth strand is the lepton strand whose partner is the antineutrino. With the antineutrino leaving read as a neutrino coming in, this strand is a neutrino before and an
  electron after, as that page assumes. The electron's other two strands are then the second pair. Proposal, not applied. Before: "Put the nucleon on strands $1$ to $3$ and the electron on strand $4$." After: "Put the nucleon on strands $1$ to $3$ and, on strand $4$, the one of the electron's three strands whose
  partner is the antineutrino; the electron's other two strands are the second pair and take no part in this coupling." That they take no part is a choice. They are joined to strand 4 by the electron's own word,
  which this coupling does not contain.
- **`prop:linking-does-not-fix-charge` uses `σ₁²σ₂⁻¹` for the muon and `σ₁⁴σ₂⁻¹` for the tau.** `def:lepton` has `σ₀⁴σ₁⁻¹` and `σ₀⁶σ₁⁻¹`. With those words the linking sums are `2, 4, 6` in place of `2, 2, 4`. The conclusion, that charge is not a function of the linking sum, rests on item 2 and not on item 1. The Lean
  defines `muon` and `tau` as the page's words, so a change of the words changes these two definitions, `lepton_linkSums` and the first clause of the theorem together with the page.

## 5. Does an observation cost anything if it only conjugates?

Decided 2027-01-02. Owner card answer, relayed by swarm manager #2, verbatim option *"Only the shift of q costs (Recommended)"*. The page is corrected along the lines below.

- **Crossing energy gives the conjugation no cost.** `def:crossing-energy` is defined for braids and does not change under conjugation by braids. The result of an observation is in general not a braid, so it has no crossing energy at all. The conjugation changes no trace.
- **The book already has a cost elsewhere.** An observation has two data, the direction `w` and the shift `δq` of the parameter. `observation-energy` computes the cost from the shift alone: "The first-order shift is the observation cost", that is `δq · ∂S/∂q`.
- **What uses the "injected crossing"?** No block cites `rem:observation-intent-energy`. The sorting energy `q + 1/q` is the gap between two channels. Its page says that no element of the algebra of one crossing moves a pair between them, so sorting is not a conjugation by such an element either.
  The uncertainty theorem takes this gap as a given number.

So a consistent text needs no new number. The proposal was:

Before: "Every observation costs at least one crossing's worth of $\hbar_q$." After: "An observation that shifts $q$ by $\delta q > 0$ costs, to first order, the shift of the action ([observation energy](#meqou-foundations:prop:observation-energy))."

Before: "The crossing energy of the injected crossing is the energetic cost of the observation." After: "The conjugation changes no trace. Crossing energy is defined for braids only and assigns it no cost; the cost comes from the shift $\delta q$."
