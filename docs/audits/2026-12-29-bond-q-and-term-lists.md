# Where the q of the nuclear bond comes from, and the lists of terms (2026-12-29)

**Question** (owner, 2026-12-29 19:39Z): "work where the q in the nuclear bond comes from, and complete lists
of terms for masses, binding, alpha decay and the fine-structure constant."

**Answer.** The `q` of the bond is the `q` of colour, if (a) quarks are antisymmetric for the braiding of the
colour strand, (b) one rule of exchange holds for all quarks, in one place or in two, and (c) the bond respects
that exchange. Colour alone does not give (b): `E ⊗ 1 + 1 ⊗ E` on two nucleons also commutes with colour. The lists are written down
for the forms stated below. For binding the list of the formula in use is complete except for the belt
shift; that the formula itself has every term of nature stays open.

## Proved (Lean, no `sorry`, no axiom beyond the standard three)

| Result | Lean |
|---|---|
| An exchange of two flavours that adds up over quarks needs `q^2 = 1`, whatever scalar the flavours cross with | `QOU.SkewHowe.BondFromColour.no_additive_exchange` |
| An exchange `D` taking down to up, with `D(ab) = a D(b) + D(a) S(b)` also when two sites are brought together, is the raising at the `q` of colour, with `S = K` | `merge_fixes_exchange` |
| `E ⊗ 1 + 1 ⊗ E` commutes with colour as well, at every `q` | `additive_commutes_with_colour` |
| Flavour moves at `q` commute with colour moves; on two nucleons the raising is `E ⊗ K + 1 ⊗ E` | `flavour_colour_commute`, `raiseAll_product` |
| A proton and a neutron of three quarks, without colour, are a doublet of that raising | `singlet_neutral`, `proton_neutron` |
| The four states of two nucleons are independent when `q + 1/q` can be cancelled; what commutes is `α + β e_q` | `pair_independent`, `bond_from_colour` |
| Lists: elementary masses, links of two and three, sums over cells, the cap, decay into two parts, odd loops, charge sums | `TermLists.term_lists` |

A fresh review corrected the first draft, which said that colour leaves no other exchange. It does leave another
(above). Condition (b) is an assumption about physics and is stated as one on the page.

## The lists

| Quantity | Form assumed | Complete list | Open |
|---|---|---|---|
| Elementary masses | labels of the grid, no or one Higgs factor, or two for two weak doublets | up, down, electron, neutrino with one Higgs factor; `(0,0)` with itself with none; the lepton doublet with itself with two | sizes |
| Leptons and proton as links | adds up over unlinked parts (N18) | two components: 2 + 1 terms; three components unlinked in pairs: 3 + 1 terms | additivity of `conj:proton-borromean-assembly`; if it holds, `-12 m_e` is shared between the single terms and the triple term, in a way the lists do not fix |
| Binding, cells of the formula | sum over cells, each seeing its neighbourhood, sites fixed | clusters `T` with `c ⊆ T ⊆ N(c)`, with the weights as finite alternating sums | the belt shift (switched on by a global count), the form of the cap, octahedra, quartets, a weak pair term |
| Alpha decay, energy | binding as a sum of cell terms | clusters that meet both parts, and the settling of each part; `2(Z-2)` electric pairs | what is open for binding |
| Alpha decay, rate | product of three factors | formation, attempts, barrier | not shown complete: the first is the remainder, takes up the errors of the others, and exceeds one for three of six nuclides |
| Fine-structure constant | charge loops joined by photons | one bare value, not explained; for the response, even loops only, a list at each order, with no last order | matching the formula to the list; strong and weak corrections; a bound on higher orders |

The first term made by the cap, for bonds of equal strength: a site with four neighbours that do not touch each other has the term
`sqrt(12) - 4 ≈ -0.54` in units of one bond, so terms on five sites are not small.

## Literature

- S. Cautis, J. Kamnitzer, S. Morrison, *Webs and quantum skew Howe duality* (`cautis-kamnitzer-morrison2014`,
  <https://arxiv.org/abs/1210.6437>): the two commuting actions on the quantum exterior algebra. In the paper already.
- M. Klein-Kreisler, M. Ruiz-Altaba, *The q-deformed quark model: quantum isospin and q-hadrons* (1996,
  <https://arxiv.org/abs/hep-ph/9612303>): nucleons from a doublet of q-quarks, with `q` a parameter of isospin. They
  find that one `q` does not fit the charged and neutral pion masses. New here: the condition under which the `q` is that of colour.
- K. D. Sviratcheva, C. Bahri, A. I. Georgieva, J. P. Draayer, *Physical Significance of q Deformation and
  Many-Body Interactions in Nuclei* (PRL 93, 152501, 2004, <https://arxiv.org/abs/nucl-th/0703068>): a deformed pairing
  model in which `q` stands for higher many-body terms. A different use of `q` from the bond here.
- S. Weinberg, *Baryon- and lepton-nonconserving processes* (`weinberg1979`): the pair with two Higgs doublets.
- W. H. Furry, *A symmetry theorem in the positron theory* (Phys. Rev. 51, 125, 1937): loops with an odd number of photons vanish.
- The expansion into cell terms is Möbius inversion on finite sets, as in `def:cell-term`.

No named choice changes. N71 (nuclear isospin as a separate label) keeps its text; if the owner adopts the reading
above, `F` would be the flavour exchange of the quarks and its `q` would not be a choice.
