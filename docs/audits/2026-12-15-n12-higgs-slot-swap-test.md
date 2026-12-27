# N12: the Higgs slot, swap test and route B (2026-12-15)

Issue #14759. Owner cards 2026-12-15 (thread "Derive the electroweak triplet N12"):
*"Swap test (Z and H)"*, then *"and B"*, then *"Draft PR: audit + N12 wording"*.

## Question

Named choice N12 leaves one bit open: which of the two carriers left after `W = T(2,4)`
is the Higgs, `T(2,6)` (genus 2) or `T(2,8)` (genus 3). Already proved:

- `W = σ₁⁴` is forced (`QOU.StandardModel.WZSlotFromMixing.charged_slot_forced`,
  `QOU.StandardModel.WZMassFromLoop.charged_slot_forced_either_root`);
- the carrier set is `{1, 2, 3}` (`QOU.StandardModel.EWEulerBudget.ilp_optimum`,
  `QOU.StandardModel.BraidedCarrierSelection.framing_ilp_optimum`).

The swap test asks whether any proved statement changes when `Z` and `H` exchange carriers
(`Z = T(2,8)`, `H = T(2,6)`).

## Literature

In the Standard Model, the Higgs boson and the `Z` are told apart by spin (scalar against vector)
and by their couplings, not by a mass ordering. At tree level `m_H² = 2λv²` with a free quartic
`λ`, so `m_Z < m_H` is not an algebraic consequence of the gauge structure (Peskin and Schroeder,
*An Introduction to Quantum Field Theory*, ch. 20). The `W`/`Z` ordering is different:
`m_W = cos θ_W · m_Z` comes from gauge mixing, which is what `WZSlotFromMixing` uses.

## Swap ledger

| Result | What it uses | Under the `Z ↔ H` swap |
|---|---|---|
| `EWEulerBudget.ilp_optimum`, `BraidedCarrierSelection.framing_ilp_optimum` | the carrier set | holds: no slot labels |
| `BringsSurface/EvenLadderEssentialCurves`, `EvenLeptonLadderS5Equivariance` | genus window on Bring's surface | holds: set-level |
| `WZSlotFromMixing.charged_slot_forced`, `WZMassFromLoop` | the charged vector is the lightest; `2P_m` increases in `m` | holds: `W` stays at genus 1 among the two vector slots |
| `EWCarrierLadder.ladder_order` | `2P_2 < 2P_3 < 2P_4` | holds as algebra; it reads `W < Z < H` only through the identification, and its docstring notes that the physical masses are not the bare ladder |
| `ElectroweakConditionalDischarge` (Clebsch–Gordan expansion of `[2][4][6][8]`, tree bar law) | product over all carriers | holds: symmetric in the slots |
| `ElectroweakCarrierBarParts.carrier_bar_parts` | bar-odd part `h[2k]ε` of `σ^{2k}` | holds: every `k` |
| `HiggsSelfConjugate`, `HiggsCupCapChannel`, `HiggsFrobeniusNakayama` | Higgs as the unit summand of `V ⊗ V*` | holds: no carrier power enters |
| `HiggsSelfConjugacyTest.t28_t26_not_selfConjugate` | `T(2,8)` and `T(2,6)` both fail | holds: symmetric |
| `HiggsPlancherelAndSpectralTrace` | spin-1 `[3]_q` | holds: no carrier power enters |
| `Core/WeakSpectralCompleteness` | joint idempotents of `σ₁, σ₃, σ₅` | holds; its docstring lists `W ↔ σ₁⁴, Z ↔ σ₃⁶, H ↔ σ₅⁸` as an input |
| `Sm36YukawaVertex`, `Sm36HiggsChainOrder` | Higgs leg `σ⁸` as a Reading (premise class, no instance) | holds with leg `σ⁶`: divisibility by `h` holds for every even power |
| `prop:electroweak-triplet-charge-spin-from-involution` | `H ∈ A₊`, `W, Z ∈ A₋` of their carriers | holds: every `k` |
| Hoefsmit tableau multiplicities (`thm:hoefsmit-ew-cell-content`) | which strand pair, counted on a seminormal basis | separates strand positions, not carrier powers; placing `σ⁸` on pair 5–6 is the identification itself |

Only measured values separate the two labellings: `m_Z/m_W = (P_3/P_2)([2]_q/2)²` (+175 ppm
against PDG 2024) against `(P_4/P_2)([2]_q/2)²` after the swap, and the Higgs mass formula of
`observations/higgs-t28.md`. Measured values do not enter a proof.

**Verdict.** Scope-(a) negative. No proved result forces `H = T(2,8)`. The Higgs slot is a
genuine one-bit choice inside N12, and the N12 row now says so.

## Route B: `B` at the top slot

The 2026-12-13 Higgs audit (`docs/audits/2026-12-13-higgs-braided-properties.md`) shows that
"the Higgs is the highest carrier" is equivalent to the shared-slot postulate together with
`B` at the top slot. Route B would derive the second half.

- The only source for "`B` sits at `σ₅⁸`" is `conj:weinberg-angle-categorical`
  (`nuclear-interactions/weinberg-angle-categorical.md`). That block is deprecated as a recorded
  negative (2026-12-04), and its statement starts from `H ↔ σ₅⁸`. The route is circular.
- `electroweak-triplet-charge-spin-from-involution.md` records a tension in that reading: if
  `W³` and `B` are σ-odd sector vectors with non-degenerate eigenvalues, as the `σ₅⁸` grading
  places `B`, then no Weinberg angle makes both `Z` and `γ` neutral for a linear charge.

**Verdict.** No independent derivation exists. Placing `B` at the top slot is not derived.

## What changes

One sentence in the N12 row of `intro-named-choices.md`. No value, status or count changes.

## Addendum (2026-12-19): what main derived since

Three later PRs changed the picture. #15493 is N12 attack round 1. #15700 shows that bar parity is δ-parity. #15701 derives the H-even / B-odd split. The current N12 row, `intro-named-choices.md`, now says three things:

- **The bar split is derived, not chosen.** This holds given N32, the antiparticle read as the bar image at `q⁻¹`, and a bar-compatible trace. A coupling that is equal on particle and antiparticle forces the bar-even half, so the Higgs sits on `A₊`. A coupling that flips sign forces the bar-odd half, so `B` sits on `A₋`. Lean: `BarParityCoupling.not_odd_of_cpt_equal`, `not_even_of_cp_flip`. This answers the circularity found under route B above, because the split no longer rests on `conj:weinberg-angle-categorical`.
- **The `H`/`Z` order is not a separate reading.** At tree level `4(m_H² − m_Z²) = v²(8λ − g² − g'²)`. Under the quartic premise `6m_H = [3]_q v` the condition becomes `[3]_q² > 9(g² + g'²)`. Lean: `HiggsZOrdering.four_mul_sub`, `quartic_premise`, `lt_iff`.
- **What remains chosen** is that quartic premise and the `T(3,5)` force-table reading.

The swap ledger above still holds for the results it lists. Those results are invariant under `Z ↔ H`, and the row now says so ("ungraded two-slot set invariants are invariant under `Z ↔ H` swap"). The slot is fixed by the bar-parity argument together with the quartic premise, not by any of the results in the ledger.
