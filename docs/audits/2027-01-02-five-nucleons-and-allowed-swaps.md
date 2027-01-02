# Five nucleons, and the allowed swaps with spin, at q away from 1 (2027-01-02)

Bean qou-6ldx. Continues [the bond at one q](2027-01-02-spin-isospin-at-one-q.md), with its notation: `T = σ τ⁻¹`, `b = 1 − T`, cost `k`. Research only: no page changes. No measured value is used.

Status words: **exact** = symbolic computation in `q`; **numeric** = floating point at the values named; **by hand** = a short argument here; **choice** = a premise, not derived.

## Answer

1. **Five nucleons with two protons gain as much as helium-4 and no more** (numeric, all 1023 sets of bonds, `q = 1.05, 1.11, 1.3`, three costs each), if all bonds pass the nucleons in between on the same side.
2. **The mean of the two ways of passing has to be given up.** With it the gain depends on nucleons that only stand in between, and five nucleons gain more than helium-4 for that reason alone.
3. **A proton with four neutrons is not settled.** At low costs it gains slightly more than tritium.
4. **The two-swap exchanges can tell the deuteron from two neutrons at `q ≠ 1`, but only weakly,** and only if spins and isospins cross in opposite ways (exact). With equal signs they cannot, at any `q` (by hand).
5. **They do not give the bond of the earlier notes without weights chosen by hand.** What comes out without such weights is the difference of a word and its mirror image. It is attractive for one kind and equally repulsive for the other. So it has `s = −1`, and its two parts
   cancel in tritium and helium-4 to first order.

## 1. Five nucleons

**Which rule for passing.** For nucleons `i < j` that are not neighbours, the bond has to pass those between. Let all bonds pass on the same side. A nucleon without bonds can then be moved out of the way by a braid, and the sum of the bonds goes into the sum without that nucleon, conjugated.
So its values do not change (by hand). The mean of the two ways has no such property: at `q = 1.11` it gives a bond between the outer two of three nucleons the value 2.271 instead of 2.232.

**The price.** With one side only, the sum of bonds is not symmetric, and some of its values are not real. In the tables the value with the largest real part was taken; for the best sets it is real. For helium-4 with all six bonds in spin 0 and isospin 0 the sum is symmetric.

Best gain over all sets of bonds (numeric, one side, middle of the range of costs). States of every spin and isospin that occur for the given numbers are included.

| Nucleons, protons | `q = 1.05`, `k = 1.933` | `q = 1.11`, `k = 1.870` | `q = 1.3`, `k = 1.764` |
|---|---|---|---|
| 2, 0 and 3, 0 | 0 | 0 | 0 |
| 2, 1 | 0.170 | 0.363 | 0.926 |
| 3, 1 | 0.221 | 0.479 | 1.271 |
| 4, 1 | 0.221 | 0.479 | 1.271 |
| 4, 2 | 0.461 | 1.046 | 3.187 |
| 5, 2 | 0.461 | 1.046 | 3.187 |
| 5, 1 | 0.221 | 0.479 | **1.342** |

- The range of costs is the one for this rule: from `1 + q⁻²` up to `(1 + q² + 2q⁻²)/2`, where tritium with three bonds meets the deuteron.
- **A proton with four neutrons** exceeds tritium at `q = 1.3` in the middle of the range, and near its lower end at all three values of `q`, with four bonds. In the upper part of the range it does not. So the rule needs a cost that is not too low, or it fails there.
- **Six nucleons, three protons,** `q = 1.11`, middle of the range: of 3599 sets tried out of 32767, none gains more than helium-4 and a deuteron apart, 1.409. This is a search, not a proof.
- So helium-4 groups and what is left over still do not hold each other.

## 2. Two swaps with spin, at q away from 1

**Setup.** Each strand carries spin and isospin. A letter acts on spin as the crossing and on isospin as its inverse. The nucleon is the state that its own crossings leave unchanged. Four letters `σ₃ σ₂ σ₄ σ₃` with signs make two swaps between the
nucleons; the first and the last are the exchange crossings. The entry is the mean value on two nucleons, without colour.

At `q = 1.11` (from exact formulas; signs in the order of the four letters):

| Signs | spin 1, isospin 0 | spin 0, isospin 1 | spin 1, isospin 1 | spin 0, isospin 0 |
|---|---|---|---|---|
| `+ + + +` | 0.0224 | 0.0532 | 0.3802 | 0.7770 |
| `− − − −` | 0.0532 | 0.0224 | 0.3802 | 0.7770 |
| `+ + − +` | 0.0322 | 0.0484 | 0.3848 | 0.7794 |
| `+ − − −` | 0.0484 | 0.0322 | 0.3848 | 0.7794 |
| at `q = 1`, all signs | 0.0370 | 0.0370 | 0.3827 | 0.7778 |

- **The kinds differ.** The mirror image of a word interchanges the first two columns and keeps the last two.
- **Word minus mirror image.** For `− − − −` minus `+ + + +` the values are `δ, −δ, 0, 0` with (exact)
  `δ = (q² − 1)(q² + 1)³(q⁴ + 1) / (4 (q⁴ + q² + 1)³)`. It is zero at `q = 1`, positive for `q > 1`, and 0.0308 at `q = 1.11`.
- **With equal signs on spin and isospin** the first two columns are equal for every word and every `q` (by hand: spin and isospin can be interchanged, and the nucleon goes into itself up to sign).
- **Colour** multiplies the four columns of a word by one common number, as both nucleons are colourless. It was not computed at `q ≠ 1`. If it is not the same for a word and its mirror image, the last two columns do not cancel.

**Can a bond be made from these?** One word with "no exchange" cannot be zero on the last two columns, since they differ. A word and its mirror image can, and then only as the difference above. With words of different kinds together every pattern of the
four columns can be reached, but only with weights chosen for the purpose. That would be a fit of form, and it was not done.

**What the difference does.** It favours the deuteron and disfavours two neutrons by the same amount. In tritium and helium-4 both kinds occur with equal weight at `q = 1`, so to first order in `q − 1` the gain cancels (by hand). So it can help to separate the two, but it cannot carry
helium-4.

## 3. What this means for the q-ILP

- If spin enters, a letter has to act on spin and isospin in opposite ways. Otherwise the deuteron and two neutrons stay alike at every `q`.
- Even then the allowed two-swap words do not give the bond that holds helium-4. That bond contains the exchange of whole nucleons, which fails positivity at `q = 1`.
- Whether the words above pass the positivity rows at `q = 1.11`, and what the rows would be with spin, is asked of the thread that owns the q-ILP. Nothing is proposed for the definition here.

**Next:** colour at `q ≠ 1` for a word and its mirror image. And a reason for the whole-nucleon exchange, or a replacement for it, inside the q-ILP.
