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

**No, not as a derivation.** Two things are true, and the step between them fails.

- **True:** matter has 90 states that carry any charge, 15 × 3 × 2, with right-handed neutrinos left out.
- **True:** with the weights of one *joined* strand of degree 5, one generation has the character `[3][5]`.
- **Fails:** the factors `q^6 + 1 + q^-6` and `q^5 + q^-5` are not generations and antimatter. They come from `9 = 3 · 3` and `10 = 5 · 2` and hold without any physics. Read as weights of states they contradict the axioms. With the weights that the axioms allow, the sum is `6 [3][5]`. It agrees with `[9][10]` at `q = 1` only.

There is also a problem with the physics: what answers to an electric charge is the sum of the squared charges, and not the number of states (section 6).

The number of choices is nine, as before.

## 3. One generation (questions a and b)

**The identity** holds over every commutative ring (Lean `generation_character`). Its reason is general. Give the letters of `W` the line weight `q^-d` and those of `V` the weight `q^e`. Then the `d + e` letters form one string (Lean `string_of_letters`):

`q^e [d] + q^-d [e] = [d + e]`.

- **Is `6Y` the charge of the line?** Yes. S1 gives the charges `x = -2k` for `W` and `y = 3k` for `V` (`sm-constituents-complete`, item 2). For `k = 1` the charge of a state is `6Y`. The general form is `x = -d`, `y = e`, the same numbers as in the string.
- **Is `q^(6Y)` the weight of a quantum trace?** For the strands of the axioms, no:
  - No page fixes the dimension of the line. If a line and its dual have the same dimension, it is `1` or `-1` (`2027-01-02-pressure-with-two-braids.md`). Then the line adds no power of `q`, and one generation has the character `[3][2] + 2[3] + [2] + 1`. This is not a product of two q-integers.
  - Other closings are allowed (`pivotal-structures-torsor`). They give the line any weight. So `q^(6Y)` is possible, but chosen. Of the weights `q^(6kY)` with `k` from -8 to 8, only `k = 1` and `k = -1` give a product.
- **Joined.** For one strand of degree 5 the five letters have the weights `q^4, q^2, 1, q^-2, q^-4` by the usual trace. Then `q^(6Y)` is not a choice. But that is the joined strand, and the owner decided on a card to keep two strands.
- **Bound.** The unlike letters are not exchanged, and the loops are `[2]` and `[3]`, not `[5]`. Binding does give the line a power of `q`. By `strength_of_bound_line` a full turn of charge `n` round charge `n'` is `q^(n n'/15)`, in units of `6Y`, up to a root of 1. So `q^(6Y)` is the turn round a line of charge 15. No state of matter has this charge; the largest is 6.

**The `[3]` is not colour.** It comes from `5̄ + 10`: `[5] · (1 + q^2 + q^-2)`. For `n` letters in one string the charged even states number `2^(n-1) - 1`. From `n = 2` to 9 their character is a product of two q-integers larger than 1 only for `n = 5`; for `n = 3` it is `[3]` alone. So the product form is a special case, not a rule.

## 4. The steps 6 and 5 (question c)

**Where they come from.** For all `a`, `b`: `[ab] = [a] · [b]` with `q^a` in the second factor (Lean `gear`). So `[9] = [3] (q^6 + 1 + q^-6)` and `[10] = [5] (q^5 + q^-5)` (Lean `nine_ten`). Once one generation is `[3][5]`, the rest of `[9][10]` *must* be a sum of three terms times a sum of two terms. That only (6, 5) works among all steps up to 12 is the same fact. By D2 it is no evidence.

**Why they cannot be generations and antimatter in this model.**

