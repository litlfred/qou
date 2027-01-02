# The charge as a field on the surface, and the response of a chain of curves

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Follows `2027-01-02-zigzags-in-letters-and-least-action-networks.md`. Owner, relayed: "keep pushing on least action with full exchange, lean prove all".

**The proposal tested** (swarm manager, found with the target known). V is the Seifert form of a chain of n curves: 1 for each curve, -1 for each meeting. A(t) = V + t V^T with t = q^2. The response at the free end is R_n = [n]/(q[n+1]). A ninth curve closes the hole, and R_9 - R_8 = 1/(q[9][10]). The algebra is proved in Lean by another session. Here the meaning is attacked.

## 1. Rules, fixed before the checks

- **H1.** The factor q does not depend on how A is normalised. Named alternatives: q^-1 V + q V^T, and t = q^-2. If they give other powers of q, the factor is a choice, unless a page fixes the form.
- **H2.** A page has V + t V^T, or fixes the direction of t, before this proposal.
- **H3.** The free end is singled out by something other than the result.
- **H4.** A page says that the coupling is a difference of two responses.
- **H5.** The same rule for the E8 network is stated as a formula, and the book or a rule of the last note says why it is not used.
- **H6.** List every quantity of the same kind (responses, products, ratios, differences, traces) as formulas, without numbers.
- **H7.** Count the choices.

Known before the checks, by hand: A is q times the matrix with [2] on the diagonal and -1 for a meeting, after a change of basis. So I expect H1 to fail. At place i from the free end the difference is [i]^2/(q[9][10]).

## 2. Answer

1. **Charge is a flat field on Bring's surface.** For any five charges of the letters there is a linear function on the loops that gives the curve a → b the charge of a minus the charge of b. Among fields that take the difference it is unique up to one common sign. Then "light sees only charged curves" follows. **But a second field is just as natural: it takes the sum of the two charges, and it sees neutral curves too.** So the difference is a choice. (**Lean**, given the computed intersection numbers, which the checker confirmed on a geometric model; section 11.)
2. **The change from eight to nine curves does not depend on the scale of the action**, if one reads the *share* A⁻¹V at the end and not the response A⁻¹. It is 1/(q[9][10]) for t = q² in every scale, also the balanced one. (**Lean**, for every length; section 12.)
3. **One choice of two is left for the factor q: the direction.** The other value is q/([9][10]). It comes with t = q^-2, and also with t = q² at the *other end* of the chain, or if the end curve comes after its neighbour and not before. Nothing found fixes the direction (section 14).
4. The charge field is not constant under one return, and the only constant field on nine curves does not change the determinant. So the strength of light does **not** come out as a second derivative of this action in a field.
5. Not a derivation of the coupling. Eight choices are left (section 14).

Sections 3 to 10 were written first and are kept in their order. Section 12 corrects section 3: the scale is not a choice for the share. Section 4 speaks of the response A⁻¹, which is the same at both ends; the share is not.

| Rule | Result |
|---|---|
| H1, factor q independent of the form | **fails** for the response; **holds** for the share (section 12) |
| H2, a page has the form and the direction | half: the two parts are on two pages |
| H3, the free end is singled out | half: both ends agree, and the end is the least place for q > 0 |
| H4, a page says "difference" | **fails**; but the difference is also a product |
| H5, the same for E8 | formulas below; E8 is excluded by the letters only with "the curves are crossings" |
| K1 to K4, counting returns | K1 holds, the others fail |
| L1 to L4, charged curves | L1 holds, L2 half, L3 half (the field must take the difference), L4 answered |
| N1, N2, field switched on | the natural field gives **zero** |
| N3, N4, no scale | scale gone, direction left |
| P1 to P3, the direction | the two ends give the two directions; no candidate fixes it |

## 3. The form and the factor q (H1, H2)

Exact: `closing_response.py`.

*For the first form:*

- `torus-knot-seifert-alexander-proof` expands det(V − X V^T) for the chain. With X = −t this is the determinant of V + tV^T up to signs. There X is a free variable, and the matrix is used for a knot polynomial, not as an action, and it is not inverted.
- `def:coherent-strands` defines the crossing ratio of a strand as **t = q²**.

*Against it:* the pages on the Burau representation, the Jones polynomial and the Borromean word use t = q^-2. A Seifert form gives its polynomial only up to powers of t. The balanced form is the usual way to remove this freedom, and it removes the factor q.

*Does the clock fix the direction?* No. The connecting strand carries +(d+e)m. Round Λ^d V, with charge +dem, one turn is q². Round Λ^e W, with charge −dem, it is q^-2. So the direction is the choice between the two volume forms. The size q² is the same quantity as in section 5 of the note before, so t itself is not a new datum, if the nine points are volume forms.

