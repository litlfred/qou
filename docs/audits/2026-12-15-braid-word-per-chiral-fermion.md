# A braid word per chiral fermion: which Fock states can the half twist carry? (2026-12-15)

Thread "Find a braid word per chiral fermion" (owner, 2026-12-15 12:18Z, verbatim: *"work upstream hypercharge"*, option B of the physics-scope electroweak card). Beans `qou-20sx`, `qou-yw3v`, `qou-u19l`; swarm log `qou-sfms`. Analysis and a probe only; no paper block changes, and any math PR is offered to the owner on a card first.

## Preregistration (written and committed before the probe first runs)

Scope (a): a failed claim constrains this route and excludes nothing else.

### Literature first

- Todorov–Drenska, arXiv 1805.06739v2 (now `library/arxiv-1805.06739v2/`): the explicit hypercharge on the Fock space `ΛC⁵`, eq. (5.3), `Y = (2/3)(a₁*a₁ + a₂*a₂ + a₄*a₄) − a₀*a₀ − a₈*a₈`; `I₃ = ½[a₀*, a₀]` (5.13); every first-generation fermion a wedge product (4.16), for example `e_R⁻ = Σ_j ū_L^j ∧ d_R^j`, a colour-singlet triple wedge.
- Baez–Huerta, arXiv 0904.1556, §3: one generation is `Λ(C²⊕C³)`, hypercharge the generator commuting with `SU(3) × SU(2)` in `SU(5)`.
- Furey, arXiv 1603.04078; Stoica, arXiv 1702.04336: the Fock space and its two halves as input.
- Gresnigt, arXiv 1803.02202; Bilson-Thompson, hep-ph/0503213: helon braids in `B₃` matched to the `Cl(6)` ideals. Closest prior art for a word per fermion; their words carry charge on ribbon twists, not on strand labels.
- Garside (1969); Kassel–Turaev, *Braid Groups* (2008), §1.3: the half twist `Δ_k` induces the reversal permutation `i ↦ k + 1 − i`, and `Δ_k²` is central and pure.

### What main already has (read at `868dba75a`)

- Hypercharge up to scale is fixed by the two volume forms: the abelian charge preserving `Λ⁵(V ⊕ W*) ≅ 𝟙` has line charges `(yV, yW) = (1/2, −1/3)` once one lepton-doublet member is neutral (`QuarkHyperchargeFromDeterminant.lean`, `HyperchargeClassInstances.hyperchargeInputs_unique`).
- A state is a subset `S` of the five lines; the halves `Λ^even`, `Λ^odd` are the two chiralities, complement is the conjugate, which half is called matter is the sign convention N41 (`MatterHalfFromParity.lean`).
- Ruled words: electron `σ₀σ₁σ₀ = Δ₃ ∈ B₃` (Hopf-link closure); neutrino `σ₁^{±1} ∈ B₂` (owner 2026-12-07, framing ±1); photon `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`.
- No-gos: the charge is not a function of the writhe or of the closure; `L` is not Markov invariant (`LeptonNumberBraidLevel.lean`); the `UT(Σ₄)` orientation cannot fix the sign of `Y`.

So `Y` is not the gap. The gap the card names is the *word*: which braid carries which Fock state.

### Setting

A **labelled braid** is a braid `β ∈ B_k` with a label `ℓ(c) ∈ {V, W*}` on each component `c` of its closure; equivalently a labelling of the strands constant on the cycles of the permutation of `β`. Its Fock sector is `Λ^a W* ⊗ Λ^b V` with `a` the number of `W*` strands and `b` the number of `V` strands (`a ≤ 3`, `b ≤ 2`, else the sector is zero).

**Named choice (C-Δ), stated as a choice, not derived:** the word of a `k`-line state is the half twist `Δ_k`, times a generation winding `Δ_k^{2g}`. Reason for this choice and not another: the ruled electron is `Δ₃`, and `Δ_k` is the element whose Hecke image `T_{w₀}` detects the antisymmetric line. The probe tests what this choice can and cannot carry; it does not argue the choice is forced.

### Readout (fixed now)

- `Y(S) = b·yV + a·yW` with `(yV, yW) = (1/2, −1/3)` from main; convention `Q = T₃ + Y`.
- `T₃`: the weights of `Λ^b V`, so `±1/2` when `b = 1` and `0` otherwise.
- chirality: the parity of `k = a + b`.
- colour: `Λ^a W*` (`1, 3̄, 3, 1` for `a = 0..3`).

