# The action of whole braids for two to five nucleons (2027-01-02)

Bean qou-6ldx. Continues [the least-action passing rule](2027-01-02-least-action-passing-rule.md) and uses the weight of the note `2027-01-02-spin-from-the-action` (branch `claude/spin-from-the-action-2027-01-02`).
Research only: no page, definition or number changes. No measured value is used.

Status words: **exact** = exact characters of the symmetric group; **numeric** = floating point at the values of `q` named; **by hand** = a short argument here; **assumption** = not derived.

## Answer

**No choice tried gives the pattern of light nuclei,** in which a deuteron forms, neutrons alone do not, and the gain grows up to helium-4 and stops there. How it fails depends on the choices, and above all on one that the plan left unclear: **what nucleons standing apart are worth.**

- *Block rule:* the value of a braid is divided by that of the uncrossed braid, in the same block of all strands.
- *Product rule:* each separate piece has its own total spin and isospin, and the values of the pieces are multiplied.

| Choice | What happens |
|---|---|
| Crossings first, as the q-ILP has it | Nothing binds. Nucleons apart have no inserted crossing and win at once (by hand) |
| A price for each crossing, trace as cost, **block rule** | There is a range of prices at which a deuteron forms and two neutrons do not. At every price in it three neutrons form (numeric) |
| The same, **product rule**, all signs | Three neutrons form in the whole range at `q = 1.05` and `1.11`, but only by words with a trace near zero. At `1.16` not settled |
| The same, **product rule, only positive inserted crossings** | A deuteron forms, and no group of neutrons was found that does. But a third nucleon does not join the deuteron (`q = 1.11`), and four nucleons do not beat two deuterons (`q = 1.11`, one crossing in each junction) |
| A price, trace as weight | The range of prices moves up with the number of crossings allowed: no largest weight was found. Whether a third nucleon joins depends on the rule |
| Spin crosses in the same direction as isospin | The deuteron kind and two neutrons have the same values. No price separates them (by hand) |

**Why the block rule favours large groups.** The trace counts states, and each swap joins two closed strands into one, which lowers it by a large factor. In the block rule this factor grows with the number of strands, also of those that stand apart. For words with two crossings, spin and isospin change it by less than two at `q = 1.11`. So there the number of swaps and the size of the block decide more than which nucleons they are.

## Plan, written before the first run

**Words.** Nucleon `a` has the strands `3a, 3a+1, 3a+2` and its own word `(s s'⁻¹)³`. Nucleons stand in a row. Crossings are inserted only between neighbours, on the last strand of one and the first of the next. They may stand between any letters of the nucleon words.

- A junction has two inserted crossings with any signs, as in the 256 words for two nucleons. For three nucleons also one crossing in each of two junctions.
- Only inserted crossings are counted, called `n`.

**Value.** `V(w) = q^(−e/3) · colour(w) · isospin(w) · spin(w)`, with `e` the writhe, colour the character of the block `(A,A,A)`, isospin and spin the characters of the two-row blocks of total isospin and spin. Spin is read on the mirror word (*inverse*) and also on the word itself (*same*). Both are reported. `R(w) = V(w)/V(nucleons without inserted crossings)`, for the same totals. This is the trace over all states, not projected on nucleons.

**Totals.** Deuteron kind: spin 1, isospin 0. Two neutrons: 0, 1. Three nucleons: ½, ½. Four: 0, 0. Five: ½, ½.

**Choices, all reported, none selected by the result.**

| Choice | Options |
|---|---|
| Order of comparison | crossings first; or a price `t > 0` for each inserted crossing |
| Trace | cost: least `tⁿR`; weight: largest `t⁻ⁿR` |
| Signs | all; or only positive inserted crossings |
| Loops | without and with one factor `1/[2]` for each component, for isospin and for spin |
| Rows | only words whose rows are not negative: colour `(A,A,A)` and all two-row blocks, for isospin and for spin |

**Questions.** For which `t` does a deuteron form and two neutrons do not? For those `t`: does a third nucleon add to a deuteron, does a fourth give more than two deuterons, does a fifth add to four? Nucleons in separate pieces have the product of the values of the pieces.

**Values of q.** 1.05, 1.11, 1.16. Floating point.

**Added after the first run** (three nucleons, `q = 1.11`, and the exact values at `q = 1`), before any run with four nucleons: one swap in each junction passes the rows for three nucleons, so for four and five nucleons also one crossing in each junction is used. Also added: three and four neutrons, with spin ½ and 0, because two neutrons
unbound does not say that more neutrons are. These were not in the plan.

**Added after the independent review.** The plan states two rules that differ: `R` is divided by the value of the uncrossed braid in one block, and pieces are multiplied. At `q = 1.11` that block value is 14.0 times the product of the single nucleons for two nucleons, 1157 times for three with a proton, 1323 times for three neutrons, and 31445 and 65580 times for four. The first computation used the block rule
only. Section 1a has the product rule.

**Differences from the plan.** For spin in the same direction only the equality of the two pairs is used, and no other values are given; its framing factor was left out, which does not change the equality. The factor for components is given for trace as cost only. At `q = 1.05` and `1.16` three nucleons were computed with few crossings, and four and five not at all.