## 4. The end of the chain (H3)

At place i the change is [i]²/(q[9][10]). For q > 0 every [i] with 1 < i ≤ 8 is larger than 1, so the free end is the **least** place (up to place 8). A principle "the least response" would choose it. No page says it.

*Which end?* The chain of V and W is 1→3, 3→2, 2→4, 5→2, 1→5, 3→1, 1→4, 4→2, with V = {1, 2} and W = {3, 4, 5}. No symmetry of the letters alone exchanges its ends, since no chain of eight has one. The mirror image together with the exchange 1 ↔ 2, 3 ↔ 4 does it. The response is the same at both ends. So the choice of the end does not change the value.

*Alternate curves.* The curves 1, 3, 5, 7 go from V to W, and 2, 4, 6, 8 go from W to V. This holds in every such chain, because a curve starts where its neighbour ends. So the charge changes its sign from curve to curve: +5m, −5m, ... The electric charges at the two ends are 4/3 and −1/3 in one numbering of V, and 1/3 and −4/3 in the other. So an end is not "the place of charge 1".

## 5. The ninth curve

In homology it is c_9 = ±c_1 ± c_3 ± c_5 ± c_7, the sum of the four curves from V to W. Its class is the class of one of the 30 curves of the **next** length, trace 3 + 5φ. It is not an arrow: the even quadratic form has the value 0 on it, and 1 on the 20 arrows. So closing the hole leaves the family of arrows. It takes the shortest curve that is left, as far as homology sees it. The checker found more on a geometric model (decimal numbers): one curve of this length crosses the eighth curve once and none of the first seven, and it has this class. So the curve itself closes the chain.

*Why eight and then nine.* Eight curves reach every loop. The ninth adds no new loop on the closed surface. So the step from 8 to 9 is singled out by full exchange, and not by the number.

## 6. Why a difference (H4)

No page says that a coupling is a difference of two responses. The general idea is there: the connected part in `def:virtual-subword` is such a subtraction. But the same number is also a **product**:

> R_9 − R_8 = (way from the end to the ninth curve) · (way back) / (response of the ninth curve).

(By the usual block inversion; checked.) In words: what the end notices of the ninth curve. That is one meeting with something at the other end, there and back. It needs no subtraction. It is also the number of the dual photon trace, 1/([n][n+1]), now with the factor q from the unbalanced form.

## 7. Other quantities of the same kind (H5, H6)

All with V + q²V^T.

| Quantity | Value |
|---|---|
| response of eight curves, end | [8]/(q[9]) |
| response of nine curves, end | [9]/(q[10]) |
| their difference | **1/(q[9][10])** |
| their ratio R_9/R_8 | [9]²/([8][10]) |
| difference at place i | [i]²/(q[9][10]) |
| sum of the differences over the eight places | Σ[i]²/(q[9][10]) |
| way there and back, not divided | 1/(q²[10]²) |
| determinants, nine over eight | q[10]/[9] |
| one step earlier, 7 to 8 | 1/(q[8][9]) |
| one step later, 9 to 10 | 1/(q[10][11]) |
| balanced form | 1/([9][10]) |
| t = q^-2 | q/([9][10]) |

*E8.* Its determinant is the cyclotomic polynomial Φ_30(q²), up to sign and a power of q. It has no factor [9] or [10]. A ninth curve at the end of the long arm gives the affine diagram: its determinant has the factor (q² − 1)², and the response grows without bound as q goes to 1. At the other places the change is a ratio with other polynomials, none of the form 1/([m][n]). So on the same surface the other network gives other numbers.

*Which network?* By the letters, the V–W arrows single out the chain. No page excludes E8. In this reading T(3,5) plays no part: 10 comes from closing the chain, that is T(2,10), and not from the crossings of T(3,5). This does not contradict the pages on the pair of knots, since they call the pair a hypothesis. But it replaces them, and both should not be used together.

## 8. Choices (H7)

See section 14.

## 9. Limits

The response for general n is in `ChainResponse.lean` and `2027-01-02-chain-response.md`, by another session. In Lean here: `ChargeOnLoops.lean` and `ChainShare.lean`. The intersection numbers of the 20 curves enter Lean as computed data. Script only: the 12 and 24 (48) networks, the ninth curve among the 30 curves of the next length, the table of other quantities, E8, the count of returns. The word "closing the hole" is a picture: a neighbourhood of nine curves has genus 4 and two holes (`2027-01-02-chain-response.md`, item 4). The note was written with the target known, and the proposal was found with it known.