### Claims

| # | Claim | Expected |
|---|---|---|
| R1 | The 32 subsets with this readout give exactly one generation with `ν_R` and its conjugate: the even half is `{ν̄-type singlet (vacuum), e⁺_L, Q_L, ū_L, L_L, d̄_L}` and the odd half is its conjugate. Group theory only. | holds |
| R2 | A labelling of `Δ_k` exists for the sector `(a, b)` iff `k` odd, or `k` even with `a` and `b` both even (the reversal has one fixed strand iff `k` is odd; every other cycle has two strands). | holds |
| R3 | Consequence: `Δ_k` carries every state of the odd half, and in the even half exactly the weak singlets (`b ∈ {0, 2}`). It carries no weak doublet of the even half (`Q_L`, `L_L`). | holds |
| R4 | The generation winding `Δ_k^{2g}` is pure, so it allows every labelling `Δ_k` allows and changes no `(a, b)`: `Y`, `T₃` and chirality are independent of `g`. | holds |
| R5 | The ruled electron `Δ₃` with all three strands `W*` is the sector `Λ³W* ≅ 𝟙`, `Y = −1`, `T₃ = 0`, odd half: `e_R⁻`, matching Todorov–Drenska (4.16). | holds |
| R6 | The ruled neutrino `σ₁ ∈ B₂` closes to one component, so both strands carry one label: `Y ∈ {2·yV, 2·yW} = {1, −2/3}`, never `0`. Under this readout the ruled neutrino word cannot carry a neutrino. | holds (a conflict to report, not to resolve) |
| R7 | The left-handed electron `e_L` (in `L_L`, `(a, b) = (3, 1)`, `k = 4`) has no `Δ₄` word: `Δ₄` has two two-strand cycles, so `a` and `b` are even. | holds (part of R3) |

### What each outcome means

- All hold: the half twist is a word per chiral fermion for the right-handed states and the left-handed weak singlets; the left-handed weak doublets need a different word, and their failure is exactly the weak-isospin grading (`b` odd in the even half). That is a construction for part of the spectrum and a scoped no-go for `Δ_k` on the rest. The neutrino conflict (R6) goes to the owner.
- R2/R3 fail: the label rule is read wrongly; report.
- R6 fails: the neutrino word fits; report how.

No measured value enters. Exact arithmetic (`fractions.Fraction`, permutations as tuples). The probe fits nothing.

## Results

Probe `computations/probes/braid_word_per_chiral_fermion_probe.py` (exact arithmetic), witness `braid-word-per-chiral-fermion.witness.json`: **all seven claims hold as preregistered** (`allPassed: true`).

| `k` | sectors `(a, b)` the half twist `Δ_k` can carry | states |
|---|---|---|
| 0 | (0,0) | vacuum singlet |
| 1 | (1,0), (0,1) | `d_R`, `L̄_R` doublet |
| 2 | (2,0), (0,2) | `ū_L`, `e⁺_L` |
| 3 | (3,0), (2,1), (1,2) | `e⁻_R`, `Q̄_R` doublet, `u_R` |
| 4 | (2,2) | `d̄_L` |
| 5 | (3,2) | `ν_R` |

Not carried: `(1,1)` (`Q_L`) and `(3,1)` (`L_L`), the two weak doublets of the even half, and nothing else.

### What this gives

1. **A word for 14 of the 16 states of each half, under the named choice C-Δ.** Every right-handed state and every left-handed weak singlet is the half twist on its lines, and `Y`, `T₃` and chirality are read off the labels by the determinant-route charges already on main. The generation winding `Δ_k^{2g}` never changes them (R4), so the weak-isospin grading is orthogonal to the generation winding, which is what `qou-20sx` asks for, for these states.
2. **A scoped no-go: `Δ_k` cannot carry a left-handed weak doublet.** In the even half the reversal has no fixed strand, so `a` and `b` are both even; a doublet needs `b = 1`. Under C-Δ the weak-isospin doublets of the left-handed half are exactly the states with no half-twist word. This excludes `Δ_k` for `Q_L` and `L_L`; it excludes no other word.
3. **The ruled electron is `e⁻_R`** (R5): `Δ₃` on three `W*` strands is `Λ³W* ≅ 𝟙`, `Y = −1`, Todorov–Drenska's `e_R⁻ = Σ ū_L ∧ d_R`.
4. **Conflict with the ruled neutrino** (R6): `σ₁^{±1} ∈ B₂` closes to one component, so its two strands share a label and `Y ∈ {1, −2/3}`. Under this readout the 2026-12-07 neutrino word carries `e⁺_L` or `ū_L`, never `Y = 0`. The `Y = 0` states are `k = 0` and `k = 5` only. This is reported to the owner, not resolved.

