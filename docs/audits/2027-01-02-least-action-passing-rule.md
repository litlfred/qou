# Do the paper's crossings fix a three-nucleon force, and does binding then stop? (2027-01-02)

Bean qou-6ldx. Continues [whole nucleons that exchange as at q = 1](2027-01-02-whole-nucleon-exchange-at-one.md), way 3. Research only: no page, definition or number changes. No measured value is used.

Status words: **Lean** = proved in `QOU/Nuclear/LeastActionPassing.lean`; **by hand** = a short argument here; **numeric** = floating point at the values named; **assumption** = not derived.

`q > 1` is real. `T = στ⁻¹` is the exchange of two neighbouring nucleons, with the spin crossing `σ` and the isospin crossing `τ`. A bond is `1 − T`, and `k` is its cost, as in the earlier notes. The direction of `T` is the one that makes the deuteron the stronger pair.

## Answer

1. **Least action fixes the rule, if only positive words are allowed.** To exchange two nucleons with others in between, there is one positive braid with the fewest crossings (Lean for three nucleons, known in general). It makes the bond real and it contains a three-nucleon force, with nothing chosen beyond the direction of `T` and its scale.
2. **If inverse crossings are allowed too, the number of crossings does not fix it.** There are then several different braids with equally few crossings, and the trace prefers words with inverse letters to the positive one (section 1).
3. **With the rule of point 1 and a fixed cost per bond, binding never stops** (Lean). One bond between the first and the last of `n` nucleons gains more than any given cost once `n` is large. Already five nucleons gain more than helium-4 at every cost tried at which two neutrons gain nothing and five nucleons gain anything.
4. **If a bond costs `k` for each of its crossings, as the action suggests, only neighbours bind** up to five nucleons. Helium-4 is then two deuterons. This is way 1 again, with its order of nucleons. For about fifty nucleons at `q = 1.11` the long bond wins again.
5. **Spin is put in by hand here.** Whether it follows from the action is the question of another thread, and this note does not answer it.

So the crossings can supply a three-nucleon force. With the bond `1 − T` and either of the two costs tried here, it does not give helium-4 and then stop.

## 1. Which exchange least action picks

The [least-action principle](../../folio/meqou-foundations/quantum-observable-universes/least-action-principle.md) of the paper says: among positive braid words, the action is the number of crossings.

**Three nucleons** (Lean, `outer_words`). No positive word of fewer than three letters exchanges the outer two. Of those with three letters exactly two do, `s₁s₂s₁` and `s₂s₁s₂`. By the braid relation they are the same braid, the half turn of three strands.

