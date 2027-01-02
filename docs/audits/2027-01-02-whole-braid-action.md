# The action of whole braids for two to five nucleons (2027-01-02)

Bean qou-6ldx. Continues [the least-action passing rule](2027-01-02-least-action-passing-rule.md) and uses the weight of the note `2027-01-02-spin-from-the-action` (branch `claude/spin-from-the-action-2027-01-02`).
Research only: no page, definition or number changes. No measured value is used.

Status words: **exact** = exact characters of the symmetric group; **numeric** = floating point at the values of `q` named; **by hand** = a short argument here; **assumption** = not derived.

## Answer

**No choice tried gives the pattern of light nuclei,** in which a deuteron forms, neutrons alone do not, and the gain stops at helium-4. The reason differs with the choice.

| Choice | What happens |
|---|---|
| Crossings first, as the q-ILP has it | Nothing binds. Nucleons apart have no inserted crossing and win at once (by hand) |
| A price for each crossing, trace as cost | There is a range of prices at which a deuteron forms and two neutrons do not. At every price in it **three neutrons form** (numeric) |
| A price, trace as weight | There is such a range, but it moves up with the number of crossings allowed: no largest weight was found. With up to four crossings a third nucleon does not join (numeric, `q = 1.11`) |
| Spin crosses in the same direction as isospin | The deuteron kind and two neutrons have the same values. No price separates them (by hand) |
| Only positive inserted crossings | Trace as cost: as above. Trace as weight, inverse spin: nothing binds for `t ≥ 1`, with two inserted crossings |
| A factor `1/[2]` for each component | Moves the range of prices. Three neutrons still form in it |

**Why.** The trace counts states. Each swap joins two closed strands into one, and that lowers the trace by a large factor, for neutrons almost as much as for protons and neutrons. Spin and isospin change this factor by less than two at `q = 1.11`. So what decides is the number of swaps that a group of nucleons can make, and not which nucleons they are.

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

## 1. Two and three nucleons, trace as cost

Least `R` over all words of the plan that pass the rows. Spin inverse. A group forms when `tⁿR < 1`, where `n` is the number of inserted crossings.

| `q` | deuteron kind, `n = 2` | two neutrons, `n = 2` | three neutrons, `n = 2` | three nucleons with a proton, `n = 2` |
|---|---|---|---|---|
| 1.05 | 0.003206 | 0.004151 | 0.001051 | 0.000899 |
| 1.11 | 0.002188 | 0.003727 | 0.000780 | 0.000661 |
| 1.16 | 0.001534 | 0.003113 | 0.000482 | 0.000403 |

- **The range of prices** in which the deuteron kind forms and two neutrons do not is `268 < t² < 457` at `q = 1.11`.
- **Three neutrons** form for `t² < 1282`. So they form at every price at which a deuteron forms. One swap in each of two junctions is enough. It costs as many crossings as the deuteron, which needs two swaps in its one junction because a single swap fails the rows.
- The same holds at `q = 1.05` (241 to 312, three neutrons up to 951) and `q = 1.16` (321 to 652, up to 2076).
- **Only positive crossings,** `q = 1.11`: 184 to 457, three neutrons up to 799. Also at 1.05 and 1.16.
- **With one factor `1/[2]` for each component,** for isospin and spin: the values in the table are for words that lose two components, so each is multiplied by `[2]⁴`, about 16.4. All the bounds on `t²` are divided by it.
- To see that three neutrons form, one word is enough. So this does not depend on how many words were searched. That two neutrons do not form was checked for all words of the plan with two inserted crossings, and for a sample with four (562,000 evaluations at `q = 1.11`, 327,000 and 337,000 at the others): there they form only for `t < 8.7`, below the range.

**At `q = 1`** (exact). Here only the permutation matters. Two swaps give two nucleons `R = 1/225`, of either kind. For three nucleons they give `1/1029` with a proton and `1/882` for neutrons. So three form more easily than two.

## 2. Trace as weight

Largest `R`, `q = 1.11`, spin inverse. A group forms when `R > tⁿ`.

