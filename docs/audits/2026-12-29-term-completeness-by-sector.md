# Term completeness by sector: mass, binding, decays, α and running (2026-12-29)

**Question** (owner, 2026-12-29): "now we can also use this to prove completeness on terms for things like
mass, binding, alpha, beta etc according to the newly defined Std Model?" "This" is
`prop:sm-constituents-complete`. Alpha and beta are read as the two nuclear decays, and the
fine-structure constant and the running of the couplings are covered as well.

**Answer.** Yes for which terms can occur. No for their sizes. Binding is not covered until the status of
the flavour strand `F` is settled.

## Proved (Lean, no `sorry`, no axiom beyond the standard three)

| Result | Lean |
|---|---|
| A pair of bodies has one factor for each sector and no mixed one; a neutral body has none in the sector it is neutral in; `m` and `n` copies of a line meet by `z^(mn)` | `MathlibExt/PairTerms.lean`, `TermAddresses.terms_of_a_pair` |
| Terms sit at (sector, connected cluster), once each; the square of a charge stops at pairs | `TermAddresses.terms_of_many_bodies` |
| Labels, weak currents, and the one-loop sums 123, −95, −210 over 30 | `TermAddresses.terms_from_the_grid` |

## Formula by formula

| Quantity | List complete? | Missing or extra |
|---|---|---|
| Lepton mass | yes: one pair | the size is a separate relation |
| Proton mass | yes: one three-strand term, all pairs trivial | the constant 12 is part of the hypothesis (`conj:proton-borromean-assembly`) |
| Binding | no | (1) the bond is read in isospin channels, that is on `F` (N71), which is not one of the three strands; (2) the cap `min(1, 3/deg)` makes terms on larger clusters, from five sites on, not listed and not bounded; (3) octahedral and quartet cells stay open. The electric term on pairs is complete |
| Beta decay | yes for the current: one quark and one lepton doublet | size of the coupling; along isobars the gaps of binding |
| Alpha decay | no | inherits binding, since the energy released is a difference of three bindings; the electric term outside is one pair |
| Fine-structure constant | no | the second-order formula has no bound on higher orders; under N64, charged matter gives a `q`-dependent term that the formula lacks (PR 21486) |
| Running, one loop | yes for the sums | weights quoted; the number of generations is an input |

No production formula changes.

## What fixes the sizes, and what is assumed

- Sizes: nothing here. They come from the readout and from the calibrations.
- Assumed: the strands and their independence (`rem:sm-fc-assumptions`); additivity over sectors and over
  bodies that are apart (N18 for masses); a body is a product of one factor per sector, or a summand of a
  sum of such products.
- Additivity matters. A trace multiplies the factors of the sectors. Its expansion around 1 has
  products of terms of different sectors, and they disappear only in an additive reading.

## Open question for the owner

Register row N36 speaks of cup–cap bonded `V`–`V` nucleon pairs, while N71 puts nuclear isospin on `F` and
keeps `F` apart from `V`. Either `F` is a fourth strand, and then the assumptions table needs a line for
it and the pair theorem runs once more, or `F` has to be derived from the three strands.

## Earlier work in the repository

- `docs/audits/2026-11-27-term-completeness-ledger.md`: completeness of the binding residual over
  (block, rank, channel), with gaps G1 to G5. That list indexes channels; this one indexes sectors and clusters.
- `docs/audits/2026-12-11-mobius-cell-catalogue.md`: the cell expansion used here.
- `prop:qou-flat-d4-operator-exhaustion`: the count of operators up to dimension four.

## Literature

Looked up on 2026-12-29 by search and abstract; no full text was read.

- M. Müger, "On the structure of modular categories", Proc. London Math. Soc. 87 (2003),
  <https://arxiv.org/abs/math/0201017>: centralisers in braided categories and the splitting of a modular
  category as a product of a modular subcategory and its centraliser. The pair theorem here needs neither
  modularity nor semisimplicity, only that the cross pairs are transparent.
- The uniqueness of a many-body expansion by inclusion and exclusion is standard; see for example
  "On Multilevel Energy-Based Fragmentation Methods", <https://arxiv.org/abs/2411.12467>.
- M. E. Machacek and M. T. Vaughn, Nucl. Phys. B 222 (1983) 83 (`machacek-vaughn1983`): the general
  formula for the running, whose weights are quoted here.
