# One crossing rule for every body, then the Standard Model

Bean `qou-flv1`. A research note. No page of the book and no number changes.

**Asked by** the owner, 2027-01-02 10:02Z, verbatim: *"quarks, protons etc all need to follow generic QOU model rules that are then applied to SM"*. It continues [the note on the average according to characters](2027-01-02-character-average-of-a-crossing.md).

Notation: `h = q − q⁻¹`, `[2] = q + q⁻¹`, `σ² = hσ + 1`, mixed letter `m = ½(σ + σ⁻¹) = σ − h/2`.

## Answer

1. **The general rule fixes the crossing of every body from the crossings of its strands.** Nothing about quarks or nucleons enters.
2. **Applied to nucleons it gives `σ` for proton-proton, neutron-neutron and proton-neutron alike,** up to one common unit. Applied to quarks it gives `σ` for up-up, down-down and up-down.
3. **The proton-neutron average does not come out.** It is the average over the mirror image, taken at these pairs and at no others. That restriction is a rule for nuclei only. It is also not a crossing: it breaks the braid relation.
4. So the average (rulings of 2026-12-07 and 2026-12-15) and the owner's principle of today do not fit together. This is a question for the owner, at the end. Until it is answered the average stays.

Points 2 and 3 use named choice N71 (the flavour label `F` is a doublet that crosses like `V`). They leave out spin, place and electric charge.

## 1. The general rule

Let `C` be a braided category with duals, `c` its crossing.

| Rule | Formula | From |
|---|---|---|
| A. Bodies | `c` of `X₁…X_m` with `Y₁…Y_n` is the product of the `mn` crossings of the parts, all in the same direction | hexagon axioms |
| B. States | `(g ⊗ f) c_{X,Y} = c_{X′,Y′} (f ⊗ g)` for all `f : X → X′`, `g : Y → Y′` | naturality; Mathlib `braiding_naturality`, for one `f` on both strands `crossing_commutes` |
| C. Copies | a body isomorphic to `X` crosses as `X` does, with the same two numbers if `X` is a Hecke strand | from B; Lean `crossing_of_copy`, `hecke_of_copy` |
| D. Antiparticles | `c_{X*,Y*}` is the dual of `c_{X,Y}`: same direction. `c_{X*,Y}` is `c_{X,Y}⁻¹` turned by a cap and a cup | axiom W0 and naturality |
| E. Characters | the state of a body enters through a trace or a functional on the finished braid. It does not change a letter | the earlier note |

B says what "two states of one strand" means for a crossing: there is one crossing for the strand, not one for each pair of its states.

**What the axioms leave free:**

- for each Hecke strand, its `q` and its unit `r`. A volume form ties `r` to `q`, up to a root of unity;
- for a line, the unit `u` by which it crosses itself. Charges `x` and `y` of one line then cross by `u^(xy)`;
- between independent strands, only a full turn that is a number;
- the mirror image: all crossings replaced by their inverses, at once.

None of these is a choice for one pair of states.

**What a letter of its own for unlike pairs would need.** Let like strands cross by `σ`, an unlike pair by `σ − k` in one order and by `σ − l` in the other. Sorting three strands in two ways must give the same result. Each condition is times `σ₀ − σ₁`:

| Three strands | Condition | Lean |
|---|---|---|
| two like next to each other | `k(k − h) = 0` and `l(l − h) = 0` | `unlike_letter_braid` |
| the unlike one in the middle | `k l = 0` | `unlike_between_braid` |

Over a domain with `h ≠ 0`, and `σ₀ ≠ σ₁` without torsion, three cases are left, of two kinds:

1. **`k = l = 0`: unlike strands cross by `σ` too.** This is the only case with the same letter in both orders (`unlike_letter_eq_like`).
2. **`k = 0, l = h`, or the other way round: `σ` in one order, `σ⁻¹` in the other** (`ordered_letters`). One kind always passes in front, and a full turn of the two does nothing. Independent strands behave like this.

**The present average is exactly the mean of the two letters of kind 2.** The mean itself has `k = l = h/2` and fails (`mixed_letter_braid`). Kind 2 is the nearest consistent rule. The braid relation allows it. For proton and neutron, and for up and down, rule B excludes it, because they are two states of one strand: such a crossing would not commute with turning one state into the other. It would hold if they were two independent strands.

A remark on the argument: that `m²` is a number does not by itself exclude `m`. The crossing of a symmetric category also squares to a number. The braid relation excludes it.

## 2. The Standard Model as an instance

A quark strand is `W ⊠ F`. A nucleon is three of them. Its colour is `Λ³W ≅ ∅`, its label the part of `F⊗F⊗F` that is a copy of `F`, because `Λ²F ≅ ∅`. This is the part of isospin ½; `F⊗F⊗F` also has the part of isospin 3/2, which belongs to the Δ. It holds two copies of `F`, and by C it does not matter which is used. So **as far as colour and label go, a nucleon is a copy of `F`, and proton and neutron are its two states.** By C it crosses as `F` does.

