# Spin with isospin: does helium-4 gain more than two deuterons? (2027-01-02)

> **Update, same day.** The limit `1 < q² < 3` below mixes `s = q⁻²` with values at `q = 1`. It is replaced by
> [the same question at one q](2027-01-02-spin-isospin-at-one-q.md), where the range of costs exists for every `q > 1`.

Bean qou-6ldx. Continues [the gyrator and one rule for all bonds](2027-01-02-gyrator-from-a-crossing.md). Research only: no page changes. No
measured value is used, and no number was chosen by a comparison with data.

Status words: **Lean** = proved in `QOU/Nuclear/SpinIsospinBond.lean`; **numeric** = floating-point search over all sets of bonds;
**by hand** = a short argument here; **choice** = a premise of the model, not derived.

## Answer

1. **Yes, for a range of costs.** Take one bond that acts on spin and isospin together. Then two neutrons gain nothing, the deuteron binds,
   tritium gains more than the deuteron, and helium-4 gains more than two deuterons, and twice as much as tritium.
2. **It needs the bond to be stronger on spin one with isospin zero** (the deuteron) than on spin zero with isospin one (two neutrons). Any
   difference will do, as long as the weaker is more than one third of the stronger (Lean, `window_nonempty`).
3. **Two crossings of opposite sign give such a difference with no new number** (Lean). Let the spins cross one way and the isospins the
   other way. The bond `1 − σ τ⁻¹` is then `q(q + q⁻¹)` on the deuteron kind, `q⁻¹(q + q⁻¹)` on the kind of two neutrons, and exactly zero on all other pairs.
   The ratio is `q⁻²`. If the values for three and four nucleons at `q = 1` are kept and only `s = q⁻²` is put in, the range is `1 < q² < 3`. This is not
   shown at `q ≠ 1`.
4. **It saturates.** In the search five nucleons gain as much as helium-4, and six as helium-4 and a deuteron. The gain grows at most in proportion to the number of nucleons.
5. **What is still a choice:** the form of the bond and that it lowers the energy, at most one bond for each pair, the same cost for every bond, the size of that cost, which sign the spins take, and that nucleons at one place are antisymmetric in spin and isospin.
6. **What still fails:** in the search, which stops at six nucleons, and by the sharper bound of section 3, which is partly numeric, separate groups of helium-4 gain as much as
   any arrangement. So nothing here binds three of them together.

## 1. The bond

Two nucleons have total spin 0 or 1 and total isospin 0 or 1. Let `s` be the ratio of the two strengths and `g` half the larger one.

| Spin | Isospin | Example | `1 − σ τ⁻¹` (Lean) | At `q = 1`, scaled |
|---|---|---|---|---|
| 1 | 0 | deuteron | `q(q + q⁻¹)` | `2g` |
| 0 | 1 | two neutrons | `q⁻¹(q + q⁻¹)` | `2sg` |
| 1 | 1 | | 0 | 0 |
| 0 | 0 | | 0 | 0 |

A bond with the same sign for both, `1 − σ τ`, has the same value, 2, on the first two rows for every `q`, and is `1 − q²` and `1 − q⁻²` on the others, not zero unless `q² = 1`. So the opposite sign is what
makes the two kinds differ. If the isospins take the positive sign instead, two neutrons are the stronger pair. Which of the two it is, is a choice.

At `s = 1` and `q = 1` the bond is `1 − P` with `P` the exchange of whole nucleons. That is Wigner's SU(4) symmetry (1937), in which the deuteron and two neutrons are
alike. So spin and isospin with full symmetry cannot separate them: the difference `s < 1` is needed.

## 2. Gains

Each bond costs `k`. All values are for `q = 1`, with `s` put in by hand. With three or four nucleons all pairs are bonded, and the nucleons are antisymmetric in spin and isospin.

| Nucleus | Bonds | Gain | How known |
|---|---|---|---|
| Two, three neutrons | 0 | 0 if `k ≥ 2sg` | Lean (`neutrons_no_gain`), given that a bond is worth at most `2sg` there |
| Deuteron | 1 | `2g − k` | by hand |
| Tritium, helium-3 | 3 | `3((1 + s)g − k)` | reached: Lean (`triton_value`); best of all sets of bonds: numeric |
| Helium-4 | 6 | `6((1 + s)g − k)` | reached: Lean (`alpha_value`); best of all sets of bonds: numeric |
| Three neutrons and a proton | 3 | as tritium | numeric |
| Five nucleons, two protons | 6 | as helium-4 | numeric |
| Six nucleons, two protons | 6 | as helium-4 | numeric, one value of `s` |
| Six nucleons, three protons | 7 | helium-4 plus deuteron | numeric, one value of `s` |