### Observation, not preregistered

The left-handed doublet `L_L = Λ³W* ⊗ V` does have a word whose permutation fits: `Δ₃ ⊔ 1`, the electron's half twist on the three `W*` strands beside an unbraided `V` strand; likewise `Q_L` is `1 ⊔ 1`. So the left-handed electron would be the right-handed electron's word with a spectator weak strand. Whether that is the right word is a choice for the owner; it is recorded here and not tested.

### Standing

Framework tier, conditional on C-Δ (named choice) and on the Fock-space input that every reference above also assumes (open, `MatterHalfFromParity` §"What would stay open"). No Lean yet: R2 is a finite permutation fact that would go into Lean with `decide` if the owner wants the result kept.

## Part 2 — vacuum neutrino and split word (preregistered before the second probe runs)

Owner card tap 2026-12-15 12:42Z, verbatim option: *"Both: vacuum neutrino + split word"* on "Which fix should I preregister and test next?".

### Setting added

- A third label `𝟙` (the unit object): a `𝟙` strand adds no line, so `Y = 0` and `T₃ = 0` on it.
- **Named choice (C-split):** the word of the sector `(a, b)` is `Δ_a ⊔ Δ_b`, the half twist on `a` strands labelled `W*` beside the half twist on `b` strands labelled `V` (the colour⊠weak split), times a generation winding `Δ_k^{2g}`, `k = a + b`.
- **Named choice (C-ν):** the neutrino word `σ₁^{±1} ∈ B₂` (owner 2026-12-07) has both strands labelled `𝟙`: the Fock vacuum, with framing `±1`.

Readout unchanged from Part 1.

### Claims

| # | Claim | Expected |
|---|---|---|
| S1 | For every sector `(a, b)`, `a ≤ 3`, `b ≤ 2`, the split word admits its labelling (constant on closure components): all 12 sectors, all 32 states, have a word. | holds |
| S2 | `T₃ ≠ 0` (a weak doublet) exactly when the weak block is a single unbraided strand (`b = 1`, `Δ₁ = 1`). | holds |
| S3 | The electron sector `(3, 0)` has word `Δ₃ ⊔ ∅ = σ₀σ₁σ₀`, the ruled word. | holds |
| S4 | `σ₁^{±1}` with `𝟙 𝟙` is sector `(0, 0)`: `Y = 0`, `T₃ = 0`; the two words are distinct, with writhe `±1`. | holds |
| S5 | The left-handed lepton doublet `(3, 1)` (`e_L`, `ν_L`) has the word `Δ₃ ⊔ 1`, the same word for both members; `T₃ = ±1/2` is the line of the free `V` strand. So the vacuum neutrino of S4 is the weak singlet (`ν̄_L`, conjugate `ν_R` in `(3, 2)`), **not** the doublet partner `ν_L` of the electron. | holds (a point for the owner) |
| S6 | For every `k ≤ 7` and every labelling of `Δ_k` by `{V, W*, 𝟙}`, at most one of the three label counts is odd. So `𝟙` strands never let `Δ_k` carry `(1, 1)` or `(3, 1)`: the Part 1 no-go is robust. | holds |
| S7 | Generation winding: `(Δ_a ⊔ Δ_b)·Δ_k^{2g}`, `g = 0, 1, 2`, admits the same labelling, and `Y`, `T₃`, chirality do not change. | holds |
| S8 | Control: the word does not determine the sector: `(1, 0)` and `(0, 1)` share the word `1`, and `(2, 0)`, `(0, 2)` share writhe `1` with `Y = −2/3, 1`. `Y` is read from the labels, as the corpus no-gos require. | holds |

Outcomes: all hold — the split word plus labels is a word per chiral fermion for the whole generation, with the ruled electron and neutrino words kept; S5 goes to the owner (the ruled neutrino is the sterile singlet under this reading). Any failure is reported as it stands.