- Two inserted crossings: deuteron kind 1.220, two neutrons 1.155. So for `1.155 < t² < 1.220` only the deuteron kind forms. The best words swap nothing.
- Four inserted crossings (sample): two neutrons reach 1.498, so they form for `t² < 1.224`. That covers the whole range of the line above. The deuteron kind reaches 1.666, so with up to four crossings the range is `1.224 < t² < 1.291`. At `q = 1.16` it also moves up as a whole. At `q = 1.05` it moves from 1.054–1.081 to 1.068–1.095.
- So the answer depends on how many crossings are allowed, and no natural limit was found.
- The best three-nucleon words with four inserted crossings have 1.303, and three neutrons 1.253 (sample of 289,000). At `t² > 1.155` they would need more than `1.220 · 1.155 = 1.409` to beat a deuteron and a nucleon apart. So with up to four crossings a third nucleon does not join.

## 3. Three, four and five nucleons, trace as cost

Least `R` found, `q = 1.11`, spin inverse. The last column takes `t = 18`, a price inside the range, as an example only.

| Nucleons | `n` | words | with protons | neutrons only | `tⁿR`, with protons / neutrons |
|---|---|---|---|---|---|
| 2 | 2 | all | 0.00219 | 0.00373 | 0.71 / 1.21 |
| 3 | 2 | all | 0.000661 | 0.000780 | 0.21 / 0.25 |
| 3 | 3 | all, with two and one | 8.8·10⁻⁸ | 1.5·10⁻⁷ | 0.0005 / 0.0009 |
| 4 | 3 | all, one in each junction | 2.3·10⁻⁷ | 3.7·10⁻⁷ | 0.0013 / 0.0021 |
| 4 | 4 | sample of 5,200 | 6.8·10⁻¹⁰ | 4.0·10⁻⁹ | 0.00007 / 0.0004 |
| 5 | 4 | sample of 65 | 1.8·10⁻⁷ | 3.8·10⁻⁷ | 0.019 / 0.040 |

- **Words with a trace near zero take over.** At `q = 1` some permutations pass the rows with a character that is exactly 0. Away from `q = 1` their values are small, and some are positive. A cost that is a product makes them the best, whatever the price in the range. So the least cost says which word is nearest to the edge of the rows, and not which is bound most. No sign was found that it settles.
- **So the questions on four and five nucleons have no good answer here.** Four nucleons cost less than two deuterons in the sample. For five the sample is much too small to compare.
- With the same number of crossings, neutrons alone always cost more than nucleons with protons, by a factor below two in the exhaustive rows. That preference has the right direction, and it is too weak.

## 4. Exclusion

The trace runs over all states of the strands, also over those that exclusion forbids. At `q = 1` and on allowed states only, every permutation acts by its sign. Then `R = 1` for every even word, and no price above 1 gives any bond (by hand). So at `q = 1` the cheapness of swaps comes only from forbidden states. For `q ≠ 1` the trace on allowed states was not computed: a definition is
needed first, because the states allowed for one pair are not one eigenspace of the crossing.

## 5. Choices each result uses

- *All results:* the weight with colour, isospin and spin, and its colour scale (N34); isospin goes with colour (N71); spin is a second label (**assumption**, a card is open); nucleons in one row, with crossings inserted only between neighbours; crossings inside nucleons are not counted; the trace is over all states and not projected on nucleons.
- *Three neutrons form:* trace as cost, and a price for each crossing. The price is an input.
- *The moving range:* trace as weight, and a price.
- *Nothing binds:* crossings first. This is the order of the q-ILP as written.

## 6. What this means

- Least action on whole braids, in the forms the paper suggests, does not bind nuclei in the observed pattern. Crossings come first, and then nucleons apart are best. With a price instead, the trace over all states favours larger groups of any kind.
- **The next thing to settle is the object of the trace,** and not the price. The exclusion of section 4 removes exactly what makes swaps cheap. So the trace on allowed states, for `q ≠ 1`, is the version to define and test. It may leave no bond at all.

## Not claimed

- That no form of the action works. Other junctions, words with more crossings, and the projected trace for three and more nucleons were not tested.
- That the q-ILP is derived from the categorical action. The note on spin lists this as a gap.
