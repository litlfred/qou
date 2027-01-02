# The twenty zigzags in the letters of V and W

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Follows `2027-01-02-photon-in-a-chart-and-on-the-surface.md`. Question of the swarm manager: does the split 5 = 2 + 3 name one of the chains of eight?

## 1. Rules, fixed before the count

- **F1.** State the meeting rule of the curves in the five letters alone.
- **F2.** Sort all 1320 chains by the number of curves of kind VV, VW and WW. Report the whole table.
- **F3.** *The split names a chain* only if the 12 symmetries of the split (S_2 x S_3) have exactly one orbit on the chains of some kind, and that kind is described without its count. If several kinds have one orbit, none is preferred.
- **F4.** Longest chain if the curves of one kind are left out. Report all cases, whatever comes.
- **F5.** Two curves for each pair: say what distinguishes them. "Over and under" counts only if the symmetry of the letters says it.

Known before: two curves meet only if their pairs share exactly one letter, and then each meets one of the two; no chain of eight has a symmetry. So there are at least 110 orbits under S_2 x S_3.

**Second part: networks.** Owner, relayed by the swarm manager: "need to mimnimize the categoircal action while maximizing the opportniy for infomraiton exchange/least resitance". The manager's reading: a connected network of curves on the surface; *full exchange* means that the intersection form has determinant 1; *least action* means that the form with 2 for each curve and -1 for each meeting is positive. The manager found that only A8 and E8 are left in genus 4. Written before my own count, and after F1 to F5 were answered:

- **G1.** The quadratic form is on a page of the book as an action. A form that only looks like one does not count.
- **G2.** The result does not use "tree" as an extra condition: allow cycles and report what is added.
- **G3.** Among the 20 zigzags: list all connected sets of eight with both conditions, by type.
- **G4.** "Least resistance" in the electrical sense picks the same networks. If it picks others, say so.
- **G5.** The numbers 2 and 3 of strands come out, and it is fixed which network belongs to V and which to W.
- **G6.** The clock (`def:categorical-time`) gives the phase round a branch point, q^2 = t.
- **G7.** The product and the factor q come out.

Each failure is counted as a choice. No condition is changed after the count.

## 2. Answer

1. **The split 5 = 2 + 3 names the chain of eight.** Each of the 20 shortest curves of Bring's surface is an arrow a → b between two of the five letters. If only arrows between V and W are used, the longest chain has **eight** curves, so nine strands, and it is **unique** up to the order of the letters inside V and inside W. Which of the 12 chains it is stays a choice for an operator. By the rule F3, fixed before the count, this counts as naming.
2. **Full exchange alone gives A8 or E8 on Bring's surface.** Every connected set of eight of these curves with full exchange is of type A8 or E8, also with loops in the network, if the signs of the form are those of the roots of E8. With the rule as written in section 1, −1 for *each* meeting, least action does select: it leaves exactly the 3240 trees. The trees are the fibre surfaces of T(2,9) and T(3,5). A network with loops is another surface, with more holes.
3. Neither is a derivation of the coupling. The book does not say that light follows these curves, and the product and the factor q stay open.

| Rule | Result |
|---|---|
| F1, meeting rule in letters | found; confirmed by the checker on a geometric model |
| F3, the split names a chain | **holds**, for the kind "every arrow joins V and W" |
| F5, two curves for each pair | mirror images of each other |
| G1, the form is an action of the book | **fails** |
| G2, no use of "tree" | **holds**: with −1 for each meeting, "tree" is a result |
| G3, list of networks | below |
| G4, electrical resistance picks the same | **fails** |
| G5, strands 2 and 3, and who belongs to whom | half |
| G6, the clock gives the phase | the value q² **holds** for one natural pair, for all degrees; what sits at the nine points is open |
| G7, product and factor q | **fails** |

## 3. The curves in letters

Exact: `zigzag_letters.py` and `arrow_chains.py` in `computations/probes/ribbon_genus_four/`.