No measured value; exact arithmetic; nothing fitted.

### Results (part 2)

Probe `computations/probes/braid_word_split_and_vacuum_neutrino_probe.py`, witness `braid-word-split-and-vacuum-neutrino.witness.json`: **all eight claims hold as preregistered** (`allPassed: true`).

| sector `(a, b)` | word `Δ_a ⊔ Δ_b` (strand indices from 1) | `Y` | `T₃` | states |
|---|---|---|---|---|
| (0,0) | `1` (neutrino: `σ₁^{±1}` on `𝟙𝟙`) | 0 | 0 | vacuum, `ν̄_L` |
| (1,0) | `1` | −1/3 | 0 | `d_R` |
| (2,0) | `σ₁` | −2/3 | 0 | `ū_L` |
| (3,0) | `σ₁σ₂σ₁` | −1 | 0 | `e⁻_R` |
| (0,1) | `1` | 1/2 | ±1/2 | `L̄_R` |
| (1,1) | `1` | 1/6 | ±1/2 | `Q_L` |
| (2,1) | `σ₁` | −1/6 | ±1/2 | `Q̄_R` |
| (3,1) | `σ₁σ₂σ₁` | −1/2 | ±1/2 | `L_L` (`ν_L`, `e⁻_L`) |
| (0,2) | `σ₁` | 1 | 0 | `e⁺_L` |
| (1,2) | `σ₂` | 2/3 | 0 | `u_R` |
| (2,2) | `σ₁σ₃` | 1/3 | 0 | `d̄_L` |
| (3,2) | `σ₁σ₂σ₁σ₄` | 0 | 0 | `ν_R` |

So, under C-split and C-ν: every state of the generation has a word; the ruled electron and neutrino words are kept; a weak doublet is exactly a state whose weak block is one free strand; the generation winding changes nothing read off; and the half twist alone can never carry `Q_L` or `L_L`, whatever `𝟙` strands are added (S6).

**Point for the owner (S5).** The left-handed electron and its neutrino share the word `σ₁σ₂σ₁ ⊔ 1` and differ only in the line of the free `V` strand. The ruled neutrino `σ₁^{±1}` on `𝟙𝟙` is the weak *singlet* (sterile) neutrino, not that doublet partner.

Standing: framework tier, conditional on C-split, C-ν and the Fock-space input. Not a derivation of the words: the splitting is the colour⊠weak model, named as a choice.

### Conjugation (owner ruling 2026-12-15, photon as a B₃-conjugacy class)

Every readout here is a function of the label counts `(a, b)` of a labelled closure. Conjugating the word, `β ↦ gβg⁻¹`, gives an isotopic closure and carries the labelling along `g`'s permutation, so `(a, b)`, and with them `Y`, `T₃` and chirality, are unchanged. The words in the tables are representatives of their conjugacy classes, as `γ(φ)` is for the photon; tuples of fermions are read up to simultaneous conjugation. The neutrino's framing `±1` is the writhe, also a conjugation invariant.

### Lean (2026-12-22)

`QOU/StandardModel/HalfTwistWeakDoubletNoGo.lean` proves the doublet no-go for every `k`, not only the probed `k ≤ 7`: for a labelling constant on the reversal's cycles, each label count has the parity of its fixed strands (`count_modEq_fixed`, via `Equiv.Perm.card_fixedPoints_modEq` at `p = 2`), at most one label count is odd (`at_most_one_odd`), so the sectors `(1, 1)` and `(3, 1)` never occur (`no_quark_doublet`, `no_lepton_doublet`), with any number of unit strands. Non-vacuity: the electron labelling and the right-handed doublet `(2, 1)` on `Δ₃` are admissible. The half twist inducing the reversal is cited (Garside; Kassel–Turaev §1.3), not formalised. `lean -DautoImplicit=false` exit 0; `#print axioms`: `propext`, `Classical.choice`, `Quot.sound`; negative control (sector `(2, 2)`, which `Δ₄` does carry) fails to prove, as it should.

## Part 3 — is the spectator word forced for the left-handed doublets? (preregistered 2026-12-22, before the third probe runs)

Owner card tap 2026-12-22 09:47Z, verbatim option *"Probe doublet words first"* on "Open a qou PR for the half-twist braid word result?".

### Question

Part 2 gave `L_L` the word `Δ₃ ⊔ 1` and `Q_L` the word `1 ⊔ 1`: a free weak strand beside the colour block. Is that word forced by anything already on main, or is it one of many words that carry the doublet sector?

