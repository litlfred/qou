# T(2,9) and T(3,5): the simplest ribbon between them, and products through SU(2)

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no definition, no comparison with a measured value.

Owner, 2027-01-02 16:32Z, in the session of the swarm manager: *"T(2,9), T(3,5)-->what is simplest ribbon that intertwines, or can we do something liek semidirect produt via su2 and that gives [9][10]?"*

## 1. Rules, committed before the calculation

- **R1. Check first.** The four results sent by the swarm manager are checked again, and the finite parts are proved in Lean.
- **R2. What counts as a rule.** A rule is one definition that applies in the same words to every finite subgroup of SU(2), or to every torus knot, and does not mention 9 or 10. It is applied to both members of the pair: the cyclic group Z_9 with T(2,9), the binary icosahedral group 2I with T(3,5). "9 from the first group, 10 from the second by another definition" is not a rule.
- **R3. The list of rules is fixed here**, and every result is reported. For groups: order; number of irreducible representations; sum of their dimensions; largest order of an element; exponent; the smallest n such that the character of the n-dimensional representation of SU(2) vanishes on every element other than 1 and -1. For knots: crossing number; letters in the shortest positive braid; braid index; determinant; rank of the Seifert form; Coxeter number of that form; sum of the exponents of the singularity x^2 + y^p + z^q.
- **R4. Products.** For a semidirect product: list all actions of one group on the other. For an amalgamated product: use the known theorem on elements of finite order. A product answers the question only if 9 and 10 come out by a rule in the sense of R2.
- **R5. The regular representation.** "The restriction of one irreducible representation of SU(2) is the regular representation" is tested for both groups in the same words. If it fails for 2I, the nearest rule that works for both is stated, with its number.
- **R6. Light.** State whether a page gives light a reason to count these states. What was searched is named.
- **R7.** No result is preferred because it gives 9 and 10. No number is compared with a measured one.

*What was known before these rules:* the four results of the manager; that crossing numbers and largest orders give 9 and 10; and, by hand while reading the question, that every action of Z_9 on 2I is by inner automorphisms and that the last group rule of R3 gives 30 for 2I. So these two are checks and not predictions.

## 2. Answer

1. **The simplest oriented ribbon has two bands: one comes off and one goes on.** In between is T(2,8). One band is never enough, because it changes the number of components. The surface between the two knots has genus one, and genus zero is impossible.
2. **A semidirect product through SU(2) exists and is the direct product in disguise.** If a group acts by conjugation, N ⋊ H is isomorphic to N × H (Lean). Its representations contain one of quantum dimension [9][10]. They also contain [m][n] for every other pair, and nothing in the product singles out 9 and 10.
3. **One rule for both groups does not give 9 and 10**, with one exception: the largest order of an element. That rule is a choice, like the crossing numbers of N76. The rule closest to "nine states are the regular representation" gives **9 and 30**.

So this does not derive [9][10]. N76 stays a choice.

## 3. Check of the four results (R1)

| Result sent | Verdict | How |
|---|---|---|
| (ab)^5 is conjugate to a b a² b a⁴ b; without the second b it is conjugate to a⁸b | holds | Lean, in every group with aba = bab: `torus_three_five_conj`, `one_letter_less` |
| One more a gives a⁹b, which closes to T(2,9) | holds | immediate; the last b only joins the third strand |
| No surface of genus zero | holds | Υ(1) = −3 for T(3,5) and −4 for T(2,9), by hand from the semigroups ⟨3,5⟩ and ⟨2,9⟩; Υ(1) is additive and bounds the genus (Ozsváth, Stipsicz and Szabó), so the difference, 1, bounds the genus of a surface between the two knots |
| A8 has index 3 in E8 | holds | Lean: the chain is the form E8 on the vectors whose last coordinate is divisible by 3 (`form_restricts`, `mem_image_iff`), and E8 has determinant ±1 (`tree_unimodular`) |
| Covers SU(2)/Z_9 and SU(2)/2I; orders 1, 2, 3, 4, 5, 6, 10 | holds | the covers are cited (`2026-12-05-non-hyperbolic-knots-su2-bring.md`); the orders are counted in SL(2, F_5) |
| Nine states on Z_9: each character once. Ten states on Z_10: each odd character twice | holds | Lean: `nine_on_cyclic_nine`, `ten_on_cyclic_ten` |

*Literature.* A paper "Genus one cobordisms between torus knots" (arXiv 1910.01672) is reported by a search excerpt to list this pair, and arXiv 1602.02637 to give the distance of torus knots of small braid index by τ and Υ(1). Both could not be opened from here and are **not used**.

