# Does [9][10] count the charged states of matter?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no comparison with a measured value.

Owner, relayed by the swarm manager: *"keep pushing, work the vacuum's own charged pairs. So [9][10] counts charged states,... yes that the |\chi_i| for charactre = charge states off fundametnla strnads"*.

The reading is the manager's. Notation: `[n] = q^(n-1) + q^(n-3) + … + q^(1-n)`. One generation without its neutral state has 15 states. Give each state the weight of its place in `V` and in `W`, and `q^(6Y)` for the line. Then

`[3][2]q + q^-4[3] + q^2[3] + q^-3[2] + q^6 = [3][5]`, and `[9][10] = [3][5] · (q^6 + 1 + q^-6) · (q^5 + q^-5)`.

The two last factors are read as three generations and as matter with antimatter.

## 1. Rules, fixed before the work

- **D1.** *Derived* means: from the axioms S0, S1, S2 and the definitions of the book. A weight is derived if a rule of the book gives it, and chosen if other values are allowed.
- **D2.** Each of the three factors is tested alone. An identity of polynomials that holds for a general reason, such as `[ab] = [a]_q [b]_(q^a)`, is no evidence for a reading of its factors.
- **D3.** General first: degrees `d`, `e`, any number of generations. A pattern that holds only for 2, 3, 3 is called a coincidence, unless a reason is given.
- **D4.** A weight for states must be the same for equal objects, and it must multiply when objects are put together. If a reading breaks one of the two, that is said.
- **D5.** The count is compared with what the vacuum does according to known physics: what answers to a charge, and with which weight.
- **D6.** Rivals with the same number 90 are listed, also those that contradict the reading.
- **D7.** All choices are counted, also the ones that come from the axioms. Nothing is chosen because of a number. No claim that alpha is derived.

*Not blind.* The target `[9][10]` and the two identities were known. By hand, while I wrote these rules, I saw that the steps 6 and 5 come from `[9]` and `[10]` alone, and that the weight `q^(6Y)` belongs to one joined strand of degree 5.

The rules were committed in 12af0f344f before the script, the Lean and the sections below.

## 2. Answer

**No.** The identity is right, and its reading as generations and antimatter is not derived. At `q = 1` a plain count remains: matter has 90 states with any charge, 15 × 3 × 2. What answers to an electric charge is not this number, but the sum of the squared charges.

## 3. The three factors

| Factor | What the axioms give | What the reading needs |
|---|---|---|
| one generation, 15 states | `[3][5]` at **half** steps (`q^(1/2)` for `q`), if the line has weight 1 | `[3][5]` at full steps: the line weighs `q^(6Y)` |
| three generations | 3, since S2 takes three *equal* copies | `q^6 + 1 + q^-6` |
| matter and antimatter | 2, since both have the same character | `q^5 + q^-5` |

**One generation.**
- The charge of the line is `6Y` by S1, in the unit `k = 1` of `sm-constituents-complete`.
- If the line has weight 1, the states add up to `[3][2] + 2[3] + [2] + 1`, which is `[3][5]` at half steps (Lean `generation_line_one`; found in the attack by the swarm W-FSC). With `q^(6Y)` it is `[3][5]` at full steps (Lean `generation_character`).
- No page gives the line the weight `q^(6Y)`. If a line and its dual have the same dimension, it is 1 or -1. Other closings are allowed (`pivotal-structures-torsor`), so the weight is possible, but a choice.
- It is the usual weight for *one joined strand* of degree 5. In general `q^e [d] + q^-d [e] = [d + e]` (Lean `string_of_letters`), and `-d`, `e` are the charges of S1. But the owner decided to keep two strands. For bound strands, a full turn round a line of charge `n'` gives `q^(6Y n'/15)`, up to a root of 1; so one would need a line of charge 15, and no state of matter has more than 6.

**The steps 6 and 5** carry no information. `[ab] = [a] [b]`, the second in `q^a`, holds for all `a`, `b` (Lean `gear`), and `9 = 3 · 3`, `10 = 5 · 2` (Lean `nine_ten`). Every split of 9 and 10 into divisors works like this.
- *Generations:* earlier notes already rejected this step (`nine-as-ticks-of-the-clock`, `nine-from-generations-and-charge-types`, `nine-as-a-body-of-weak-strands`, all 2027-01-02). The twist `q^6` of the adjoint of `W` tells colour states apart, not generations.
- *Antimatter:* under either weight one of the five letters has weight 1, and then matter and antimatter have the same character (Lean `even_eq_odd`). A weight that comes from the levels of `W` and `V` and is the same number on all charged matter is 1 (Lean `no_common_shift`).
- *A weight of the family does it, in one step* (found by the independent reader). Give generation `g` the weight `q^s` and its antimatter, the dual, `q^-s`. Then `[9][10]` comes out exactly for `|s| = 11, 5, 1`, that is `s = 11, 5, -1`. This weight multiplies and respects duals. Against it:
  1. It tells the three copies apart. If the copies count the same, every coefficient of the sum is a multiple of 3. The first coefficient of `[9][10]` is 1. So *no* weight that treats the copies alike gives `[9][10]`.
  2. The masses forbid it. One doublet and its dual, the Higgs field, give mass to the up and to the down quark (`sm-constituents-complete`, item 6). With the weight `h` of the doublet, `2s + h = 0` and `2s - h = 0`, so `s = 0`.
  3. The neutral state then has a weight too. Leaving it out becomes a choice.