### Setting

All positive braid words in `B_2` up to length 6 and in `B_4` up to length 6 (`3⁶ = 729` words). For each word and each labelling constant on closure components with sector `(1, 1)` (in `B_2`) or `(3, 1)` (in `B_4`), compute exactly: the components, the pairwise linking numbers (half the signed crossings between two components), `lk(V, rest)`, and the writhe of the `W*` sub-braid (the word with the `V` strand's crossings deleted, read as a braid on the three colour strands).

"Carries the electron's colour part" means: the `W*` strands close to two components with linking number 1 and the `W*` sub-braid has writhe 3, the closure data of the ruled electron `σ₀σ₁σ₀`.

### Claims

| # | Claim | Expected |
|---|---|---|
| D1 | `Q_L`: in `B_2` the word `σ₁ⁿ` carries `(1, 1)` iff `n` is even, with `lk(W*, V) = n/2`. Every `n = 2m` gives one doublet word; `m = 0` is the spectator. | holds |
| D2 | `L_L`: in `B_4` there are words of length ≤ 6 that carry `(3, 1)`, carry the electron's colour part, and have `lk(V, rest) ≠ 0`. So the spectator word is not the only word with the electron's colour part. | holds |
| D3 | Among the words of D2's kind, the minimum length is 3, and every word of length 3 has `lk(V, rest) = 0`: the spectator `Δ₃ ⊔ 1` (or its image `1 ⊔ Δ₃` under the flip `σᵢ ↦ σ₄₋ᵢ`, which moves the free strand to the other end). | holds |
| D4 | `Y`, `T₃` and chirality take one value on every word of a sector, so the readout cannot choose among D1/D2's words. | holds (by construction; recorded) |

### Outcomes

- All hold: the spectator word is the *shortest* word for the doublet that carries the electron's colour part, and the only short one with a free weak strand. It is not forced: a linked weak strand carries the same sector with the same `Y` and `T₃`. Choosing the spectator is then the named choice "the weak strand of a left-handed doublet is unlinked" (equivalently, minimal length). That goes to the owner.
- D3 fails (a length-3 word links the weak strand): report it; the spectator is then not even the unique minimum.
- D2 fails (no linked word with the electron's colour part up to length 6): within that bound the spectator is forced; report the bound.

Exact integer arithmetic; no measured value; nothing fitted.

### Results (part 3)

Probe `computations/probes/braid_word_doublet_words_probe.py`, witness `braid-word-doublet-words.witness.json`: D1, D2, D4 hold; **D3 fails as stated** (`allPassed: false`).

- **D1 holds.** `Q_L`: `σ₁ⁿ` carries `(1, 1)` exactly for even `n`, with `lk(W*, V) = n/2`.
- **D2 holds.** `L_L`: of 1,438 admissible `(word, labelling)` pairs in `B_4` up to length 6, 122 carry the electron's colour part, and 110 of those link the weak strand (`lk(V, rest) ≠ 0`). The shortest linked one has length 5, for example `σ₁²σ₂σ₃²` with labels `VWWW`, `lk = 1`.
- **D3 fails as written.** The minimum length is 3 and every length-3 word has `lk(V, rest) = 0`, as predicted. But the preregistered list of length-3 words was too narrow: there are 12, not 4. Besides `σ₁σ₂σ₁`, `σ₂σ₁σ₂` (and their images on strands 2 to 4), they include `σ₁²σ₂`, `σ₂σ₁²`, `σ₁σ₂²` and `σ₂²σ₁`. Each of these is conjugate to `Δ₃` by a braid on the colour strands alone, so the weak strand is never touched: `σ₁(σ₁σ₂σ₁)σ₁⁻¹ = σ₁²σ₂`, `σ₁⁻¹(σ₁σ₂σ₁)σ₁ = σ₂σ₁²`, `σ₂⁻¹(σ₂σ₁σ₂)σ₂ = σ₁σ₂²` and `σ₂(σ₂σ₁σ₂)σ₂⁻¹ = σ₂²σ₁`. So up to conjugation (the reading the owner ruled for the photon on 2026-12-15) the 12 words are the spectator word `Δ₃ ⊔ 1` and its flip `1 ⊔ Δ₃`. The claim fails as written. The reason it fails is that the preregistered word list missed the conjugates, not that a short word links the weak strand.
- **D4 holds.** `Y` and `T₃` are the same on every word of a sector.

**What this means.** The spectator word is the shortest word for a left-handed doublet that carries the electron's colour part. Up to conjugation it is the only shortest one, and its weak strand is free. It is not forced: from length 5 on, words with a linked weak strand carry the same sector with the same `Y` and `T₃`, and so do `σ₁^{2m}` for `Q_L`. Choosing the spectator is the named choice "the weak strand of a left-handed doublet is unlinked" (equivalently, minimal length). That choice is the owner's.

**Standing after the owner's card (2026-12-22 09:54Z, "PR, record both, adopt nothing").** No doublet word is adopted. Both kinds are recorded: the spectator word (`Δ₃ ⊔ 1` for `L_L`, `1 ⊔ 1` for `Q_L`, free weak strand, shortest) and the linked words (`σ₁^{2m}` for `Q_L`; from length 5 for `L_L`), which carry the same `Y` and `T₃`.

## Part 4 — does least action pick the unlinked doublet word? (preregistered 2026-12-22, before the fourth probe runs)

Owner, verbatim (09:54:35Z, this thread): *"Category action minimize?"*. On main: [the dequantised action](#def:dequantised-action) `deg_q tr_M(T_w)`, [the least-action conjecture](#conj:least-action-principle) (a selection rule's word minimises it on positive feasible sets, tie-break by the rule), and [the even-twist convexity](#prop:even-twist-action-convexity), item 6: for `T² = (q − q⁻¹)T + 1`, real `q > 1`, `tr(1) > 0`, `tr(T) > 0`, the trace `f(k) = tr(T^{2k})` is strictly increasing in `k`.

Setting: `H_4(q)` with `T_s² = (q − q⁻¹)T_s + 1`, the Markov trace with `tr(1) = 1` and `z = q³/(q² + 1)` (the corpus's value), computed exactly with rational functions in `q`. Feasible sets as in Part 3 (positive words only, the conjecture's scope).

| # | Claim | Expected |
|---|---|---|
| A1 | `Q_L` (`σ₁^{2m}`, `m ≥ 0`): by item 6 the least trace, at every real `q > 1`, is `m = 0`, the spectator. Checked exactly for `m ≤ 3`: `tr(T^{2m})` strictly increasing, and `deg_q` strictly increasing. | holds |
| A2 | On every positive word of `B_4` up to length 6, `deg_q tr_M(T_w) = ℓ(w)`, plus one constant that does not depend on `w`. | holds |
| A3 | `L_L`: among the 122 words of Part 3 that carry the electron's colour part, the dequantised action is minimal exactly on the 12 length-3 words, all with a free weak strand (unique up to colour-strand conjugation). | holds |

Outcomes: all hold — under the least-action conjecture (still a conjecture), least action selects the spectator word for both doublets, so "unlinked weak strand" becomes a consequence of least action rather than a separate choice. A2 failing would mean that degree and length differ on `B_4`: report it, and A3 is then read off the computed degrees. No measured value; nothing fitted.

### Results (part 4)

Probe `computations/probes/braid_word_doublet_least_action_probe.py`, witness `braid-word-doublet-least-action.witness.json`: **all three claims hold** (`allPassed: true`).

- **A1.** `Q_L`: `deg_q tr(T^{2m}) = 0, 2, 4, 6` for `m = 0..3`, and the trace increases strictly at `q = 11/10, 3/2, 2`. This agrees with item 6 of the even-twist convexity, which is proved for every real `q > 1`. The least-action word is `m = 0`, the spectator.
- **A2.** On all 1,093 positive words of `B_4` up to length 6, `deg_q tr_M(T_w) = ℓ(w)` exactly (offset `0`), extending the corpus's `B_3` check.
- **A3.** `L_L`: among the 122 words with the electron's colour part, the least dequantised action is 3. It is attained exactly by the 12 length-3 words, all with a free weak strand, which are the spectator `Δ₃ ⊔ 1` up to colour-strand conjugation.

**What this means.** Under the least-action conjecture, minimising the categorical action selects the unlinked weak strand for both left-handed doublets. The unlinked strand then follows from least action and is not a separate choice. This is conditional on that conjecture, which is still open, and on its positive scope. No word is adopted (owner card 2026-12-22, "PR, record both, adopt nothing").
