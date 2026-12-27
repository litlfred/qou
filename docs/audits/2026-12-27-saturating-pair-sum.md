# Which bond counts grow in proportion to the size of a nucleus

Date: 2026-12-27. Bean `qou-h7mh`. Lean: [`QOU/Nuclear/SaturatingPairSum.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/SaturatingPairSum.lean), over a commutative ring, no division, axioms `propext`, `Classical.choice`, `Quot.sound`. No measured value enters the Lean. Section 5 compares with measured energies and is not part of the proof.

## 1. The definition

The chain count of `B_sym` depends on the order in which the nucleons are written (correction of 2026-08-08 in the bean). A count that does not depend on the order gives every pair the same term. If that term also does not see spin or isospin, it is `a + b P`, with `P` the exchange of the two positions. Its sum over all pairs, on nucleons of spin-isospin shape `μ`, is

`a A(A-1)/2 - b c(μ)`,

with `c(μ)` the content sum. The minus sign is the exclusion principle: for fermions `P` is minus the exchange of the labels (`NucleonPairSums.position_exchange`, `shape_of_specht`).

## 2. Literature

- Breit and Wigner, *The Saturation Requirements for Nuclear Forces*, Phys. Rev. 53 (1938) 998 ([DOI](https://doi.org/10.1103/PhysRev.53.998)). They derive inequalities between the strengths of the ordinary and exchange forces that saturation needs. Only the abstract was read here. The general idea of section 3 is theirs; the exact finite statements below were proved without the paper.
- Wigner, Phys. Rev. 51 (1937) 106: the term `T(T+4)` on the shape of least isospin.
- Corpus: `BondCountExtensivity.lean` shows that the all-pairs content sum alone grows like `A²`. `NucleusBondValence.lean` has the ruled cap `T3`, at most `3⌊A/2⌋` bonds. `UqSU4CasimirFromFullTwist.lean` has the content sum as the exponent of the full twist.

## 3. The result

Let `d` be the number of spin-isospin labels, `d = 4` for nucleons.

| Statement | Lean |
|---|---|
| Next to `m` closed shells, `A` other nucleons gain `m A (a d - b)` beyond what each part has alone | `pairSum_add_closed` |
| So a closed shell is inert for every neighbour exactly when `b = d a` | `closed_shell_inert_iff` |
| `a d - b` is the trace of the pair term over one of its two nucleons, so `b = d a` says that this trace is zero | `partialTrace_eq` |
| Then twice the sum is `a ((d² - 1) A - Σ δ(δ + d))`, over the differences `δ` of two rows of the shape | `pairSum_saturating` |
| It is at most `a (d² - 1) A`, with equality exactly on closed shells | `pairSum_le`, `pairSum_eq_iff` |
| On the shape of least isospin the loss is `4 T(T + 4)` | `isobar_pairSum` |
| The same sum is the exponent of the full twist, framed for `d` labels, and a closed shell multiplies it | `framed_twist`, `twist_mul_closed` |

Count a pair that is even under exchange as one bond, `a + b = 1`. At `d = 4` the number of bonds is then

`3A/2 - (2/5) T(T + 4)` on the shape of least isospin,

which gives 1, 3 and 6 bonds for 2, 3 and 4 nucleons in different labels (`light_pairSums`).

**On the ruled cap.** `T3` bounds the bonds by `3⌊A/2⌋`, from three colours per nucleon. The bound here is `3A/2`, from four spin-isospin labels. They agree at every `A` divisible by 4. They come from different numbers, `3` colours and `(d - 1)` with `d = 4`, so this is an agreement of two counts and not a proof of one from the other.

## 4. What this does not give

1. **No bond between two closed shells.** That is the price of a linear count: any label-blind pair sum over all pairs with a bond between two alphas grows like `A²` (`pairSum_add_closed` with `b ≠ d a`). So binding between alphas needs something that is not a sum over all pairs with equal weights, such as a range.
2. **The isospin loss grows like `T²`, not `T²/A`.** For the same reason: no range.
3. That the pair term is label-blind, and that `b = d a`, are hypotheses. The second is equivalent to a linear count. It is not derived from a postulate. Zero trace over one strand is a natural normalisation of a crossing, but no postulate states it.
4. The count is not an energy. The energy of a bond is not touched.

## 5. Outside the proof: comparison with measured binding

Measured binding energy (AME2020, from `computations/ame_2020_binding_energies.py`), divided by the number of bonds. Nothing is fitted.

| | bonds | MeV per bond |
|---|---:|---:|
| ²H | 1 | 2.22 |
| ³H, ³He | 3 | 2.83, 2.57 |
| ⁴He | 6 | 4.72 |
| ⁵He, ⁵Li | 6 | 4.59, 4.39 |
| ⁶He, ⁶Li | 7 | 4.18, 4.57 |
| ⁷Li, ⁷Be | 9 | 4.36, 4.18 |
| ⁸Li | 8.8 | 4.69 |
| ⁸Be | 12 | 4.71 |
| ⁹Be | 12 | 4.85 |
| ¹⁰B | 13 | 4.98 |
| ¹²C | 18 | 5.12 |
| ¹⁶O | 24 | 5.32 |
| ⁴⁰Ca | 60 | 5.70 |
| ⁵⁶Fe | 79.2 | 6.22 |
| ⁹⁰Zr | 117 | 6.70 |
| ²⁰⁸Pb | 83.2 | 19.67 |

- From `A = 4` to `A = 9` the energy per bond of the ten nuclei listed lies between 4.18 and 4.85 MeV. The count also gives ⁵He no bond more than ⁴He, and ⁸Be exactly two alphas. Both are unbound in nature, by little.
- From ¹²C on it rises, because the count has no bond between alphas (item 1 of section 4).
- ²⁰⁸Pb fails, because the isospin loss lacks the factor `1/A` (item 2).
- Below ⁴He it fails too: the energy per bond doubles from ²H to ⁴He. So the count alone does not give the light ratios.
