# What tells two neutrons from the deuteron when q is not 1?

**Thread:** Find what pays for a nuclear bond. **Date:** 2027-01-02. **Before this:** `2027-01-02-which-strand-closes-to-the-vacuum.md` ("the closing note") and `2027-01-02-spin-from-the-action.md` ("the action note"). Notes and Lean only: no page, number or named choice changes.

## 1. Plan (written before the work)

**Known before.** The closing note: an energy that is symmetric in isospin and spin ties the two. The action note: with colour, and for 1 < q ≤ 1.18, the least full-trace action over the 256 words that swap two strands by two crossings is lower for the deuteron kind, and the difference is zero at q = 1. Another note of today: least action also joins two neutrons.

**Question.** Does q ≠ 1 split the two inside the energy above the vacuum? With which sign and size? Is the stop at helium-4 kept? Are two neutrons unbound or only less bound?

**Setting.** q > 1. Isospin has the full turn q^x with x = 2T(T + 1). Spin crosses the inverse way (N77), so its turn is q^(−y) with y = 2S(S + 1). A nucleon is closed in colour.

**Readings of "energy above the vacuum", none chosen by the result.**

- *A1.* The size of the exponent, x + y.
- *A2.* The distance of the turn from 1, label by label: |q^x − 1| + |q^(−y) − 1|.
- *A3.* The same with the clock run backwards: |q^(−x) − 1| + |q^y − 1|.
- *A4.* The form that does not change under q → 1/q: (q^x + q^(−x) − 2) + (q^y + q^(−y) − 2).
- *A5.* One turn for the whole nucleon: |q^(x − y) − 1|.
- *C1.* Colour through exchanged quarks: the least full-trace action over the 256 words, divided by that of no exchange, as a cost.
- *C2.* Colour together with exclusion: the same on the states that exclusion allows.

**What is asked of each.** The gains for two to five nucleons, the split, its first order in h = ln q, and the values at the paper's q, near 1.11. No measured binding is used and no q is chosen by the result.

## 2. Results in short

1. **q ≠ 1 can split the two without colour, but the sign is not derived.** Isospin and spin turn in opposite directions (N77). An energy that sees the direction of a turn then treats them differently. The readings disagree: A2 favours the deuteron, A3 favours two neutrons, A1 and A4 tie, and A5 binds neither.
2. **In A2 two neutrons are less bound, not unbound.** At q = 1.11 they gain 0.11 and the deuteron 0.29. They come unbound only above q ≈ 1.218. The split is q⁴ + q⁻⁴ − 2, zero at q = 1.
3. **The stop at helium-4 stays in A1, A2 and A3,** with tritium above the deuteron and helium-4 above two deuterons. It uses exclusion in one space state.
4. **A2 needs new premises** (section 6), and one of them decides the sign. So this is a possible split and not a derived one.
5. **The colour lead is a different quantity.** With the action as a cost and crossings free, exchange lowers the action for both pairs, and more for the deuteron kind. In the order the q-ILP uses, crossings come first and neither pair joins.
6. **Exclusion is still a problem.** With colour, isospin and spin crossing separately, and states that the crossings keep, no state of two nucleons is allowed at q ≠ 1.

## 3. The general form

*Setting.* One space state and exclusion, so a piece has at most four nucleons and only the labels 0, ½ and 1. Isospin ½ and 1 cost a₁ and a₂, spin ½ and 1 cost b₁ and b₂, label zero costs nothing, and the costs of isospin and spin are added. No cost is negative.

| | gain |
|---|---|
| deuteron | 2(a₁ + b₁) − b₂ |
| two neutrons | 2(a₁ + b₁) − a₂ |
| tritium | 2(a₁ + b₁) |
| helium-4 | 4(a₁ + b₁) |
| a fifth nucleon adds | 0 |

- The split is a₂ − b₂ (Lean `split`).
- Tritium gains more than the deuteron, and helium-4 more than two deuterons, exactly when b₂ > 0 (Lean `pattern`).
- Two neutrons are unbound exactly when a₂ ≥ 2(a₁ + b₁).
- Five nucleons always leave a piece with an odd number, which costs at least a₁ + b₁. So they gain no more than helium-4.

If both labels use one function f of the turn, the split is f(q⁴) − f(q⁻⁴). It is zero at q = 1 and changes sign under q → 1/q.

**Near q = 1, if f costs the same for both directions in leading order, it cannot bind one pair and not the other.** Suppose f(q^z) is c|hz|^p in leading order for small h = ln q, with the same c and p for both signs of z. Then both pairs gain c|h|^p (4 · (3/2)^p − 4^p). Both are bound for p below ln 4 / ln(8/3) ≈ 1.413, and neither above. With different constants for the two directions this does not hold.

## 4. The readings

Gains at q = 1.11, each in its own unit:

| | deuteron | two neutrons | tritium | helium-4 | split for small h |
|---|---|---|---|---|---|
| A1, exponent | 2 | 2 | 6 | 12 | 0 for every q |
| A2, distance from 1 | 0.288 | 0.111 | 0.629 | 1.257 | 16h² |
| A3, clock backwards | 0.111 | 0.288 | 0.629 | 1.257 | −16h² |
| A4, unchanged under q → 1/q | −0.079 | −0.079 | 0.098 | 0.196 | 0 for every q |
| A5, one turn for the nucleon | −0.341 | −0.518 | 0 | 0 | 16h² |