**Any number** (known: Matsumoto's theorem, which the paper uses for its [standard basis](../../folio/meqou-foundations/quantum-observable-universes/hecke-standard-basis.md)). All shortest positive words with the same permutation are the same braid. For nucleons `i < j` the length is `2(j − i) − 1`, and the braid is `s_{j−1} ⋯ s_{i+1} s_i s_{i+1} ⋯ s_{j−1}`.

**It is real** (by hand). The word reads the same backwards, and each crossing is a symmetric operator, so `T_ij` and the bond `1 − T_ij` are symmetric.

**It is a three-nucleon force** (by hand). Every nucleon in between is crossed twice, and the value of the bond depends on its spin and isospin. The force is made of crossings of pairs only. It is a term for three nucleons, not a new vertex. This is how the rule escapes the no-go theorem, which forbids only bonds that ignore the nucleons in between.

**What is assumed.**

- *Positive words.* With inverse letters, `s₂s₁s₂⁻¹` is also shortest. It is a neighbour exchange moved to another place, and it gives a bond that is not symmetric: the one-sided rule of the earlier notes. Least trace does not select it. With the Markov trace of the paper and `q > 1`, the least trace among the words of three letters that exchange the outer two is that of the
  negative half turn `s₁⁻¹s₂⁻¹s₁⁻¹`, which is the rule above with the other direction of `T`. Among words with one more positive than negative letter it is that of `s₂s₁⁻¹s₂`, which is symmetric but not positive. These are traces of crossings of one label. `T` itself has three values and is not one.
- *The direction.* `T = στ⁻¹` is the letter called positive here. If isospin crosses in the direction of N71, `T` is the inverse crossing, and the positive words of the paper are words in `T⁻¹`. Uniqueness and symmetry hold for both, by the mirror image. But with the positive direction of N71 two neutrons are the stronger pair.
- *What is counted.* The [q-ILP](../../folio/meqou-foundations/quantum-networks-and-entanglement/fixed-strand-q-ilp.md) admits all braids, so inverse letters are allowed there, and the number of crossings does not separate words that differ in signs only. It counts crossings of strands: one exchange of whole nucleons with three strands each is nine of them.

**The scale.** `T` is fixed up to a number for each crossing. With a neighbour exchange this number belongs to the strength of the bond. A longer word takes it to the power of its length. Here it is `1`, so that two nucleons with spin 1 and isospin 1 have `T = 1`. That is a choice.

## 2. At a fixed cost for each bond it never stops

**Statement** (isospin part and growth: Lean, `outer_value`, `outer_gain_unbounded`, with `n = m + 2`; the factor `q^{2n−3}` of the spins and the norm 2 are put in by hand there). *Take `n ≥ 2` nucleons in a row, all with spin up, one of them a proton. Let only the first and the last be bonded. In the state "proton first minus proton last" the bond has the mean value*

> `1 + qⁿ⁻¹ + (q² − 1)/2`.

*For `q > 1` this passes every cost `k` as `n` grows.*

**Why.** All spins are alike, so each of the `2n − 3` spin crossings gives a factor `q`. The isospin part moves the proton from first to last with a factor `q⁻¹` for each nucleon between, in all `q^{−(n−2)}`. So the spins win by `q^{n−1}`. The nucleons in between are crossed by the bond, and they strengthen it.

The largest value of this bond is `1 + qⁿ` for `n` up to 6 (numeric, at the three values of `q` below). That is a guess for all `n`.

**Up to five nucleons** (numeric, all sets of bonds, all states; `q = 1.11`; gain at a cost `k` per bond).

| `k` | 2 nucleons, 1 proton | 3, 1 | 4, 2 | 5, 2 |
|---|---|---|---|---|
| 1.85 | 0.382 | 0.518 | 1.050 | **1.353** |
| 2.00 | 0.232 | 0.368 | 0.750 | **1.053** |
| 2.20 | 0.032 | 0.168 | 0.350 | **0.653** |
| 2.40 | 0 | 0 | 0.118 | **0.285** |

Two to five neutrons gain nothing for `k ≥ 1 + q⁻²`, which is 1.812 at `q = 1.11` (numeric, all sets of bonds, the three values of `q`). At `q = 1.05` and `1.3` five nucleons also gain more than helium-4 at every cost tried above the two-neutron limit, as long as they gain at all.

In the other direction of `T`, two neutrons are the stronger pair, and five nucleons again gain more than helium-4.

## 3. If each crossing costs, only neighbours bind, up to five nucleons

In the least-action principle the cost is the number of crossings. A bond between nucleons `i < j` then costs `k(2(j − i) − 1)`. At `q = 1.11` (numeric, all sets of bonds):

| `k` | deuteron | 3 nucleons, 1 proton | helium-4 | 5, 2 protons |
|---|---|---|---|---|
| 1.815 | 0.417 | 0.428 | 0.834, two deuterons | 0.845 |
| 1.85 | 0.382 | 0.382 | 0.764, two deuterons | 0.764 |
| 1.95 | 0.282 | 0.282 | 0.564, two deuterons | 0.564 |

Two neutrons gain nothing for `k > 1 + q⁻² = 1.812`. Above `k = 1.826` a third nucleon adds nothing. So apart from a narrow strip, up to five nucleons everything falls apart into deuterons. The same holds at `q = 1.05` above `k = 1.910` and at `q = 1.3` above `k = 1.675`.

The long bond of section 2 still wins in the end, because its mean value grows like a power of `q` and its cost only in proportion to `n`. At `q = 1.11` and `k = 1 + q⁻²` the mean value of the statement passes its cost at `n = 51`, and passes the gain of `⌊n/2⌋` separate deuterons at `n = 52`.

**Assumed here:** all nucleons keep their places in one row. The page on [neutral bonds from least action](../../folio/meqou-standard-model/nuclear-interactions/neutral-bonds-least-action.md) lets the strands be placed freely, and then a swap costs one crossing. And the price `k` of a crossing is an input, as the page on [priced least action](../../folio/meqou-foundations/quantum-observable-universes/priced-least-action.md) says.

## 4. Could the total be free of an order of the nucleons?

The sum of all bonds depends on the order in which the nucleons stand: it does not commute with the neighbour exchanges (numeric, three and four nucleons, `q = 1.3`). For one label alone, with each crossing scaled to satisfy `T² = (q − q⁻¹)T + 1`, the sum of the least-action exchanges over all pairs does commute with all of them: it is the sum of the additive Jucys–Murphy elements (known). The paper's [multiplicative ones](../../folio/meqou-foundations/models-of-qous/hecke-jucys-murphy-central-spectrum.md) are `J_k = 1 + (q − q⁻¹) Σ_{i<k} T_(ik)`. With spin and isospin together this is lost.

One operator made of crossings that is free of the order is the full turn of all nucleons. On total spin `S` and isospin `I` it is

> `q^{2[S(S+1) − I(I+1)]}`

(by hand, from the content formula for the full twist of each label; the parts that depend on `n` cancel). It is `q⁴` on the deuteron, and `1` on tritium, on helium-4 and on a single nucleon. So an energy that is a function of the full turn of all nucleons alone, and zero for one nucleon, is zero on helium-4 and on tritium in these states. Sums of full turns of smaller groups are not covered, and neither are the order-free sums of each label separately.

## 5. What this means for the four ways

| Way | After this note |
|---|---|
| 1. Bonds between neighbours | Up to five nucleons it is what remains if each crossing costs. Helium-4 is then two deuterons |
| 2. Energies of an operator that is not symmetric | Unchanged. Neither least action on positive words nor least trace selects it |
| 3. A three-nucleon force | Exists and is fixed by least action on positive words. At a fixed cost per bond it does not stop at helium-4. At a cost per crossing helium-4 is two deuterons |
| 4. An exchange at `q = 1` | Unchanged: needs a new assumption |

**What is common to the failures.** In ways 1 to 3 the bond is `1 − T`, one term for each pair, with a cost for each pair. That form was never derived. The paper has other forms of gain and cost: per strand, per bond and per crossing ([gain for neutral bonds](../../folio/meqou-standard-model/nuclear-interactions/gain-for-neutral-bonds.md)), and a [network](../../folio/meqou-standard-model/nuclear-interactions/network-prefers-swaps.md). The action gives a number to a whole closed braid, not a sum over pairs. So the next step is to compare the action of whole braids for two, three, four and five nucleons, with spin as the other thread finds it, and not to look for further pair rules.

## Not claimed

- That positive words are forced. The paper's principle is stated for them, and it has words with inverse letters, such as the muon word.
- That no other rule stops at helium-4. Only the rules named here and in the earlier notes were tested.
- Any relation to the three-nucleon forces that the paper treats elsewhere (pion exchange, and a three-body term that is left undetermined). They are different constructions.

An independent review found the results to hold and asked for twelve corrections, which are made here. The corrected text was not reviewed again.