*Open.* One **twisted** band, which gives a surface without orientation, is not excluded here. It would need a knot in SU(2)/2I with a surgery that gives SU(2)/Z_9. It is not decided, but narrowed to one case by the second reader and, separately, by me (by hand, from cited theorems not opened here): the slope is +9, the knot has genus 5, and its Alexander polynomial is t⁵ − t⁴ + 1 − t⁻⁴ + t⁻⁵. For T(2,9) and the mirror image of T(3,5) the second reader excludes it.

*On three strands the two knots look alike.* (ab)^5 and a⁹b both have ten letters. The ribbon therefore compares 10 with 10. The 9 appears only when T(2,9) is put on two strands.

## 4. One rule for both (R2, R3, R5)

From `computations/probes/ribbon_genus_four/rules_table.py`, whole numbers only. The crossing numbers, the braid indices and the letters are cited values (Murasugi). The dimensions of the representations of 2I are the labels of McKay's graph.

| Rule | T(2,9), Z_9, A8 | T(3,5), 2I, E8 |
|---|---|---|
| order of the group | 9 | 120 |
| number of irreducible representations | 9 | 9 |
| sum of their dimensions | 9 | 30 |
| **largest order of an element** | **9** | **10** |
| exponent | 9 | 60 |
| least n whose character vanishes off 1 and −1 | 9 | 30 |
| **crossing number** | **9** | **10** |
| **letters in the shortest positive braid** | **9** | **10** |
| braid index | 2 | 3 |
| determinant | 9 | 1 |
| rank of the form | 8 | 8 |
| Coxeter number | 9 | 30 |
| sum of the exponents of the singularity | 13 | 10 |

Three of thirteen rules give (9, 10). Crossing number and letters are the same count for these knots, so there are two different ones. Ten rules give other pairs. The rule "largest order" gives 10 only because 2I contains −1 and Z_9 does not: for the images in SO(3) it gives (9, 5), and with −1 added to Z_9 it gives (18, 10).

**The regular representation.** The n-dimensional representation has character zero at an element z with z² ≠ 1 exactly when the order of z² divides n (Lean, `char_zero_iff_dvd`).
- For Z_9 this needs 9 to divide n. The smallest case is n = 9, and it is the regular representation.
- For 2I it is never the regular representation, because the character at −1 is not zero (`char_central`). The nearest statement is that the character vanishes off ±1. That needs 30 to divide n (`icosahedral_rule`). For n = 30 each representation with odd spin count appears with half its dimension: 2·1 + 2·1 + 4·2 + 6·3 = 30.
- 9 and 30 are also the Coxeter numbers of A8 and E8. In the same words the rule gives [9][30], and not [9][10].
- Even for the cyclic group Z_10 alone the same rule gives 5 and not 10.

## 5. Products (R4)

- **Z_9 acting on 2I.** There are 21 automorphisms of 2I with ninth power one, including the identity. Each is conjugation by an element g with g⁹ = 1 (counted). So every semidirect product 2I ⋊ Z_9 is the direct product (`semidirectEquivProd`).
- **2I acting on Z_9.** 2I is generated by commutators and the automorphisms of Z_9 commute, so the action is trivial (`perfect_acts_trivially`).
- **SU(2) acting on SU(2) by conjugation.** Again the direct product, by the same theorem. This is the place where [9][10] lives: the representation with 9 times 10 states. 9 and 10 are labels that one puts in.
- **The largest order in Z_9 × 2I is 90**, one rule that gives 9 · 10, because 9 and 10 have no common divisor. It is a statement about the number 90 at q = 1. It gives [90] and not [9][10] for other q, and it uses the largest orders again.
- **Amalgamated products.** Z_9 and 2I share at most a subgroup of order 3. In an amalgam every element of finite order is conjugate into one of the two factors (Serre, *Trees*), so the orders are those of the two lists, and no new rule appears.
- **Inside one SU(2).** The two groups together generate a dense subgroup, because no closed subgroup lies strictly between 2I and SU(2). So there is no finite group in SU(2) that holds both.
- **The smallest intertwiner of the states.** 9 states and one strand with two states give 10 + 8 states. So one spin-½ strand leads from 9 to 10. The same holds for every n and n + 1.

## 6. Light (R6)

I found no page that gives light a reason to count these states. Searched: all pages of `folio/` for "photon" or "light" together with regular representation, binary icosahedral, 2I, E_8 or lens space; `photon-gauge-blind-readout`; `force-carrier-spectral-interpretation`; N76. The page `force-carrier-spectral-interpretation` says that three results "force" the denominator [9][10]. That contradicts N76, where the two integers are a choice that is proved free. Another session has already reported this.

## 7. Limits

The topology is cited or done by hand, and Lean has only the algebra. Not in Lean: the closures of the braids, Υ, the covers, the count of automorphisms, and the two statements on closed subgroups and amalgams. The list of rules in section 1 is short and mine; another rule could give other numbers.

Lean: `QOU/Electromagnetism/GenusFourRibbon.lean`, no `sorry`.