Numeric: all graphs with up to five vertices, `s = 0.5, 0.7, 0.9`, three costs each; all 156 graphs with six vertices at `s = 0.8`, one cost. In each pair both kinds of bond occur
with the same total weight in tritium and in helium-4, which is where `1 + s` comes from.

## 3. The range of costs

Tritium gains more than the deuteron exactly when `2k < (1 + 3s)g`, and helium-4 more than two deuterons under the same condition (Lean, `window`; for the gains in the table).
Two neutrons gain nothing when `k ≥ 2sg`. Saturation needs `k ≥ g`: `m` protons and `m` neutrons with all
spins up and every proton–neutron pair bonded gain at least `m²(g − k)` (by hand), and `k ≥ g` is enough (below). So

> `max(g, 2sg) ≤ k < (1 + 3s)g/2`,

and such a `k` exists exactly when `1/3 < s < 1` (Lean). With `s = q⁻²` put into these `q = 1` values this is `1 < q² < 3`.

**This range is not derived.** That a bond costs something in it is a choice. The four wishes are known qualitative facts about nuclei, and they select the range. What is derived is that they, two neutrons unbound, tritium and helium-4 above their
deuterons, and saturation, can hold together, and when. Under the earlier rule with isospin alone they could not.

**Why `k ≥ g` gives saturation** (by hand). For `s ≤ 1` the bond is at most `g(1 − P)`. The sum of the exchanges of one nucleon with `n` others is at least `−3`, for
four states (contents of Young diagrams with at most four rows). So counting each bond from both ends, a nucleon with `n` bonds contributes at least
`kn − g(n + 3)` and also at least `n(k − 2g)`, hence at least `3(k − 2g)` when `g ≤ k ≤ 2g`. The energy is at least `−(3/2)(2g − k)` for each nucleon.

**A sharper bound, partly numeric.** In units of `g`, a nucleon with `n` bonds has value at most `n + 3` at `s = 1`, and at most `n + 1` at `s = 1/3` (numeric, `n ≤ 8`, found in the
review of this note and repeated here for `n ≤ 6`). The largest value is convex in `s`, so it is at most `n + 3s` between. In the range of costs each
nucleon then gains at most `(3/2)((1 + s)g − k)`, which is exactly its share in helium-4. A proof of `n + 1` for all `n` is missing.

## 4. The q-ILP with exchanges (PR 22932)

That problem chooses a braid word and asks that the closed braid meets a condition on its pieces, modelled on the
Gröbner–Shirshov test, and passes positivity. At `q = 1` positivity depends only on the exchange of strands, and its rows leave spin out. The bond here is not a word. It is a combination of "no
exchange" and "exchange of two whole nucleons". The comparison, at `q = 1`:

| Exchange between two nucleons | In the q-ILP | Here |
|---|---|---|
| none | passes | part of the bond |
| two swaps | passes | not used |
| whole nucleons, three swaps | **fails**: all strands move, and one must stay | part of the bond |

So the bond cannot be read as a bound piece of the q-ILP with the whole exchange as its word, at `q = 1` and close to it. At the `q` of the paper this was not checked. Whether the two swaps that do pass give the same values on spin and isospin has not been
tested. I did not run the two tests on words for three or four nucleons.

## 5. Limits

- **Lean gives the totals 3 and 6 of each kind of bond.** Putting in `g`, `s` and `k` is by hand.
- **At `q ≠ 1` only two nucleons are treated.** For three and more, bonds between nucleons that are not neighbours need a rule for how they pass the ones between, and the values may change.
- **Space is left out.** The nucleons sit at one place, so a symmetric state in space goes with an antisymmetric one in spin and isospin. More than four then need other places, and no motion is counted.
- **The step from strands to nucleons** was shown for isospin alone, with a pair of isospin zero in each nucleon. For spin and isospin together it is assumed.
- **The Coulomb repulsion is left out,** so helium-3 and tritium are equal.

**Next:** do the two swaps that pass the q-ILP tests give a bond of this form? And what holds groups of helium-4 together?