## 10. Counting returns

Proposal of the swarm manager, after section 3, found with the target known. With the return map M = V^-1 V^T one has (V + sV^T)^-1 = Σ (−s)^n M^n V^-1 over n ≥ 0, and each return costs s. So the factor q would be decided by one whole number: does the first history have no return or one?

Rules, fixed before the checks:

- **K1.** The sum converges for the chain of eight and of nine, for the cost that is claimed.
- **K2.** The power of q in R_9 − R_8 depends on the least number of returns. Test both starts, n ≥ 0 and n ≥ 1, and both directions, M and M^-1.
- **K3.** A page fixes the least number of returns, or the direction.
- **K4.** The number of choices becomes smaller. A new premise counts as a choice.

**Answer.** The sum is right, and it is a good picture. But **the least number of returns does not decide the factor q**, and the number of choices does not become smaller.

Exact: `returns.py` (power series in s, 140 terms; the closed forms have degree below 40).

- *K1 holds.* M has order 18 for eight curves and order 10 for nine. So the powers M^n stay bounded, and the sum converges for s < 1. For q > 1 this means s = q^-2, one inverse turn for each return. That V − V^T is singular for nine curves does no harm.
- *K2 fails as proposed.* The history without a return contributes 1 for nine curves and 1 for eight. In the difference it drops out. So n ≥ 0 and n ≥ 1 give **the same** R_9 − R_8.

What does decide is how a history begins:

| Returns | First step | First history that counts | Difference |
|---|---|---|---|
| M | V^-1 | 8 returns | +q/([9][10]) |
| M | V^-T | 9 returns | −1/(q[9][10]) |
| M^-1 | V^-1 | 9 returns | −1/(q[9][10]) |
| M^-1 | V^-T | 8 returns | +q/([9][10]) |

Going over the surface once, from one side to the other, is V^-1 or V^-T. The two differ by one return: V^-1 = M V^-T. So the whole number is this: **does the way in already count as a return?** If not, light needs 8 returns to notice the ninth curve, and the result is q/([9][10]). If it does, it needs 9, and the result is 1/(q[9][10]), with the other sign.

*K3 fails.* `def:categorical-time` counts turns with a whole number, and says that the direction is separate data. It gives no least number. That a step costs one *inverse* turn is called chosen in `2027-01-02-light-as-a-network-of-the-line.md`. I found no page on how a history begins.

*K4 fails.* Counting returns replaces the choices 3 and 4 by: each return costs one inverse turn, and the way in counts or does not count. These are again two. They are better in kind, because the second is one yes or no. Section 12 removes one of them.

## 11. Only charged curves

Proposal and count of the swarm manager: curves between V and W only, every loop reached, −1 for each meeting positive. What is left is chains A8 and branched trees E8. Then "an observation is made of strands" would leave the chain.

Rules, fixed before my count:

- **L1.** My own count, by kind, for the 12 curves between V and W and for the 14 with electric charge.
- **L2.** A page restricts observation to braids on strands, so that E8 is excluded. An argument against must be looked for: can E8 act on strands?
- **L3.** "Light sees only charged curves" follows from the phase rule of light, and a page lets a state move along a curve.
- **L4.** The charge of the ninth curve follows from its class.

**Answer.** The counts agree. A flat field on the surface does see exactly the charged curves. That was not expected. The exclusion of E8 needs one more premise.

*L1 holds.* Exact: `charged_networks.py`.

| Curves | Connected sets of eight | Full exchange | and least action |
|---|---|---|---|
| between V and W (12) | 354 | 120 | 12 chains A8, 24 trees E8 |
| all with electric charge (14) | 2498 | 1362 | the same 12 chains, 48 trees E8 |

*L2, half.* Observation (`def:observation`) is made in the Hecke algebra of braids on strands. A chain of n curves gives such an algebra, if each curve is a crossing between neighbouring strands. The tree E8 gives another group. **But** the surface of the E8 tree is the fibre surface of T(3,5), and that knot is the closure of a word on *three* strands. There the curves lie between two crossings and are not crossings. And `def:photon` lives on exactly three strands. So "only strands can be observed" alone does not exclude E8. It does so only together with "the curves are the crossings". No page says that.

*L3, half, and better than expected.* Exact: `charge_on_loops.py`. **There is a linear map from the loops of the surface to the five letters that sends every arrow a → b to ±(e_a − e_b), and it is unique up to one sign for all.** Its values are roots of SU(5). So for *any* five charges of the letters there is a flat field on the surface that gives the loop a → b the charge of a minus the charge of b. Then "a neutral curve gets phase 1, and only charged curves are seen" is a consequence of this field. The curves inside W are not seen, for the hypercharge and for the electric charge.