*F1.* The curves are the 20 ordered pairs a → b. **Two curves meet when one arrow starts where the other ends**, and they are not reverse to each other: a → b meets b → c and c → a. Arrows with the same start, the same end, or no common letter do not meet. (The letters alone do not decide this. The rule "same start or same end" also gives a symmetric graph of the same size, with 2280 chains of eight and 1920 of nine, by the checker's count. The surface itself decides.) In terms of SU(5): the arrows are the roots e_a − e_b, and two curves meet exactly when the sum of their roots is a root (**Lean** `meets_iff_sum_root`).

*F5.* The mirror image of the surface turns every arrow round. So the two curves of a pair are mirror images, like a crossing and its inverse. "Over and under" is not more than a picture for this.

*F2.* Kinds of arrows: 2 inside V, 6 inside W, 12 between V and W. All 1320 chains of eight by kind, with the number of orbits under S_2 × S_3:

| VV, VW, WW | 0,4,4 | 0,5,3 | 0,6,2 | 0,7,1 | **0,8,0** | 1,3,4 | 1,4,3 | 1,5,2 | 1,6,1 | 2,3,3 | 2,4,2 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| chains | 24 | 168 | 156 | 120 | **12** | 144 | 168 | 216 | 96 | 96 | 120 |
| orbits | 2 | 14 | 13 | 10 | **1** | 12 | 14 | 18 | 8 | 8 | 10 |

Only one kind has a single orbit: all eight arrows join V and W. With V = {1, 2} and W = {3, 4, 5} one of them is 1→3, 3→2, 2→4, 5→2, 1→5, 3→1, 1→4, 4→2.

*F4.*

| Arrows used | Number | Longest chain | How many |
|---|---|---|---|
| all | 20 | 8 | 1320 |
| between V and W | 12 | **8** | **12** |
| all but WW | 14 | 8 | the same 12 |
| all but VV | 18 | 8 | 480 |
| all but VW | 8 | 2 | 6 |
| inside W | 6 | 2 | 6 |
| inside V | 2 | 1 | 2 |

**Lean** (`QOU/Electromagnetism/ZigzagLetters.lean`, on the arrows): at most eight (`chain_le_eight`, `mixed_chain_le_eight`), 12 chains in two directions (`mixed_chain_count`), without WW all arrows are mixed (`charged_chain_mixed`), at most two inside W (`three_letters_le_two`).

*Charge.* An arrow a → b changes the charge by the difference of its letters. With the charge that is equal on V and equal on W, the 12 mixed arrows are charged and the other 8 are neutral. With the electric charge, 14 are charged and the 6 inside W are neutral. **In both cases the longest chain of charged curves has eight curves, and they are the same 12 chains.** Neutral curves give chains of two, so three strands. So a rule "light follows the curves that carry charge" would give nine strands, and the curves inside the colours give three.

*Controls, made after the result.* For the other split into two parts, 1 + 4, the longest mixed chain has five curves and two orbits. So both "eight" and "unique" belong to 2 + 3. For other numbers of letters, mixed: (1,2) 2, (2,2) 3, (1,3) 5, (3,3) 9, (2,4) 8. There is no general formula here, and for N ≠ 5 these arrows are not known to be curves on the surface of genus g_N.

*Against it.* The 12 mixed roots are the carriers X and Y of SU(5). In the book V and W are independent, with no map from one to the other (`joined-strands-su5`). So as carriers the model does not have them. As a *state* the book does have the strand that joins V and W: the connecting strand V_y ⊗ W_x* in `strength-of-the-line`, item 5. It says there that it "is not one of the states of a generation".

## 4. Networks

Exact: `networks.py`. *Full exchange* of a set of curves: each loop of the surface is seen by some curve of the set, with whole numbers, so the intersection form has determinant 1.

*G3, all sets.* There are 45150 connected sets of eight curves with full exchange:

| Meetings | 7 (trees) | 8 | 9 | 10 | 11 | 12 | 13 |
|---|---|---|---|---|---|---|---|
| A8 | 1320 | 1440 | 720 | | | | |
| E8 | 1920 | 6810 | 10320 | 12660 | 6960 | 2760 | 240 |

With fewest meetings: 11 families of A8 and 16 of E8 under S_5.

*Why only these two.* Modulo 2 the 20 curves have the value 1 in the even quadratic form of Bring's surface that S_5 keeps. This form is the one of the lattice E8 modulo 2. There each vector of value 1 belongs to exactly one pair ± of roots. So **the 20 curves are 20 pairs of roots of E8**, and two curves meet exactly when the roots have the product ±1 (checked for all pairs). Now take eight curves that are connected and have full exchange. Their roots span a root lattice of rank 8 inside E8 that does not fall apart: A8, D8 or E8. The index is odd, because the determinant is odd modulo 2. D8 has index 2, A8 has index 3, E8 has index 1. So A8 or E8. (By hand, from the classification of root lattices.)

*Two meanings of "positive".* In the table a meeting that closes a loop may have the sign +1 or −1, as the roots of E8 have it. In this sense the positive form is a **consequence** on this surface. The rule G in section 1 says −1 for each meeting. In that sense it is a **condition**, and of the 45150 sets only the 3240 trees satisfy it, 1320 of A8 and 1920 of E8. Reason: a network with a loop contains a loop without shortcuts, and the sum of its curves has the value 2k − 2k = 0. So nobody has to ask for a tree: full exchange and least action together give it.

The manager's count of all trees (A8 and E8 out of 23) needs it as a condition, because there the curves are arbitrary.

*G1.* The categorical action of the book is a trace, and its degree counts crossings (`def:dequantised-action`). I found no page that uses the quadratic form 2, −1 as an action. The Seifert form is on a page (`prop:torus-knot-seifert-alexander`), but not as an action. So "least action means positive" is a reading. By the result above it is not needed here.

*G4.* With a resistance 1 for each meeting, the sum over all pairs is 84 for A8, 76 for E8 and 49 for a star. So least resistance picks the star, which has no full exchange. Among trees with full exchange it picks E8 and not A8. It contradicts a choice of both.

*G5.* T(2,9) and T(3,5) need 2 and 3 strands (cited), so the two numbers come with A8 and E8. That V belongs to A8 and W to E8 is then a matching of equal numbers, and no page says it.

*Genus.* By the ADE list, two such trees exist in genus 3 (A6, E6) and genus 4 (A8, E8), and only one in genus 1, 2 and from 5 on (manager's remark; the determinants agree, by hand). To take the larger of the two is a choice. I did not check genus 3 further.

## 5. The phase (G6)

On the disc with nine points, q² = t is the phase of one turn round a point. In the book such a turn is a meeting time (`def:categorical-time`, item 2). For charges a and b of the line it is μ^(2ab). With q = μ^(30 m²) (`strength-of-the-line`) the condition is **ab = 30 m²**.

The charges of V and W are 3m and 2m with opposite signs. So an arrow between V and W carries 5m, and the volume forms Λ²V and Λ³W carry 6m. And 5 · 6 = 30.

**This holds for all degrees.** In `strength-of-the-line`, item 1, V has degree d and charge em, W has degree e and charge −dm, and being bound to L means μ^(2de(d+e)m²) = q². The strand that connects V and W carries (d+e)m, and each volume form carries dem. Their product is de(d+e)m². So **one turn of the connecting strand round a volume form is exactly q²** (or its inverse), for all d and e: the turn is the left side of the book's own condition. In other words: **if** V and W are bound to L, this turn has the time q². The converse holds for positive real numbers. In general it holds only up to roots of unity: in the Standard Model being bound means σ = μ^(5m²) with q = σ⁶, and the turn gives only the twelfth power of this.

*Honest label:* I first looked for a product 30 among the charges, and then found the general formula on the page. Other pairs do not give it: 2·3 = 6, 5·5 = 25, 6·6 = 36, 5·2 = 10. To use it here, the strand that goes round would have to be the connecting strand, and the nine points would have to be volume forms. The first fits section 3, where the arrows join V and W. No page says the second. So the phase need not be a new datum, since the clock gives it. What sits at the nine points is open.

## 6. Choices

What becomes better founded, against the ten of the note before:

- *"Shortest curves" and "longest chain"* can be replaced by one sentence: light follows the curves that carry charge, as far as they form a chain. It is still a choice, since no page says it.
- *Genus of the knot, positive braids, strands 2 and 3* follow together from full exchange, if one wants the two knots instead of the chain.
- *The free q* may come from the clock, if the nine points are volume forms.

What does not change: the surface itself, the largest piece and not the chart, trace and basis, the entry, the factor q, the meaning as a coupling, and the photon on nine strands. The two routes are also different. The chain gives the product [9][10] as one entry. The two knots give 9 and 10 one at a time, and the product is open there. To use both would count the same thing twice.

## 7. Limits

Lean is about arrows and not about the surface. That the list of 24 chains has no repeats, and that the 12 chains are one orbit, are not stated in Lean. That the arrows are the curves, and the E8 statement, are exact computations. Cited from memory: the ADE list, root lattices, fibre surfaces of torus knots. The rules for networks were written after F1 to F5 were answered, and after the manager's count was known.