| Pair | What the rule gives |
|---|---|
| two equal quarks | `σ` on the label, times the colour crossing |
| up and down | the same `σ`: up and down are two states of `F` |
| proton-proton, neutron-neutron | `σ` |
| proton-neutron | the same `σ` |
| antiproton-antineutron, and so on | the dual of the above, same direction (D) |

`σ` is one map on the pair. On equal labels it is the number `q`. On unequal labels it can also exchange the labels; its values there are `q` and `−q⁻¹`.

**Checked by direct computation** (`q = 3/2`, rational numbers). Two nucleons pass each other by nine quark crossings. On the label these nine crossings are `q⁴` times one crossing `σ` of two nucleon labels, for all four pairs pp, pn, np, nn. On the colour they are the number `q³`. So one letter per pair of nucleons is enough, and it is `σ`. The factor `q⁷` only reflects the scale of `σ`: with the units that make the volume forms trivial (`q^(−1/2)` on `F`, `q^(−1/3)` on `W`, for each crossing), the nine crossings are exactly one crossing of `F`. The factors hold for every `q`: a strand passing its own top exterior power gives the number `q`. On the label this is `q²` for pair past pair, `q` and `q` for a pair past a single label, and one `σ`. On the colour it is `q` for each of three strands.

**Limits.** `F` is a label, not a strand of the model (N71). With electric charge in, a right-handed up and a right-handed down quark carry different powers of `L` and are different objects. Their crossing then has an extra number `u^(xy)`. That splits the pairs by a phase, and it is not an average either.

## 3. Against the present named choices

| Pair | General rule | Table 1 of `def:atomic-braid` | Ruling today |
|---|---|---|---|
| pp | `σ` | `σ` | `σ` |
| nn | `σ` | `σ⁻¹` | `σ` (2026-12-03, 2027-01-01) |
| pn | `σ` | `½(σ + σ⁻¹)` | the average (2026-12-07, 2026-12-15) |
| uu, dd | `σ` | `σ`, `σ⁻¹` in `def:typed-crossing-operator` | `σ` |
| ud | `σ` | the average, same page | open; working answer `σ` |

The lemma on the average stays true: a trace of a word with `m` is the mean of the traces with `σ` and `σ⁻¹`. What has no source in the general rule is the instruction to take this mean at pn pairs and at no others. `m` is the average over the mirror symmetry `q ↦ q⁻¹`, `σ ↦ σ⁻¹` ([reading (v)](2027-01-02-character-average-of-a-crossing.md)). That symmetry is general, but it acts on all letters at once. Used as a general rule it averages a whole braid with its mirror image, or every letter, pp and nn included. Neither is the present rule.

## 4. Other rules stated for one kind of particle

Read: the definitions of bodies, atoms and particles in the volume *Standard Model*, the named choices, and the pages of the flavour audit. Not a search of the whole book.

| Where | The special rule | Case of a general rule? |
|---|---|---|
| `def:typed-crossing-operator` | letters by quark flavour | no |
| `def:atomic-braid`, Table 1, nn and pn | letters by nucleon type | no |
| same, electron-proton | `σ⁻¹`, "attraction" | not shown. Through `L` alone the rule gives a number `u^(xy)`, not a Hecke letter |
| same, electron-neutron | no crossing | no, not in general. `L` carries the hypercharge, not the electric charge. For a left-handed neutron and electron it is not 0; it is 0 for a neutron of right-handed quarks only |
| same, electron-electron | `σ`, "repulsion" | yes for the strand `V`; the reason should be the strand, not the charge |
| same, hydrogen | eigenvalues `(q⁵, −q⁻⁵)` for `A = 1` only | no |
| `def:inter-nucleon-channel-color-tube` | weights by the quark content of two nucleons | no; the page says it is a choice |
| `prop:pn-weight-least-action` | each nucleon brings "its own" letter | no; the page says it is assumed, and it uses nn = `σ⁻¹` |
| `prop:pn-averaging-uniqueness` | invariance under `q ↦ q⁻¹` asked at pn only | no; the same demand at pp would exclude `σ` there |
| `def:atom-word` | one connector for each neighbouring pair of nucleons | one letter for a pair: yes (section 2). Neighbours only: a choice of the word |
| `def:charged-lepton-braids` | the extra crossing changes sign after the first rung | no; the page says it is not explained |
| `def:categorical-meson` | the mirror word `σ₀⁻²` for the antiparticle | yes: `def:antiparticle` uses the mirror picture, read at `q⁻¹`, for every particle. The meson page does not say that it is read at `q⁻¹` |
| `def:hadron`, electron excluded | a hadron word must be pure, a lepton word not | no common rule for both is given |
| `def:neutrino-knot` | the word is a framed unknot | no; the page says it is a separate choice |
| N71 | a label `F` for quarks; leptons use `V` | the weight comes from S1 for all sixteen states; the separate label is chosen |
| N12 | W, Z and Higgs as three torus links | no; an identification |
| N43, N44, N47, N48 | length, packing, shares and spin-orbit of nuclei | no; named choices for nuclei |
| `def:hadron-braids` | full turns and commutators for hadrons | yes: `def:bodies-by-turns` is stated for any strands |