- The line charges of a `V` and a `W` letter differ by `d + e = 5`. The two halves of `[10]` are 10 apart. Both come from `d + e`, but they are not the same step.

With the weights of the axioms the sum is 6 times `[3][5]` at half steps. It equals `[9][10]` at `q = 1` only.

**The number 3** of generations is an input, axiom S2.

## 4. What answers to a charge

For the sum over states `χ(u)` of `u^charge`, the number of states is `χ(1)`. The answer of the vacuum to a weak field goes with the second derivative of `χ` in `log u` at `u = 1`, the sum of `Q²`, times a logarithm of length (textbook). For matter these are 90 and 32.

- **Where each state counts once:** in the quantum trace, and in the energy of very hot matter (28 bosonic states and 7/8 of 90 fermionic ones, together 106.75, textbook). Neither is a coupling. An open channel counts `Q²`, and the empty vacuum has none (`2027-01-02-conductance-of-the-vacuum.md`).
- **Neutrinos** are six of the 90. They have no electric charge. For alpha this is a serious objection.
- **"Any charge"** is not used evenly. Before the vacuum's choice the gluons (16 states), the weak carriers (6) and the Higgs doublet (4) have a charge too. With them the number is 116, if a charge of any of the three forces counts and all states of a carrier are taken, also its neutral ones.
- **Only electric charge:** 84 states of matter and antimatter, and 6 of `W⁺` and `W⁻`, are 90 again. This is a true count of a *different* set, which weakens both readings. It has no graded form that I could find: with the weights of `[9][10]` the six `W` states cannot take the places of the six neutrino states, for any shift up to 12 (script).
- **Confined states:** 72 of the 90 are quarks. By the owner's principle a coupling at long distance does not see them one by one (`2027-01-02-what-the-photon-sees.md`).

## 5. The curves on Bring's surface

Question of the manager: the 20 shortest curves carry the states with two letters, and the next 30 those with one letter (`2027-01-02-curves-as-states-of-one-generation.md`). Is this a second source for "15 and not 16", and for three generations?

- **The neutral state** is on none of these 50 curves, since all have a nonzero value of the sum field. But this is no independent source. That state has no letter, so it can only belong to a curve with value zero. Such curves exist on every surface of this genus: each curve that cuts the surface in two has the value zero. They are left out because one stops after the second length, and that is a choice.
- **Three generations: no.** Each two-letter state has 2 curves, each one-letter state has 6. Three equal copies need the same number for all. The ratio 3 is a property of how the symmetry moves the curves: 20 curves over 10 pairs of letters, 30 over 5 letters. It makes three down antiquarks for one up antiquark, and not three generations.

## 6. Choices

1. The line weighs `q^(6Y)`.
2. Matter only, no carriers and no Higgs.
3. Any charge, not the electric charge.
4. The family weight `q^11, q^5, q^-1`, which gives both steps. It is excluded by the masses, and it is against equal copies.
5. The neutral state is left out although it then has a weight.
6. Each state counts once, not with its squared charge.
7. The strength is 1 over this number, without a further factor.
8. The value belongs to long distance, though confined and heavy states are counted.
9. The factor `q` and its direction.

Nine, as many as the chain of curves has by the count in the work item. Choices 3 and 6 have one cure: with squared electric charges the neutrinos drop out by themselves. **This reading should not replace the chain.**

*What would reopen it:* a page that tells the three copies apart by `q^6`, and a quantity of light in which every charged state counts the same.

## 7. Checks and limits

- Lean: [`QOU/Electromagnetism/ChargedStatesOfMatter.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/ChargedStatesOfMatter.lean), nine theorems, no `sorry`, no measured value. Script: `computations/audits/charged_states_of_matter.py`, exact.
- By hand: the turn round charge 15, the counts of bosons, section 5 (from the numbers of the cited note, not computed again).
- I searched the pages and notes by words and formulas for a step per generation. This can miss a page that says it differently.
- A first version of this note said that the sum with weight 1 for the line is no product. That was wrong: I had not tried half steps.
- **Literature.** 28, 90 and 106.75: standard (Kolb and Turner, *The Early Universe*, from memory; Husdal, arXiv 1609.04979, seen as a search result only). One generation as `5̄ + 10`: Georgi and Glashow 1974. I found no source that connects q-integers with the count of charged states (one search).