**A second field** (found by the checker, **Lean** `sum_field_linear`): with the same signs, a → b goes to ±(e_a + e_b − (2/5) · sum of all letters). For charges with sum 0 it gives the *sum* of the charges of a and b. It is as symmetric under S_5 as the first one, and so is every mixture of the two, for example the charge of the letter where the arrow starts. With the hypercharges 3, 3, −2, −2, −2 it gives 6 on VV, 1 on VW and −4 on WW, so no curve is neutral. The two differ under the exchange of a → b and b → a (the mirror image, up to signs): the first field stays and the second changes its sign. **So "only charged curves are seen" needs the choice that the field takes the difference.** The reason to take it is that an arrow is a root of SU(5), which takes the charge b to the charge a. This is a reading.

- The sign cannot be removed: an exchange of two of the other three letters keeps the arrow and turns its curve round.
- Transport along a path, with a phase for each edge, is on a page (`double-slit-aharonov-bohm`). That the strand L gives this field on Bring's surface is on no page.

*L4, answered.* By this map the ninth curve of the chain in section 4 goes to ±(e_1 + e_2 − e_3 − e_5). It carries **both letters of V and, with the opposite sign, two of the three letters of W**. This is not four times an arrow, but twice: hypercharge 10m, electric charge 5/3. So it is charged, and light sees it. Λ²V sits in it, but no page has a state for this combination.

**Lean** (`QOU/Electromagnetism/ChargeOnLoops.lean`): `field_linear`, `field_charge`, `field_unique`, `ninth_field`; that the eight base curves are a basis, `base_unimodular` and `expand_cross`; that the numbers agree with the meeting rule in letters, `cross_meets`.