## 5. Question for the owner

**Replaced** by the question in [the note on confined bodies](2027-01-02-average-inside-a-confined-body.md), section 5, after the owner's messages of 10:31Z and 10:32Z. The costs below still hold.

*Proton-neutron pairs in an atom are averaged between a crossing and its inverse. If the flavour label `F` of N71 crosses like `V`, and spin, place and charge are left out, the general rule gives the plain crossing for them. Which holds?*

- **1. The general rule (recommended).** pn pairs cross by `σ`, like pp and nn. No crossing letter is left that holds for nuclei only. The cost: the 1D chain no longer binds the deuteron (−0.254 MeV in place of 0.446; both with quarks by `σ`, the old value is 2.071), and the β baselines made from these letters become 0.
- **2. Keep the average, as a named choice for nuclei.** The numbers stay. The book then says that it is an exception to the general rule and not a crossing.
- **3. Leave it as it is for now.** This also holds while there is no answer.

A fourth rule is consistent as a braid: `σ` in one order and `σ⁻¹` in the other, whose mean is the present average. It needs proton and neutron to be independent strands, against N71, so it is not offered as an option.

**What depends on it.** Numbers from the flavour audit, with quarks by `σ`. That audit is still [a draft](https://github.com/litlfred/qou/pull/22783). The checker passed its audit and plan at `4299ecb986` (2027-01-02, 09:59 UTC); not checked then were the sorting of the pages, the page-scan script, the literature, and two of the listed faults. They show the cost and are not a reason.

| Quantity | Average kept (2) | General rule (1) |
|---|---|---|
| 1D chain binding ²H, ³H, ³He, ⁴He, MeV | 0.446, 1.236, 1.236, 2.027 | −0.254, 0.537, 0.537, 1.327 |
| β baselines from these letters, current readout, smallest and largest, MeV | 0.019 and 0.627 | 0 |
| `Q_α`, chain only, median error | 124.1 % | 139.0 % |
| `Q_α`, mixed, median error | 455.7 % | 455.7 % |
| scored `m_n`, `Δm_np`, `Q_β(n)`; the production binding | no change | no change |

Under 1 the 1D chain does not bind ²H, and proton and neutron differ in these words only through the weights of their strands.

Pages that carry the average itself: `def:atomic-braid` with Table 1, `def:atom-word` (a single braid again, so the branch links go), `lem:pn-crossing-trace-average` (stays true, loses its use), `def:inter-nucleon-channel-color-tube`, `prop:pn-averaging-uniqueness`, `prop:pn-weight-least-action`, and the pages that link to them. The β, census and `Q_α` rows are in the page list of the same [draft](https://github.com/litlfred/qou/pull/22783).

## Lean and checks

[`QOU/StandardModel/CrossingRuleForComposites.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/CrossingRuleForComposites.lean): rules B and C in any braided category, and the conditions on `k` over a commutative ring, without dividing by 2. Rule A is in Mathlib (`braiding_tensor_left_hom`, `braiding_tensor_right_hom`).

`python3 computations/audits/crossing_rule_for_composites.py`: the nine crossings, and that a letter `σ − k` on unequal labels, as an operator on `F ⊗ F`, satisfies the braid relation only for `k = 0` and commutes with turning a neutron into a proton only for `k = 0`. At one value of `q`.

The Lean relations are about letters chosen by type; the script is about the states of one strand. These are two models, and both exclude the average.

**Not in Lean:** rule D; that the nucleon's label part is a copy of `F`; the factors `q⁴` and `q³`, which are argued in section 2 and checked at one value of `q` (the independent check ran four more).

## Literature

Rules A to D are standard facts on braided categories with duals: Joyal and Street, *Braided tensor categories* (1993), and Kassel, *Quantum Groups* (1995), chapters XIII and XIV. Cited from memory; not opened for this note. In the corpus: `prop:averaged-crossing-is-not-a-braid` (no `m` is the image of a braid; order on the ring used), `prop:colour-factor-nucleon-blind`, `prop:independent-strands-meet`, `prop:sm-bond-from-colour`.