- **A2.** The split is (q² − q⁻²)², exactly (Lean `split_square`, with u² = q). The deuteron is bound for every q > 1 (`deuteron_bound`). Two neutrons are bound for 1 < q ≤ 6/5 (`neutrons_bound`) and not when q⁴ ≥ q + 1, so not for q ≥ 1.221 (`neutrons_unbound`). The numerical limit is q = 1.2179. At small h the gains are 2h for both pairs, 6h for tritium and 12h for helium-4, the same 1 : 3 : 6 as in A1.
- **A3** also has a second reading, with the clock not reversed: the distance |1 − 1/t| of the vacuum from the turn t, measured in units of the turn. It gives the same column. The symmetric distance |t^½ − t^(−½)| gives a tie, 0.206 each.
- **So the sign has two inputs.** One is the direction of the clock. With the convention that the positive crossing has ratio q² and q > 1, isospin has a positive exponent, and N77 then makes that of spin negative. `categorical-time` says that the direction of time is separate data, given by the order on braid words. The other input is how a distance from 1 is measured. Neither N71 nor N77 fixes it.
- **Earlier notes of today have the other sign.** In `2027-01-02-least-action-passing-rule.md` two neutrons are the stronger pair for the positive direction of N71, and `2027-01-02-whole-nucleon-exchange-at-one.md` says that the direction is a choice. They use other energies. It shows again that the direction alone does not decide.
- **A4 and A5** give no bond rule. In A4 tritium is bound and no pair is. In A5 one nucleon is already at the vacuum.

In A2 the cost of spin against that of isospin is q⁻⁴ for label one (0.66 at q = 1.11) and q^(−3/2) for label ½ (0.86). The closing note used one weight for both labels. So its limit of one third does not carry over.

## 5. Colour

**In the energy above the vacuum colour gives nothing.** A nucleon is closed in colour. So its colour turn is 1, and so is the colour meeting of two nucleons. This holds for every q.

**Through exchanged quarks it does (C1).** *Setting.* The trace is a cost and crossings are free. This is not the order of the q-ILP, which compares crossings first; there two nucleons apart come first. The words are the 256 that swap two strands by two crossings. They pass the constraint rows up to q = 1.18. The least action, divided by that of no exchange:

| q | deuteron kind | two neutrons | ratio |
|---|---|---|---|
| 1 | 0.01235 = 1/81 | 0.01235 | 1 |
| 1.005 | 0.01178 | 0.01220 | 1.04 |
| 1.05 | 0.00790 | 0.01144 | 1.45 |
| 1.11 | 0.00503 | 0.00951 | 1.89 |
| 1.18 | 0.00296 | 0.00545 | 1.84 |

- *Size.* For small h the least values are 1/81 − (28/243)h and 1/81 − (8/243)h. So the difference is (20/243)h, of first order. For two neutrons another word is the least one from about q = 1.05 on.
- *The sign depends on the set of words.* The 384 words that move three strands in a cycle fail the constraint rows. With them the least values at q = 1.11 would be 0.0050 and 0.0039, and two neutrons would be lower.
- *Unbound?* No exchange has the value 1. So with free crossings both pairs join. If each crossing multiplies the action by a price t, two neutrons join at q = 1.11 only for t² < 105 and the deuteron kind for t² < 199. A price between 10.3 and 14.1 would join only the deuteron kind. The paper fixes no such price, and I do not choose one.
- *The stop at helium-4.* It does not come from this. Two separate pairs multiply their values, so with free crossings more nucleons lower the action further. At q = 1, with the trace alone, `2027-01-02-q-ilp-order-of-comparison.md` found no stop for up to ten nucleons. With colour, three or more nucleons were not computed.

**With exclusion (C2) there is no value to compare.** At q = 1 there is no split to begin with: on the states that exclusion allows a word acts by its sign only (`prop:braid-on-allowed-states`). At q ≠ 1, in the reading of `2027-01-02-action-on-allowed-states.md` with three separate crossings that keep the allowed states, no state of two nucleons is allowed, so the mean is not defined. With one strand of rank 12 there are allowed states. But then a word is again seen only by its signed number of crossings, and proton and neutron are not told apart.

So the colour split lives on states that exclusion forbids, and the stop at helium-4 needs exclusion. As the paper stands the two do not go together.

## 6. What A2 needs

1. Energy is the distance of a turn t from 1, measured as |t − 1|. This decides the sign.
2. The turn is split into an isospin part and a spin part, each with its own distance, in the same unit, and the two are added. The clock of a nucleon gives only their product, and read literally that is A5.
3. A fixed clock, in which isospin turns by q^(2T(T+1)). In the first note a change of clock dropped out of the gain. In |t − 1| it does not. Also, the gain is then no longer minus the exponent of the meeting, except for small h.
4. The unit, one number.
5. A cell closes when it is a singlet in every label, in one space state.
6. Exclusion taken at q = 1 while the turns have q ≠ 1. This is a gap and not only a choice.
7. N71 and N77, already named in the paper.

With the exponent (A1) premise 3 is not needed, and the tie stays. No measured value was used, and none of the readings is chosen here. What would decide is a derivation of the energy from the action: it must say how a turn becomes an energy.

## 7. Lean and scripts

`QOU/Nuclear/TurnDistanceSplit.lean`: the split, `pattern`, and for A2 the exact split and the ranges, starting from the four costs as given. By hand: which nucleus has which labels, the fifth nucleon, the criterion for two neutrons, the change of sign, the readings A3 to A5, the statement near q = 1 and the small h expansions. Numerical: the limit 1.2179 and the tables. Script `colour_split.py` in the project folder `nuclear-bond-gain/vacuum` evaluates the formulas printed by `computations/probes/q_ilp_spin/colour_kinds.py`. The values for the 384 cyclic words were computed by the reviewer.

Reviewed once by an independent reader, corrected, and not read again.