## 1. Two and three nucleons, trace as cost, block rule

Least `R` over all words of the plan that pass the rows. Spin inverse. A group forms when `tⁿR < 1`, where `n` is the number of inserted crossings.

| `q` | deuteron kind, `n = 2` | two neutrons, `n = 2` | three neutrons, `n = 2` | three nucleons with a proton, `n = 2` |
|---|---|---|---|---|
| 1.05 | 0.003206 | 0.004151 | 0.001051 | 0.000899 |
| 1.11 | 0.002188 | 0.003727 | 0.000780 | 0.000661 |
| 1.16 | 0.001534 | 0.003113 | 0.000482 | 0.000403 |

- **The range of prices** in which the deuteron kind forms and two neutrons do not is `268 < t² < 457` at `q = 1.11`.
- **Three neutrons** form for `t² < 1282`. So they form at every price at which a deuteron forms. One swap in each of two junctions is enough. It costs as many crossings as the deuteron, which needs two swaps in its one junction because a single swap fails the rows. That is true for two nucleons alone. With a third nucleon standing apart, one positive crossing passes, with `R = 0.0102`, or `0.0122` for neutrons, because the rows are read on the whole braid.
- The same holds at `q = 1.05` (241 to 312, three neutrons up to 951) and `q = 1.16` (321 to 652, up to 2076).
- **Only positive crossings,** `q = 1.11`: 184 to 457, three neutrons up to 799. Also at 1.05 and 1.16.
- **With one factor `1/[2]` for each component,** for isospin and spin: words with two swaps lose two components, so their values are multiplied by `[2]⁴`, about 16.4. The bounds from two crossings become 16.4 to 28.0. The words of two neutrons with four crossings reach 18.6, so the range is 18.6 to 28.0. Three neutrons form up to 78.
- To see that three neutrons form, one word is enough. So this does not depend on how many words were searched. It does depend on the rule. A swapped pair with the third neutron standing apart has almost the same value, 0.000794. So the small number is not a sign of a bond of three. That two neutrons do not form was checked for all words of the plan with two inserted crossings, and for a sample with four (562,000 evaluations at `q = 1.11`, 327,000 and 337,000 at the others): there they form only for `t < 8.7`, below the range.

**At `q = 1`** (exact). Here only the permutation matters. Two swaps give two nucleons `R = 1/225`, of either kind. For three nucleons they give `1/1029` with a proton and `1/882` for neutrons. These are values in different blocks: a swapped pair next to a nucleon standing apart has the same `1/1029` and `1/882`. With the product rule the values are `1/16` for two nucleons, `9/8` for three with a proton and `3/2` for three neutrons. So there two swaps can bind two nucleons and not three.

## 1a. The same with the product rule

A group forms for `t²` below the number in the table. Three nucleons with three crossings: all words with two and one in the junctions. Numeric; spin inverse.

| `q`, signs | deuteron kind | two neutrons | three neutrons, `n = 2` | three neutrons, `n = 3` |
|---|---|---|---|---|
| 1.05, all | 22.2 | 17.1 | 0.72 | 37.8 |
| 1.11, all | 32.6 | 20.1 | 0.97 | 297 |
| 1.16, all | 46.7 | 23.0 | 1.57 | 30.3 |
| 1.05, positive | 22.2 | 14.9 | 0.66 | 11.1 |
| 1.11, positive | 32.6 | 13.1 | 0.60 | 11.8 |
| 1.16, positive | 46.7 | 10.6 | 0.55 | 0.15 |

(For two neutrons with all signs the best of two and of four crossings, the latter by sample.)

- **Positive crossings only:** there is a range at each `q` in which a deuteron forms, and two and three neutrons do not. A sample of three-neutron words with four crossings found none that does.
- **But nothing larger forms.** At `q = 1.11` a third nucleon joins the deuteron only for `t² < 4.0`, below the range, which starts at 13.1. Four nucleons with one crossing in each junction beat two deuterons only for `t² > 59`, above the range, which ends at 32.6.
- **All signs:** three neutrons form by words with three crossings whose trace is near zero. At `1.16` they form up to 30.3 (35 in a sample with four crossings), and the range goes to 46.7.
- The separate values at `n = 2` with one swap in each junction bind no three nucleons, with or without a proton, in any of the ranges.

## 2. Trace as weight

Block rule, unless said otherwise.

Largest `R`, `q = 1.11`, spin inverse. A group forms when `R > tⁿ`.

