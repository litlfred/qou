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