1. *Generations.* S2 says: three equal copies. A weight that is the same for equal objects has no step between them. It gives the factor 3.
2. *Antimatter.* By S1 antimatter is the odd part, the dual. With the weights of section 3 one of the five letters has weight 1, and then the even and the odd part have the same character (Lean `even_eq_odd`). So antimatter gives `[3][5]` again, without a shift. The factor is 2.
3. *A common shift is impossible.* Suppose a weight multiplies over the levels of `W` and `V` and gives every charged matter state the same number. Then this number is 1 (Lean `no_common_shift`; the three positions `(2,0)`, `(0,2)`, `(2,2)` are enough). So no charge of any line can give `q^5` to all matter.

**Is there a page with such a step?** I searched the pages and notes for a step of `q^3`, `q^4`, `q^5` or `q^6` per generation or between matter and antimatter.

- *Twist.* The time operator has the value `q^6` on the adjoint of `W`. It tells colour states apart, not generations (`2027-01-02-nine-as-ticks-of-the-clock.md`). For a joined strand of degree 5 the adjoint has `q^10`. These are `2r` and `2n`; the same numbers stand in `gear` for general reasons.
- *Words of the leptons.* One generation costs a full turn of two weak strands. Its two values have the ratio `q^4`.
- *Vacuum choice.* It picks a letter of `V` and does not see generations.
- The owner's remark "one generation must cost q³" was tested before as a wish of the count, and no page supports it.

**The distance 5 between `V` and `W`.** A `V` letter and a `W` letter differ in line charge by `e + d = 5`. The two halves of `[10] = [5] (q^5 + q^-5)` are 10 apart. Both numbers are made from `n = d + e`, one is `n` and the other `2n`. So they have a common origin in the 5, but they are not the same step.

## 5. Three generations (question d)

An input. It is axiom S2. The conditional theorem about the ladder `T(2,2k)` needs a further premise. In this count the number 3 is used once, and its step is a choice on top of it.

## 6. What answers to a charge (question e)

**The objection holds, and it is the strongest one.** For a weight `u` raised to the charge, the sum over states is `χ(u)`.

- The *number of states* is `χ(1)`.
- The *answer of the vacuum* to a weak field is, at leading order, proportional to the second derivative of `χ` in `log u` at `u = 1`, the sum of the squared charges. It is multiplied by a logarithm of length, which ends at the mass of each particle (textbook).

These are different functions of the same character. For the electric charge of all matter states the first is 90 (84 charged) and the second is 32. In general, for the weights of `[m][n]` the sum of squares is `mn (m² + n² - 2)/3` and not `mn` (Lean `sum_sq_product`).

**Where does each state count once?**

| Quantity | Does each state count once? | Is it an electric coupling? |
|---|---|---|
| quantum trace | yes, with the weight of section 3 | no. It is the value of a closed loop, and no page makes it a coupling |
| energy of very hot matter | yes: 28 bosonic and 90 fermionic states, the latter with the factor 7/8, together 106.75 (textbook) | no. It is an energy, and it counts neutral particles too |
| open channels | only for charge 1; each channel has the weight `Q² e²/h` | the empty vacuum has no open channel (`2027-01-02-conductance-of-the-vacuum.md`) |
| index, in a field of `n` units | no, each charge `Q` counts `Q n` times | no |

The page `smc-supertrace-and-veltman` already has the number 90 as the number of fermionic states, for a sum that concerns the energy of the vacuum.

So the count has a place in physics, but it is the *energy*, not the response to a charge.

**The neutrino problem is serious.** The count contains the six neutrino states. They have no electric charge and do not answer to an electric field. It leaves out `W⁺` and `W⁻`, which do. And "any charge" is not applied evenly: before the vacuum's choice the gluons (16 states), the three weak carriers (6) and the Higgs doublet (4) carry a charge too. With them the number is 116. So one must say "matter only", and that is a further choice.

**Only electrically charged states.** 14 in one generation, 42 in three, 84 with antimatter. `W⁺` and `W⁻` with three spin states each add 6. That is **90 again**, and it is a correct count of charged elementary states. But:

- It is a different set of 90 states. Two different sets with the same number weaken both readings.
- *It has no graded form.* If matter keeps the weights of `[9][10]`, the six `W` states would have to replace the six neutrino states. These have the weights `±9, ±3, ±3`, or with the other place of `V` `±7, ±5, ±1`; if the step 5 has the other sign, `±15, ±9, ±3` or `±13, ±7, ±1`. A spin triplet and its opposite do not give this, for any shift up to 12, with or without weights for spin (script). Without the steps of section 4 the `W` states would need negative numbers.
- The `W` has the opposite sign in the response: its spin strengthens the charge.

**Confined states.** 72 of the 90 states are quarks. By the owner's principle the coupling at long distance does not see the inside of confined bodies (`2027-01-02-what-the-photon-sees.md`). This count needs them one by one.

## 7. Rivals with the number 90

1. All matter states with any charge, 15 × 3 × 2.
2. Electrically charged matter and `W⁺`, `W⁻`, 84 + 6.
3. Ordered pairs of the ten operators that add or remove a letter, 10 × 9 (`2027-01-02-ten-legs-of-one-generation.md`).
4. States of one unit of charge on the first nine levels of the quantum sphere. This one gives `[9][10]` for every `q`, but the cut at nine is put in.
5. The chain of curves, `n (n + 1)` for `n = 9`.

Only 4 and 5 have the right form in `q` without the steps of section 4. So number 1 is not better than they are.

## 8. The choices (question f)

| # | Choice | Comment |
|---|---|---|
| 1 | line weight `q^(6Y)` | needs a joined strand, or a special closing |
| 2 | matter only, no carriers and no Higgs | 116 otherwise |
| 3 | any charge, not the electric charge | neutrinos are counted |
| 4 | step `q^6` between generations | contradicts the equal copies of S2 |
| 5 | step `q^5` for matter, `q^-5` for antimatter | contradicts S1 with any weight that multiplies |
| 6 | each state counts once, not with its squared charge | against the known response |
| 7 | the strength is 1 over this number, with no further factor | no page |
| 8 | the value belongs to long distance, though confined and heavy states are counted | no page |
| 9 | the factor `q`, and its direction | not explained here either |

Leaving out the neutral state is *not* on the list. That state is the unit object, no force acts on it (`sm-grid-terms`), and a count of charged states leaves it out. The numbers 2, 3 and 3 are axioms.

Nine choices. The reading of the chain has nine as well, by the count in the work item, which I did not repeat. Here two of the nine, 4 and 5, contradict axioms. **So this reading should not replace the chain.**

*What would reopen it:* a page on which the three copies of S2 are told apart by a weight `q^6`, and a quantity of light in which every charged state counts the same.

## 9. What can be kept

- `[d + e] = q^e [d] + q^-d [e]`: the charges of S1 are exactly the shifts that make one string from the letters of two strands. This holds for all degrees. It is another form of the fact that the charges of S1 fit one joined strand.
- Matter and antimatter have the same character under this weight, for every `q`.

## 10. Checks and limits

- Lean: [`QOU/Electromagnetism/ChargedStatesOfMatter.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/ChargedStatesOfMatter.lean), eight theorems over commutative rings, groups or the integers, no `sorry`, no measured value.
- `python3 computations/audits/charged_states_of_matter.py`: integers only.
- By hand: the turn round charge 15, the places of the steps in section 4, the counts of bosons.
- The search for a step per generation went by words and formulas. It can miss a page that says it differently.
- **Literature.** The count 28 + 90 and 106.75 is standard (Kolb and Turner, *The Early Universe*, from memory; Husdal, *On effective degrees of freedom in the early universe*, arXiv 1609.04979, seen as a search result only). That `5̄ + 10` makes one generation: Georgi and Glashow 1974. The sum of squared charges in the response: any textbook on quantum electrodynamics. I found no source that connects `[9][10]` or a q-integer with the count of charged states (one search).
