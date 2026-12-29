# Term completeness by sector: mass, binding, decays, α and running (2026-12-29)

**Question** (owner, 2026-12-29): "now we can also use this to prove completeness on terms for things like
mass, binding, alpha, beta etc according to the newly defined Std Model?" "This" is
`prop:sm-constituents-complete`. Alpha and beta are read as the two nuclear decays, and the
fine-structure constant and the running of the couplings are covered as well.

**Answer.** Partly. Two lists are complete, given the grid: the pairs of weak currents and the sums over
constituents at one loop. For masses, binding, alpha decay and the fine-structure constant the theorems say what kind of
terms to look for, and the formulas in the paper are not shown to have them all.

## Proved (Lean, no `sorry`, no axiom beyond the standard three)

| Result | Lean |
|---|---|
| A pair of bodies has one factor for each sector and no mixed one; a neutral body has none in the sector it is neutral in; `m` and `n` copies of a line meet by `z^(mn)` | `MathlibExt/PairTerms.lean`, `TermAddresses.terms_of_a_pair` |
| If the observable is a sum over sectors and each part is separable for its own relation *apart*, terms sit at (sector, connected cluster), once each; the square of a charge stops at pairs | `TermAddresses.terms_of_many_bodies` |
| Labels, weak currents, and the one-loop sums 123, −95, −210 over 30 | `TermAddresses.terms_from_the_grid` |

## Formula by formula

| Quantity | List complete? | Missing, extra or assumed |
|---|---|---|
| Charged lepton mass | not shown | in the link picture (N5, N26) one term per component and one for the pair; the muon relation is read from a different knot, not from a pair term |
| Proton mass | not shown | in the link picture one three-component term; the constant `-12 m_e` is extra to it and is part of the hypothesis (`conj:proton-borromean-assembly`); quark pairs have a colour factor in the sector picture; additivity of this formula is not shown (`prop:proton-identity-second-mass-functional`) |
| Binding | no | (1) the bond is read in isospin channels, on `F` (N71), and cells are sorted by spin, neither among the three strands; (2) the cap `min(1, 3/deg)` makes unlisted terms from five sites on; (3) octahedral and quartet cells are open; (4) no weak pair term is listed or excluded; (5) the electric term is assumed to be a pair sum, and then stops at pairs |
| Beta decay | the current: yes, for one weak exchange | scale posited (`conj:decay-energy-scale`); electric and radiative corrections not listed; along isobars the gaps of binding |
| Alpha decay | no | inherits binding; formation probability, contact radius and attempt rate are separate inputs |
| Fine-structure constant | no | the formula is a conjecture with no bound on higher orders; PR 21486 (not on main when this was written) finds, under N64, a `q`-dependent term from charged matter that the formula lacks |
| Running, one loop | the sums: yes | weights and the 3/5 normalisation quoted; three generations and one Higgs doublet are inputs |

No production formula changes.

## What fixes the sizes, and what is assumed

- Sizes: nothing here. They come from the readout and from the calibrations.
- Assumed: the strands and their independence (`rem:sm-fc-assumptions`); that the observable is a sum over
  sectors (independence does not give this) and additive over bodies that are apart (N18 for masses); a body
  is a product of one factor per sector. A summand of such a product need not split.
- Electric charge is `T3 + Y`, so it is not a sector, and the electric pair term is a separate assumption.
- Additivity matters. A trace multiplies the factors of the sectors. Its expansion around 1 has
  products of terms of different sectors, and they disappear only in an additive reading.

## Nuclear isospin

Register row N36 speaks of cup–cap bonded `V`–`V` nucleon pairs, while N71 puts nuclear isospin on `F` and
keeps `F` apart from `V`. Owner card tap, 2026-12-29 10:04Z, option "Try to derive it from the three": no
axiom changes, and binding stays marked as not complete until a derivation is found.

**Result** (`prop:sm-isospin-from-strands`, Lean `QOU/StandardModel/IsospinFromStrands.lean`). The weight is derived within one generation, the
symmetry is not.

- Weight: `f = Y + T3 - B/2`, with `B` read from the colour level, is `T3` on the left-handed quarks and
  `-1/2`, `+1/2` on the conjugates of the right-handed up and down quarks.
- Symmetry: the right-handed up and down quarks meet the hypercharge strand by `z^4` and `z^-2` (with `V` and
  `W` transparent to `L`), so every morphism between them is zero when `z^6 - 1` is a unit. The Higgs
  vacuum and an approximate symmetry are not covered.
- Bond: conservation of charge alone allows it and leaves six entries for two nucleons, taken as labels.
  Exact commutation with the raising operator leaves two, and is a further assumption.

N71 is unchanged. Literature: `miller-nefkens-slaus1990` on the breaking of isospin (record checked, not
read in full). An independent reviewer agreed with the four items and the proof, and its corrections to the
comments are in.

**Isospin from colour** (`prop:sm-isospin-from-colour`, Lean `QOU/StandardModel/IsospinFromColour.lean`). Colour is blind
to flavour, which suggests isospin as a symmetry under every linear change of the two flavours, an ordinary symmetry at
`q = 1`. That the strong sector has it, and that it passes from quarks to nucleons, is assumed.

- The bond at `q` commutes with ordinary raising only at `q = 1`. Adding both orders needs `(q-1)^2 = 0`.
- For one pair, a change of basis turns it into `[2]/2` times the bond at `1`, when `2(1+q^2)` is a unit.
- For two neighbouring bonds in a row of three nucleons there is no common change of basis unless
  `[2]^2 = 4`. Bonds 1-2 and 1-3 satisfy other relations and are not covered.

So the `q` of the bond is not explained in a row of three. An independent reviewer agreed with the numbered
items, and its corrections are in. That ordinary isospin leaves the identity and the exchange is standard
(reviews: <https://arxiv.org/abs/1810.05239>, `miller-nefkens-slaus1990`; not read in full).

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

## Review

An independent read-only reviewer compared the pages with the Lean on 2026-12-29. It agreed with every numbered
item and proof. It found the comments around them too strong in eight places, among them the mass and
electric rows, and the pages and this note are corrected accordingly.
