# The sixth move: the typed Garside element and the weighted decay energy

Draft, 2027-01-02. Nothing is merged before the owner has seen it.

## What moves

The section "Typed Garside Element and Gram-Weighted Q-Value" of *Nuclear Interactions and Binding* is dissolved. It has six pages. I read all of them in full.

| Page | Where it goes | Why |
|---|---|---|
| `def:typed-garside-element`, `rem:gram-weighted-qvalue` | speculations, as one short remark | no result uses them; the formula has no derivation |
| `def:tau-decay-q-value` with its Lean | stays in the chapter, directly after `def:Q-value-transition`. Text unchanged | the owner ruled on 2026-11-29 that it be defined, and the Empirics volume links to it. It uses the definition it now follows; before, it stood in front of it |
| `rem:typed-garside-element-adjacent-comparison`, `rem:gram-weight-eigenstructure` | Recycle Bin | comments on the two pages above |
| section opening | Recycle Bin | |

The speculations get a section "A length for beta decay" in *Open Questions on Nuclei*. The old texts are in the Recycle Bin, `retired-blocks/2027-01-02-typed-garside-gram`.

One page differs from the accepted plan: the plan sent the tau page to the speculations.

## What was wrong or unclear

The old remark listed three properties as open. I tested them with exact fractions at $q = 1.1085$, for every row of two to five nucleons (`docs/audits/2027-01-02-sixth-move-garside-gram-check.py`).

1. **Each conversion lowers the length.** True in all 128 cases. Open in general.
2. **Neutrons at the edge weigh more.** False. In the row $ppnnn$ the middle neutron weighs most. The old text stated this expectation as open in its first lines and as a fact further down.
3. **The trace pairing is indefinite.** It depends on the row: on the span of the parent and its daughters it is positive for $nn$ and has both signs for some rows of three nucleons.

Two more points are now on the page:

- The crossing rule used for protons and neutrons is the rule for up and down quarks. The old definition linked to the quark rule without saying so.
- The result depends on the order of the row. For two neutrons and one proton it is $0.417\,m_e$ for $pnn$ and $0.460\,m_e$ for $npn$ and $nnp$.
- The sign of the result depends on the basis in which the length is measured. In the basis of the inverse crossings protons and neutrons change places: the same three rows give $-0.460$, $-0.440$ and $-0.440$. The argument is on the page; the independent reader found it.

## What changes in the main volumes

- Two pages on the per-nucleon channels named the typed Garside element. They now say in words which product is meant.
- The openings of three sections and of the chapter are adapted.

## Lean

The block file of the definition and the block file of the remark go to the Recycle Bin. The library file `QOU/MassTheory/TypedGarsideElement.lean` stays, because another file imports it. The general facts on the weights are in the mathlib-contrib package. No Lean build was run.

## Literature

The half twist as a product over all pairs of strands is classical (Garside). The page claims nothing new except the tests above.

## Before it can merge

- The owner's yes to this cut.
- A fresh reading of the page in the speculations and of the changed sentences.