*In place of "longest chain"* there are now three conditions: light follows the curves that the field sees; every loop is reached with least action (the owner's principle, −1 for each meeting); and the curves are the crossings of strands, which excludes E8. The chain is then a result.

## 12. The field switched on, and quantities without a scale

Two questions of the swarm manager: (1) with the flat field switched on, is the second derivative of the action in the field natural, and what is it for the chain? (2) the forms of A differ only by a scale; which quantity of degree 0 in A exists, and does it contain [9][10] and the factor q?

Rules, fixed before the checks:

- **N1.** A field counts as natural for V + tV^T only if it is the same after one return, χ(Mx) = χ(x). Find all such fields for eight and for nine curves. If the charge field is not among them, its second derivative is reported as a formula, but not as natural.
- **N2.** For each natural field: the derivatives of log det. A result of zero is reported as zero.
- **N3.** Quantities of degree 0 at the end of the chain: list those with one factor V or V^T for each inverse. All of them, in both directions t and 1/t.
- **N4.** The factor q counts as explained only if it is the same in all forms of A and in both directions. If only the direction is left, say that it is one choice.

**Answer.** Exact: `degree_zero.py`.

*N1. Which fields are the same after one return.*

- **Eight curves: none but zero.** The reason is det(V − V^T) = 1. **Lean** `no_constant_field`, for every even number of curves. The translation: put p = χV^-1. Then χM = χ says pV^T = pV. Column j gives p_(j+1) = p_(j−1), with p = 0 outside the chain. So the charge field of section 11 changes when one goes round once. A second derivative in it is not natural for this action.
- **Nine curves: exactly one** up to a factor, alternating along the chain (**Lean** `hole_field` for its existence). It is the flux between the two holes, that is, between the two components of T(2,10).

*N2. The natural field gives zero.* The determinant with this flux is the two-variable Alexander polynomial of T(2,10), ((xy)^5 − 1)/(xy − 1) (by hand from the group of the link). The flux u enters as x = tu and y = t/u, so it drops out. (This is the symmetric way to split. Another split only gives t another name.) Every derivative in u is zero. So the nine curves do not resist the only field that is natural for them.

*The formula that was asked for.* If one lets each curve have its own phase u^c at a return anyway, with G = A^-1 tV^T, then

> K = Σ c_i c_j G_ij (δ_ij − G_ji).

With hypercharge or electric charge on eight curves it is a polynomial over ([9])², up to a power of q. It has no simple form and no factor [10], and it depends on the numbering of V. The script prints the three polynomials. For the flux on nine curves it is 1/[2]², and not zero as the natural version. So this formula is not a good candidate.

*N3. The share.* At the first curve of the chain there are two quantities of degree 0 with A^-1 on the left and one factor V or V^T, for A = aV + bV^T with b/a = t = q². (With A^-1 on the right, V A^-1, the two ends change their roles; section 13.)

| | n curves | change from 8 to 9 |
|---|---|---|
| share without a turn, (A^-1 aV)_11 | [n]/(q[n+1]) | **+1/(q[9][10])** |
| share with a turn, (A^-1 bV^T)_11 | 1 − [n]/(q[n+1]) | −1/(q[9][10]) |
| product of the two | q^n [n]/[n+1]² | no such form |

The two add up to 1. A common factor of a and b drops out (**Lean** `share_scale`). The values follow from the equations of the chain for every length (**Lean** `share_end`, `share_step`, `turn_step`). The share with a turn is also the derivative of log det A by the logarithm of the weight of a turn at the end curve. So it has a meaning: how much of the action at the end is a turn. Since V e_1 = e_1, the first share has the same value as the response in the form V + tV^T. So that form was not arbitrary: it is the one in which the response *is* the share.

*N4.* **The factor q is the same in every scale, but not in both directions.** With t = q^-2 both shares change by ±q/([9][10]) (**Lean** `share_step_inv`). Exchanging V and V^T is the same as exchanging q and 1/q, up to the sign of the change. So one choice is left where there were two.

*For the direction:* `def:coherent-strands` has t = q². *Against:* other pages use q^-2. And for q > 1 the sum over returns M^n converges only with cost q^-2. Then the change is q/([9][10]) if a return is M, and −1/(q[9][10]) if it is M^-1. So the question is: **does light go round with the surface or against it?**

## 13. The direction

Questions of the swarm manager after the first version of this note, which had the sentence "both ends agree" for the share.

Rules, fixed before the checks:

- **P1.** Test the share at both ends, and for every way to order neighbouring curves (V_ij or V_ji is −1).
- **P2.** A candidate fixes the direction only if it gives one of the two values without naming V or V^T. Candidates: out with the turn and back against it; the clock condition; charge and mirror image; positivity.
- **P3.** Quantities that treat both directions alike are listed as formulas.

**Answer.** Exact: `direction.py`. **Correction:** the first version of this note said that both ends agree. This is true for the response and false for the share.

*P1.* Let t = q². The change of the share at an end depends only on the order of the end curve and its neighbour. It does not depend on the orders further in (all 2^7 orders checked, with both orders of the ninth curve).

| End curve | Change from 8 to 9 |
|---|---|
| comes before its neighbour (reads V) | **+1/(q[9][10])** |
| comes after its neighbour (reads V^T) | −q/([9][10]) |

(**Lean** `share_step` and `other_step`, for every length, with the order along the chain.) In the order along the chain, one end is of the first kind and the other of the second. So t, the end and the order are not three choices for q. Together they are one choice of two.

*P2. Candidates.*

- **Out and back.** Out to the ninth curve meets no turn, and back meets eight, or the other way round. If one goes back against the turn, the product of both ways is q²/(q^18[10]²). It has no [9]. So it does not give the number.
- **Clock condition.** It says that a turn costs q^-2. It does not say whether V or V^T is the turn. So each answer is possible.
- **Two shares of one whole.** They add up to 1, so the minus sign needs no explanation: 1/(q[9][10]) moves from one share to the other. This holds for both directions.
- **Positivity.** For q > 0 both shares lie between 0 and 1 in both directions, because q^±1[n+1] − [n] = q^±(n+1). It does not decide.
- **Charge and mirror image.** The best candidate. The mirror image exchanges V and V^T and turns every arrow round. The chain of eight has an arrow V → W at one end and an arrow W → V at the other. So if the order follows the charge, for instance V → W before W → V, then the two ends are of the two kinds: one charge sees 1/(q[9][10]), and the opposite charge sees −q/([9][10]). This needs the order as a new premise. A chain of curves alone has no order, and no page gives one. It would also mean that the two charges do not see the same strength at the same q. So it is a question and not a result.

*P3. Both directions alike.* The product is 1/([9][10])², its root is **1/([9][10])**, and the sum is [2]/([9][10]). None of them has the factor q alone. So if nature treats both directions alike, the factor q is lost.

## 14. Choices

1. The surface is Bring's with its tiling.
2. The charge field takes the difference of the two letters, and not the sum or a mixture.
3. Light follows the curves that this field sees, and the curves are crossings of strands.
4. The direction, the end and the order of V and A^-1: together one yes or no. It decides between q and 1/q.
5. What counts is the share of the action at a curve.
6. It is read at an end and not inside the chain.
7. It is the change from eight to nine curves.
8. This number is the coupling.

**Eight**, against ten in `2027-01-02-photon-in-a-chart-and-on-the-surface.md`. Who counts the two statements in number 3 apart gets nine. Gone since section 3: the scale of the action.
