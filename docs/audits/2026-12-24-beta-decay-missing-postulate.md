# What the paper supplies for beta decay, and what is missing for a rate

**Date:** 2026-12-24. **Lean:** `BraidKnotOctonion/BraidNoBetaTransition.lean`. No measured value enters, and nothing is adopted.

## Question

Which statements needed for the rate of neutron decay does the paper already supply, counting its definitions, named
choices, calibrations and the rulings in `docs/coordination/owner-rulings.md`, and which are missing?

## What is proved (words in two letters, over a commutative ring)

The proton has the letters `uud` and the neutron `udd`.

1. **Braid operators on the three quark strands do not turn one into the other** (`amplitude_eq_zero`). An operator on
   three strands that does so cannot commute with the projectors on the letter content (`not_commute_of_amplitude`).
2. **Such operators release no energy** (`no_release`, over a ring without zero divisors). A release needs an operator that
   does not commute with raising (`not_commute_of_release`).
3. **Further strands remove obstruction 1.** Put a pair `c₀₁ e₀e₁ + c₁₀ e₁e₀` beside the neutron and cross one neutron strand
   with one strand of the pair. By position the proton word appears with amplitude `c₀₁` (`emission_amplitude`), but this
   term only swaps two strands. Following the strands, the neutron's own strand changes its letter with amplitude `0` at
   `σ` and `−(q − q⁻¹) c₀₁` at `σ⁻¹` (`emission_tracked_pos`, `emission_tracked_neg`). This agrees with the charged part of a
   crossing in `QOU/Confinement/ChargedCurrentW.lean`, where one extra strand passing the nucleon gives
   `n ν → p e⁻` with the operator `(q − q⁻¹) q · T⁺`.

## What the paper supplies

| Needed | Supplied by | What remains |
|---|---|---|
| A step that changes the letter, with its coefficient | `ChargedCurrentW.lean`: each crossing with an extra strand carries `±(q − q⁻¹)`. Once a braid word is fixed, so is its amplitude. | **The word.** `def:beta-decay-skein` inserts `(σ₁σ₂)⁵`. The γγ route selects `(σ₁σ₂⁻¹)³` (below). No statement relates the two. |
| The emitted pair | `def:beta-decay-skein`, `def:antineutrino-knot`: the electron word `σ₀σ₁σ₀` is a braid factor of the vertex, and the antineutrino is the closure of `σ₁⁻¹`. | The skein arrow is called a reduction, not an equality, and it needs strand creation. The strands of the pair in item 3 are not identified with these two words. |
| A difference between neutron and proton | `rem:np-bound-electron-linking`: the neutron is the proton with the electron strand linked to it. Also the decay functional (`conj:decay-energy-scale`). | The remark leaves open which coupling and which unit apply. The functional is a conjecture. |
| A unit of time | The calibration on the electron mass. | Nothing further. |
| A density of final states | Nothing. `conj:neutron-lifetime-weak-bridge` takes the phase space as an input of the rate law. | **The whole statement.** |

## The γγ route with the electron strand

The setting is four strands, the nucleon `(σ₀σ₁⁻¹)³` on strands 0 to 2 and the electron on strand 3. The probe
`computations/probes/beta_pair_creation_word/` (2026-11-21) already ran the selection. It is an enumeration of γγ words of
length at most 8, not a proof.

- Three words change `n ν` into `p e⁻` and pass the positivity rule: `(σ₁σ₂⁻¹)³`, `V₀V₁V₀V₁` and `V₁V₀V₁V₀`, with
  `Vᵢ = σᵢσᵢ₊₁⁻¹`. The first is the shortest.
- The first is also the only one of the three with zero linking between every two components and zero self-writhe, for the
  word alone and for the word after the nucleon. The other two each have linking counts `2` and `−2`. (Exact crossing counts.)
- So the shortest-word rule and the linking rule pick the same word. It ties the electron strand to two quark strands in the
  same Borromean pattern as the nucleon.
- `(σ₁σ₂)⁵` is not a γγ word: its writhe is 10 (`weakKnot_not_gammaGamma`).

The linking rule was ruled on 2026-11-25 for the nucleon word and the gluon vertex. Its use on the electron strand here is an
extension, not a ruling.

**A consequence for the neutron–proton difference.** In `rem:np-bound-electron-linking` a coupling of linking number `L` has a
Markov ratio with logarithmic derivative `L` at `q = 1`, and the remark reads the coupling energy as `L/3` electron masses there.
For `(σ₁σ₂⁻¹)³` the ratio, from the closed forms of the probe, has zero first and second derivative at `q = 1`. So the word
selected by the γγ route gives no coupling energy at that order, while the full loop (`L = 3`) in the remark gives one electron
mass. The two readings of the bound electron are different couplings.

## Scope

Items 1 to 3 are about words in two letters under the braid action used in the paper. The table lists what was found in the
blocks named; it is not a proof that no other block supplies more. The lepton strand carries `ν = u` and `e⁻ = d` by
assumption in both the Lean file and the probe.
