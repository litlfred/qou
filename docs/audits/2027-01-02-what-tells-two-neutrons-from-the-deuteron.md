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

1. **Yes, q ≠ 1 can split the two, and it does not need colour.** Isospin turns with the clock and spin against it. If the energy is the distance of the turn from the vacuum's turn 1 (A2), the deuteron gains more than two neutrons by q⁴ + q⁻⁴ − 2. This is zero at q = 1.
2. **Two neutrons are less bound, not unbound.** Near q = 1.11 they gain 0.11 and the deuteron 0.29. They come unbound only above q ≈ 1.218.
3. **The stop at helium-4 stays,** and so does the order of deuteron, tritium and helium-4. This holds for every reading in which spin one costs something.
4. **It rests on one new premise:** energy is the distance of the turn from 1, and not its exponent. With the exponent the tie stays.
5. **The colour lead gives a split with the same sign, but not in this energy.** It acts through exchanged quarks. There both pairs are strongly favoured, two neutrons a little less.
6. **Exclusion is still a problem.** At q ≠ 1 the nucleons of this model have no allowed states together. So the stop at helium-4 uses exclusion at q = 1 and the split uses q ≠ 1.

## 3. The general form

Let isospin ½ and 1 cost a₁ and a₂, spin ½ and 1 cost b₁ and b₂, and label zero cost nothing. All costs are energies above the vacuum, so they are not negative. Then the gains are:

| | gain |
|---|---|
| deuteron | 2(a₁ + b₁) − b₂ |
| two neutrons | 2(a₁ + b₁) − a₂ |
| tritium | 2(a₁ + b₁) |
| helium-4 | 4(a₁ + b₁) |
| a fifth nucleon adds | 0, if larger labels do not cost less |

- The split is a₂ − b₂ (Lean `split`).
- Tritium gains more than the deuteron, and helium-4 more than two deuterons, exactly when b₂ > 0 (Lean `pattern`).
- Two neutrons are unbound exactly when a₂ ≥ 2(a₁ + b₁): isospin one must cost at least as much as two nucleons above the vacuum.

If both labels use one function f of the turn, then a₂ = f(q⁴) and b₂ = f(q⁻⁴). So the split is f(q⁴) − f(q⁻⁴). It is zero at q = 1 and changes sign under q → 1/q.

**Near q = 1 such an energy cannot bind one and not the other.** Suppose f(q^z) behaves like c|hz|^p for small h = ln q. Then both pairs gain 4 · (3/2)^p − 4^p in leading order. Both are bound for p < 1.41 and neither for p > 1.41. A difference in binding needs q away from 1.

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
- **A3** is the mirror of A2. The time calculus says that the clock run backwards is again a clock. So the sign rests on the clock that the universe has, in which isospin turns by a positive power of q > 1. N71 gives isospin its direction, and N77 gives spin the opposite one. With these the sign is that of A2.
- **A4 and A5** do not give a bond rule. In A4 tritium is bound and no pair is. In A5 a nucleon is already at the vacuum.

**What is chosen in A2.** That the energy is the distance of the turn from 1. Then the turn of spin one counts a little less than that of isospin one, because 1 − q⁻⁴ is less than q⁴ − 1. In the letters of the closing note the ratio of spin to isospin for label one is q⁻⁴, about 0.66 at q = 1.11.

## 5. Colour

**In the energy above the vacuum colour gives nothing.** A nucleon is closed in colour. So its colour turn is 1, and so is the colour meeting of two nucleons. This holds for every q.

**Through exchanged quarks it does (C1).** The exact formulas of the action note give the least action over the 256 words, divided by that of no exchange:

| q | deuteron kind | two neutrons | difference |
|---|---|---|---|
| 1 | 0.01235 = 1/81 | 0.01235 | 0 |
| 1.005 | 0.01178 | 0.01220 | 0.00042 |
| 1.05 | 0.00790 | 0.01144 | 0.0035 |
| 1.11 | 0.00503 | 0.00951 | 0.0045 |
| 1.18 | 0.00296 | 0.00545 | 0.0025 |

- *Size.* For small h the least values are 1/81 − (28/243)h and 1/81 − (8/243)h. So the split is (20/243)h, of first order. It comes with the sign that favours the deuteron.
- *Unbound?* No. No exchange has the value 1. As a cost, the exchange lowers the action of both pairs by a factor of 80 or more. So two neutrons are only less favoured, and by little.
- *The stop at helium-4.* It does not come from this. Two pairs next to each other multiply their values, so more nucleons always lower the action further. `2027-01-02-q-ilp-order-of-comparison.md` found without colour that nothing stops growth. With colour, three or more nucleons were not computed.

**With exclusion (C2) the colour split is gone.** At q = 1, on the states that exclusion allows, a word acts by its sign only, the same for both pairs (`prop:braid-on-allowed-states`). For q > 0 other than 1, with colour, isospin and spin crossing separately, no state of two nucleons is allowed (`2027-01-02-action-on-allowed-states.md`, section 5). So the colour split lives on states that exclusion forbids, and the stop at helium-4 needs exclusion. The two do not go together as the paper stands.

## 6. What is left

1. *Energy is the distance of the turn from 1* (A2). New. It replaces "the exponent, whatever its direction" of the closing note, and agrees with it for q near 1.
2. The unit, one number.
3. A cell closes when it is a singlet in every label, in one space state.
4. Exclusion taken at q = 1 while the turns have q ≠ 1. This is a gap and not only a choice.
5. N71 and N77, already named in the paper.

And what does not fit: near q = 1.11 two neutrons still gain something. No measured value was used to find this, and none to choose A2. I list A2 because it is the simplest distance from the vacuum that sees the direction of a turn. A derivation of the energy from the action would have to decide between A1 and A2.

## 7. Lean and scripts

`QOU/Nuclear/TurnDistanceSplit.lean`. By hand: the statement near q = 1, and the small h expansions. Script `colour_split.py` in the project folder `nuclear-bond-gain/vacuum` evaluates the formulas printed by `computations/probes/q_ilp_spin/colour_kinds.py`.