- Two inserted crossings: deuteron kind 1.220, two neutrons 1.155. So for `1.155 < t² < 1.220` only the deuteron kind forms. The best words swap nothing.
- Four inserted crossings (sample): two neutrons reach 1.498, so they form for `t² < 1.224`. That covers the whole range of the line above. The deuteron kind reaches 1.666, so with up to four crossings the range is `1.224 < t² < 1.291`. At `q = 1.16` it also moves up as a whole. At `q = 1.05` it moves from 1.054–1.081 to 1.068–1.095.
- So the answer depends on how many crossings are allowed, and no natural limit was found.
- The best three-nucleon words with four inserted crossings have 1.303, and three neutrons 1.253 (sample of 289,000). At `t² > 1.155` they would need more than `1.220 · 1.155 = 1.409` to beat a deuteron and a nucleon apart. So with up to four crossings a third nucleon does not join. With the product rule it does, for `t² < 88`: `1507/t⁴` against `17.1/t²`.
- Only positive crossings, two of them: nothing binds for `t ≥ 1` at `q = 1.05` and `1.11`. At `1.16` two neutrons do, barely (1.0055), and the deuteron kind does not.

## 3. Three, four and five nucleons, trace as cost, block rule

Least `R` found, `q = 1.11`, spin inverse. The last column takes `t = 18`, a price inside the range, as an example only.

| Nucleons | `n` | words | with protons | neutrons only | `tⁿR`, with protons / neutrons |
|---|---|---|---|---|---|
| 2 | 2 | all | 0.00219 | 0.00373 | 0.71 / 1.21 |
| 2 | 4 | sample of 562,000 | 0.00037 | 0.00018 | 39 / 18 |
| 3 | 2 | all | 0.000661 | 0.000780 | 0.21 / 0.25 |
| 3 | 3 | all, with two and one | 8.8·10⁻⁸ | 1.5·10⁻⁷ | 0.0005 / 0.0009 |
| 4 | 3 | all, one in each junction | 2.3·10⁻⁷ | 3.7·10⁻⁷ | 0.0013 / 0.0021 |
| 3 | 4 | all, two in each junction, with a proton; neutrons by sample | 0.00035 | 0.00045 | 37 / 47 |
| 4 | 4 | sample of 5,200 | 6.8·10⁻¹⁰ | 4.0·10⁻⁹ | 0.00007 / 0.0004 |
| 4 | 6 | sample of 11,000 | 3.6·10⁻¹⁰ | 3.2·10⁻¹⁰ | 0.012 / 0.011 |
| 5 | 4 | sample of 65 | 1.8·10⁻⁷ | 3.8·10⁻⁷ | 0.019 / 0.040 |

- **Words with a trace near zero take over.** At `q = 1` some permutations pass the rows with a character that is exactly 0. Away from `q = 1` their values are small, and some are positive. A cost that is a product makes them the best, whatever the price in the range. So the least cost says which word is nearest to the edge of the rows, and not which is bound most. No sign was found that it settles.
- **So the questions on four and five nucleons have no good answer here.** Four nucleons cost less than two deuterons in the block rule. For five the sample is much too small to compare.
- **There is no stable preference for protons.** For the shortest words neutrons alone cost more, by a factor below two. For two nucleons with four crossings two neutrons have the lower value, and for three nucleons with three crossings neutrons are lower at `q = 1.05` and `1.16`.

## 4. Exclusion

The trace runs over all states of the strands, also over those that exclusion forbids. At `q = 1` and on allowed states only, every permutation acts by its sign. Then `R = 1` for every even word and `R = −1` for every odd word. If a negative trace is excluded, as the rows do, no price above 1 gives any bond (by hand). So at `q = 1` the cheapness of swaps comes only from forbidden states. For `q ≠ 1` the trace on allowed states was not computed: a definition is
needed first, because the states allowed for one pair are not one eigenspace of the crossing.

## 5. Choices each result uses

- *All results:* the weight with colour, isospin and spin, and its colour scale (N34); isospin goes with colour (N71); spin is a second label (**assumption**, a card is open); nucleons in one row, with crossings inserted only between neighbours; crossings inside nucleons are not counted; the trace is over all states and not projected on nucleons.
- *Three neutrons form:* trace as cost, a price for each crossing, and the block rule. *Only a deuteron forms:* the product rule and positive crossings. The price is an input in both.
- *The moving range:* trace as weight, and a price.
- *Nothing binds:* crossings first. This is the order of the q-ILP as written.

## 6. What this means

- Least action on whole braids, in the forms tried, does not bind nuclei in the observed pattern. With crossings first, nucleons apart are best. With a price, the result depends on how nucleons apart are valued, and no version gives helium-4.
- **Two things have to be settled before a price makes sense.** One is what separate pieces are worth. An action of two braids side by side should be the product of their actions. The block rule does not have this property: a nucleon that crosses nothing changes the value of a bond. The other is the object of the trace. At `q = 1` exclusion removes what makes swaps cheap. So the trace on allowed states, for `q ≠ 1`, has
  to be defined and tested. It may leave no bond at all.

## Not claimed

- That no form of the action works. Other junctions, words with more crossings, and the projected trace for three and more nucleons were not tested.
- That the q-ILP is derived from the categorical action. The note on spin lists this as a gap.
- That either rule for separate pieces is the right one. The product rule is named here because it is local, not because of what it binds.

An independent review reproduced the numbers of sections 1 and 2 with its own code, found that the first version did not see the difference between the two rules, and asked for fifteen corrections. They are made here. Most numbers for `q = 1.05` and `1.16` in section 1a are the reviewer's. The corrected text was not reviewed again.
