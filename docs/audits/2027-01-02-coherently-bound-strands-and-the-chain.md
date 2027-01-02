# Coherently bound strands and the chain of curves

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Follows `2027-01-02-charge-field-and-chain-response.md`.

Owner, verbatim, relayed by the swarm manager: "only a chain gives strands that can be braided.... that what is means to have V_i coherently bound...".

The reading tested (the manager's): the curves of the chain are the crossings between neighbouring coherent strands.

## 1. Rules, fixed before the checks

- **Q1.** The premise gives the action A if the relations of the Hecke algebra H_m(t) force it: 1 + t on the diagonal, and the product t for two curves that meet. If more than one form is left, list what is left.
- **Q2.** The premise excludes E8 only if "strands" does it, and not the quadratic relation alone. Test whether E8 satisfies the same quadratic and braid relations.
- **Q3.** Which strand has the copies: V, W, the connecting strand, V and W together, L. For each: the crossing ratio by the pages. If a strand gives ratio 1, the factor q is lost for it.
- **Q4.** The number nine counts as explained only if a page or the premise fixes the number of copies, without the surface.
- **Q5.** The direction counts as fixed only if the pages fix t against 1/t *and* the order of the curves, so that the share has one value.
- **Q6.** Count the choices. The premise is a new one. It is the owner's, and is marked so.

Owner, verbatim, relayed: "keep pushing, try V and W bound together as one strand". The manager's two cases: *bound* (as in `def:bound-to-a-line`, V and W stay two strands) and *joined* (one Hecke strand Z of degree 5). Rules for this part, fixed before its checks:

- **R1.** Write both crossings on five letters. Check the braid relation and the quadratic relation on all pairs.
- **R2.** Put a free number u before the extra term between V and W. Joined is a deformation of bound only if the braid relation holds for a whole curve of values u between 0 and 1.
- **R3.** A probe that goes round a point and gets a number T: which T, and which formula. State it, no comparison.
- **R4.** With Z: do nine strands, the chain, the tenth strand and the exclusion of E8 follow? Each is marked *follows* or *chosen*.
- **R5.** "Five letters go with genus 4" counts as explained only if a general reason gives g for N letters.
- **R6.** List what Z costs on the pages. No recommendation because of a number.

## 2. Answer

1. **The premise does real work.** If the curves are the crossings of neighbouring like strands, they form a chain, and E8 is excluded. Two more choices then give the form V + tV^T of the last notes: the states with one different letter, and the scale of the crossing. The form is the crossing itself on these states, and t = q² is the crossing ratio of the book. The relations fix 1 + t on the diagonal and the product t for neighbours, and with them the response at the end.
2. **Taken word for word, the premise gives [9][10] but not the factor 1/q.** It speaks of strands that are *bound*, and bound strands have a fixed scale, s^5 = q^-1. With it the change is q^(1/5)/([9][10]). The factor 1/q needs the scale −1 on antisymmetric states, and this is a convention.
3. **The count does not become smaller: nine choices, one more than before, but better founded ones.** Gone: "light follows the charged curves" and "the field takes the difference". New: the owner's premise, and full exchange as a principle of its own.
4. **Nine is not explained by the strands.** Any number of copies is allowed. Nine comes from the surface, which has room for eight curves that reach every loop.
5. **Bound and joined are two cases with nothing between them.** Bound V and W have no Hecke crossing with each other, and the factor q is then lost for curves between V and W. Joined to one strand of degree 5 they have it. This costs axiom S0 and brings the twelve carriers X and Y.
6. **Five letters fit genus 4.** If the loops of a closed surface are spanned by the arrows of N letters, its genus is N − 1.
7. Not a derivation of the coupling.

| Rule | Result |
|---|---|
| Q1, the premise gives A | **holds** after the choice of the states and of the scale |
| Q2, "strands" excludes E8, not the relation | **holds**: E8 satisfies the same relations |
| Q3, which strand | V or W or joined Z: ratio q². Bound V with W: ratio 1. Connecting strand: three factors |
| Q4, nine copies | **fails** |
| Q5, direction | half |
| R1, two cases | both hold as the manager wrote them |
| R2, joined as a deformation of bound | **fails** |
| R3, a probe round a point | formula below, but no strand does it |
| R4, with Z | chain and no E8 follow; nine does not |
| R5, five letters and genus 4 | a formula with a condition; it fits |

## 3. The crossing is the action (Q1)

**Lean**: `QOU/Electromagnetism/CoherentCrossings.lean`. Script: `coherent_crossings.py`.

Scale the crossing so that it is −1 on antisymmetric states and t on symmetric ones. This is the rescaled crossing S_i = −c_i^-1 β of `def:coherent-strands`. The page uses it to name the algebra H_m(t). It does not say that the crossing has this scale: its definition fixes only the ratio t, and "the scales c_i may differ". Take m like strands, and the states in which **one strand has another letter than the rest**. This is a choice. It is the smallest block on which the crossings are not one number. In larger blocks the antisymmetric part of a crossing has more than one dimension, and the form below does not apply. For V and for W these states exist for every m. Call p_i the state that is antisymmetric in the strands i and i+1. Then the crossing S_i of these two strands does

> S_i p_j = t p_j − A_ij p_i, with A_ii = 1 + t, A_i,i+1 = −1, A_i+1,i = −t, and 0 otherwise

(`cross_pair`, `cross_next`, `cross_prev`, `cross_pair_far`). **This A is V + tV^T for the chain**, with V_ii = 1 and V_i,i+1 = −1. So a curve of the chain is a neighbouring pair in the antisymmetric state, nine strands have eight of them, and the response A^-1 belongs to these states.

*Conversely*, two crossings of the form x ↦ tx − a_i(x)e_i satisfy the relations only with a_i(e_i) = 1 + t (or 0, where the crossing is only a number) and a_i(e_j)a_j(e_i) = t, up to zero divisors (`quadratic_forces`, `braid_forces`, `braid_of_product`). That is all that the response at the end uses (page `chain-free-end-response`, which asks only for the product on neighbours). For curves that do not meet the crossings commute. Then a_j(x)a_i(e_j)e_i = a_i(x)a_j(e_i)e_j for all x, and since e_i and e_j are independent, both entries are 0 (by hand).

*What is left open.* Another scale of the single states p_i moves a factor between A_i,i+1 and A_i+1,i. So the splitting of A into V and tV^T is not in the relations. The response at the end does not see this. The *share* of the note before does.

This is the reduced Burau representation (Burau, Squier; cited from memory). New here is only the use for the chain on Bring's surface.

## 4. Strands and E8 (Q2)

The tree E8 satisfies the same quadratic relation with the same t, the braid relation where curves meet, and commutes elsewhere (checked). So coherence, one t for all crossings, does not exclude it. What excludes it is the word *strands*: the crossings of m strands in a row form a chain. This is the owner's sentence, and it is right as it stands. The surface of E8 still has strands in another way, as the closure of a word on three strands. There its curves are not crossings.

## 5. Which strand (Q3, R1, R2)

| Strand | Crossing with itself | Ratio |
|---|---|---|
| V alone, W alone, also charged | s q and −s q^-1 | q², the same for both (S0) |
| V with W, bound | +s and −s; a full turn is s² | 1 |
| the connecting strand V_y ⊗ W_x* | q², −1, q^-2 | not quadratic |
| V and W joined to Z | s q and −s q^-1 on all pairs | q² |
| the line L | one number | none |

- **Bound.** The braid relation holds, the quadratic one fails on V with W (**Lean** `bound_turn`, `bound_not_hecke`, `unlike_not_hecke`). If the curves of the chain are crossings of a V with a W, as the arrows suggest, then t = 1 and the change is 1/(9 · 10), without q.
- **Joined.** Both relations hold on all pairs (script, all letters; **Lean** `joined_hecke` on two unlike letters). Then the change has t = q².
- **Nothing between.** Put u(q − q^-1) for the extra term. The braid relation forces u(u − 1) = 0 (script; **Lean** `bound_or_joined`, up to zero divisors). So joined is not a deformation of bound, and there is no path between them on which the strands can be braided. *Wider family* (checker, exact): let the extra term k and the two swaps a and b all be free. For k ≠ 0 the braid relation forces k = s(q − q^-1) and ab = s². So there is nothing between in this family either. "Joined at one length and bound after a choice of the vacuum" needs another mechanism than a changing crossing. Coherence holds on both sides. For Z it is automatic.
- **One scale.** If Z has trivial determinant, its scale satisfies s^5 = q^-1. This is the scale that bound V and W have by `prop:strength-of-the-line`. So bound strands already have the scale of Z, and lack only the extra term.

**A tension that the premise brings.** In the notes before, the chain of eight was named by arrows between V and W. The crossing of two like strands V does not change a V into a W. So for V or W alone the two pictures cannot both be meant literally. Only with Z do they fit: the crossing of Z exchanges a letter v with a letter w, and the carrier for this is an arrow. That the crossing number i goes with the arrow number i is still not derived.

**The premise without arrows.** One can drop the arrows. All 1320 chains of eight on Bring's surface have the same A and the same response. So the premise needs neither V–W arrows nor the charge field.

## 6. Nine, the direction, the scale (Q4, Q5, R3)

*Nine.* `def:coherent-strands` has any number m of copies, and S0 names the degrees 2 and 3, not a number of copies. For m and m+1 strands the change is 1/(q[m][m+1]). That m = 9 comes from the surface: eight curves reach every loop.

*Direction.* By the page, the inverse crossing has the ratio q^-2. So with the crossing one gets 1/(q[9][10]) and with the inverse crossing q/([9][10]). S0 gives V and W one q, so both go the same way. Calling this way the crossing and not the inverse is the convention of the book. The response has the same value at both ends, so the end and the order no longer matter. **But the response depends on the scale of the crossing:**

| Scale of the crossing | Change from 8 to 9 |
|---|---|
| −1 on antisymmetric states (S_i on the page) | **1/(q[9][10])** |
| +1 on symmetric states | q/([9][10]) |
| factors q and −q^-1 (`def:hecke-strand`, r = 1) | 1/([9][10]) |
| the real crossing of bound strands, s q and −s q^-1, s^5 = q^-1 | q^(1/5)/([9][10]) |

(In the second and fourth row the whole crossing is scaled, and the response scales with the inverse.) The first scale is a convention: it makes the relation (S − t)(S + 1) = 0. It is not a reason for the factor q. The premise speaks of bound strands, and for them the fourth row is the real crossing. So one choice is left: which scale, or for the share, which order.

*A probe that goes round a point.* If every point gave the number T, then t = T and the change is 1/(T^(1/2)[9][10]) with the brackets taken at T^(1/2). For T = s² with s^5 = q^-1 this is an expression in q^(1/5). But no strand does this. For a probe V, a turn round another V is not a number. A charged line gives V_y and W_x two different numbers, since their charges have opposite signs.

## 7. Five letters fit genus 4 (R5)

The computed table of the 20 curves has a closed form (**Lean** `cross_letters`): for a → b and c → d

> crossing number = ± (δ_ad − δ_bc), with the signs of the note before.

Write this for N letters. The form on the N(N−1) arrows has rank 2(N − 1) for N ≥ 3 (by hand: an arrow is a pair (e_a, e_b), the two sums are equal, and the sum over all letters is in the kernel; script for N up to 7). So **if** the loops of a closed surface are spanned by such arrows, its genus is **N − 1**, the rank of SU(N). For N = 5 this is 4, with 20 arrows. That Bring's surface is such a surface is the computed table and not a consequence. So Z, with its 20 charged carriers, fits Bring's surface. For other N it is not shown here that a surface exists on which the arrows are the shortest curves.

## 8. What Z costs (R4, R6)

*Follows with Z:* ratio q² for all pairs, the chain, no E8. *Chosen as before:* nine copies, the tenth, the scale.

*On the pages* (`joined-strands-su5`): S0 says that V and W are independent. Z contradicts this. It adds twelve carriers X and Y, and protons can decay. The page says that the simplest such model is excluded by experiment, and that a heavier one is pushed to higher mass. The electric charges do not need Z, since S1 gives them. I did not work through the consequences for the mixing angle and the thresholds. **No recommendation.** In particular the factor q is no reason to join V and W, since V alone or W alone gives the same formula.

## 9. Choices (Q6)

1. The surface is Bring's with its tiling.
2. Every loop is reached (full exchange; the owner's principle). This gives eight curves.
3. The curves are the crossings of like coherent strands (**the owner's premise**; new). This gives the chain and t.
4. The states have one different letter (new). This gives the form of A.
5. The scale of the crossing, or the crossing against its inverse.
6. What counts is the response, that is, the inverse of A.
7. It is read at an end and not inside.
8. It is the change from eight to nine curves.
9. This number is the coupling.

**Nine.** With curves between V and W taken literally there is a tenth: Z instead of S0. Numbers 2 and 3 are principles of the owner and not choices of a number. Numbers 5 to 9 are the part without any reason so far.

## 10. Limits

The Lean file treats the states with one different letter, not the whole tensor power, and two or three strands for the relations between unlike ones. That the curves of Bring's surface *are* crossings is the premise and not a result. The independent reader found that the scale −1 is not a property of coherent strands, that the block was a hidden choice, and that "forced" and "give genus 4" were too strong; the text is corrected. No measured value was used. The target was known.
