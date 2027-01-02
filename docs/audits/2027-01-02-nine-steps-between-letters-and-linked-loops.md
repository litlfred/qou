# Nine steps between five letters, linked loops, and the vacuum ring

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text. No comparison with the measured coupling.

Owner, verbatim, relayed by the swarm manager: "keep pushing on the linked loops, which vacuum loops are allowed. 9 steps disgribgush V + W*, L,... different releations".
The three parts A (nine steps), B (the vacuum ring with the Jackson derivative) and C (linked loops, the work of another session) are the swarm manager's.

## 1. Rules, fixed before the checks

Known before: the manager's counts, and by hand that the letters 1, -1 of V and 2, 0, -2 of W together are the ladder 2, 1, 0, -1, -2.

- **N1.** The count for all degrees a, b and every line weight c between the two strands. Say when the nine steps are more than "a ladder of N letters has 2N - 1 differences".
- **N2.** A loop tells two relations apart only if its value on them differs. Loops of V of every colour and any number of turns are allowed. State how many of the nine are seen.
- **N3.** The sum over linked loops counts as allowed only for colours that occur in pairs of the letters. Compute the sum for the colours that do occur, for bound and for joined strands.
- **N4.** The step: if the nine steps are half steps, the formula must be written with the half step, and then it is another formula.
- **N5.** Name the loop of colour 2 by a page, or say that it is not named.
- **N6.** The vacuum ring: which premises the page states, whether the forward derivative has a stated reason, and what fixes the factor 1. Say for each of direction, force and factor whether it is replaced or only moved.
- **N7.** Count the choices.

Second message of the owner, relayed while I read the pages and before any new check: "keep pushing on the nine steps and linked loops. prove for general model in QOU, not just SM". Added rules:

- **N8.** State and prove the count of steps for any strands with degrees d_1, ..., d_r. The Standard Model is an example in the last line. "No gap" is not used as a reason for V unless a page asks for it.
- **N9.** The spacing counts as explained only if an operation on a page multiplies the arrow of step d by q^(2d), and it is named. The link "last colour = number of steps" counts only if a page gives it.

Third message, before the check of it: the owner answers "no page asks for no gap" with "asks for "no gap", ---> least action pricnple". Added rule:

- **N10.** Least action counts as the reason for "no gap" if (a) the cheapest ladder is proved for general degrees and every strictly convex cost, (b) a page gives a step between letters that cost, and (c) the step between neighbours is a move that the strands can make. Say what is not fixed, in any case the degree t.

## 2. Answer

1. **The count is a theorem for any strands.** Let t be the largest degree, and count lines as 1. The steps have no gap exactly when a strand of degree t − 1 is there (or t = 1). Then there are 4t − 3 of them. For lines, V and W these are nine (Lean).
2. **Least action gives "no gap", as a statement about ladders** (Lean, for every strictly convex cost). But no page found gives a step this cost, and **the unit step from V to W is no move** of two strands that are bound and not joined. So the argument does not reach the model as it stands.
3. **Least action does not give t.** The cheapest case of all is t = 1, only lines.
4. **Nine steps do not give the colours 1 to 9.** The weights of pairs of letters, sorted into ladders, have the lengths 1 to 5. If V and W are joined they have 1, 3, 5, 7, 9. Neither sum is [9][10]. And these ladders are not yet colours of the strands (section 5).
5. The spacing q² is found in two operations, but no page applies them to these arrows.
6. The vacuum ring moves the factor q^-1 to a forward derivative. It does not explain the direction. It also shows that the energy and the force then have two different strengths.
7. **The line that both strands share does not repair this.** It gives one ladder only with a strength that is chosen for it (section 7). Two bound strands give the half-step character [5] + [4]. The steps reading is closed.
8. **No derivation. The count does not fall.**

| Rule | Result |
|---|---|
| N1, N8, general count | **proved** |
| N2, a loop that tells the nine apart | a loop of V sees **five** values |
| N3, the sum over the ladders that occur | **fails**: [5][6] or [10]²/[2] |
| N4, N9, the spacing | possible with K² or the letter 2 of W; no page |
| N5, the loop of colour 2 | the loop of V, the one that gives δ |
| N6, vacuum ring | direction **moved**, force **half**, factor **open** |
| N10, least action | (a) **proved**, (b) **no page found**, (c) **fails** for bound strands |

## 3. The count

**Lean**: `QOU/Electromagnetism/StepsBetweenLetters.lean` (`no_gap_iff`, `steps_count`, `nine_steps`, `step_bound`).

A strand of degree a has the letters a−1, a−3, ..., −(a−1). Every step lies between −2(t−1) and 2(t−1). The step 2t − 3 needs two degrees with the sum 2t − 1, so t and t − 1. That is the whole proof in one direction. In the other, t with itself gives the even steps, and t with t − 1 the odd ones.

*The reason in one sentence.* The letters of degree t and t − 1 together are one ladder of 2t − 1 letters with step 1, and a ladder of N letters has 2N − 1 differences. So nine is here 2·5 − 1, with the five letters of V and W. The number ten is not a count of this kind. It comes only from the sum rule.

*The line between W and V.* If W carries a line of weight c against V, the number is nine only for c = 0 and for c = 5 (swarm manager; repeated here for a number of values). At c = 0 the letters are the joined ladder with half the step. At c = 5 they are the joined ladder itself.

## 4. Least action (N10)

**Lean**: `least_cost_iff`, `cost_ge`, `unit_steps`. Climb from the lowest letter to the highest one through letters that are there, and let a step d cost f(d), with f strictly convex and f(0) = 0. Then no path costs less than 2(t−1) f(1). This is reached exactly when a strand of degree t − 1 is there (or t = 1). With f(d) = d²: W alone costs 8, and W with V costs 4. The ladder is then W V W V W. Any strictly convex cost gives the same.

*(b) The cost.* What the pages have: the twist, quadratic in a charge (a(a+2) for the a-th symmetric power); the quadratic action, for a coupling and not for a step between letters; the action of positive words, which counts crossings; and a price for each crossing. I found no page with a path through the letters and a cost for each step. A charge of a line has a cost d² through the clock. This would apply if the arrow of step d were a charge d of L. But the letters of V and W then need to be told apart by L, which is c ≠ 0, and that is another case.

*(c) The move.* On the page `def:independent-strands` every map from one family to the other goes through the vacuum. An elementary strand of degree 2 or more has no map to the vacuum. So **there is no map from V to W**, and no single step between a letter of V and one of W.

- *Meeting of V and W.* A full turn of two unlike bound strands is a number, and the page says that their letters are not exchanged for one another. So in a meeting of V and W **no letter changes at all**, and the weights of V and of W are kept separately. Even steps occur only between like strands.
- *Joined strands.* If V and W are joined to one strand there is a map between their letters. But then the line stands between them (c = 5), all steps are even, and the ladder has no finer step.

So "one ladder through both strands" is at present a picture. It would need a page that lets one path use letters of both.

*What is not fixed.*

- *t.* The least cost is 2(t−1) f(1), and it grows with t. Least action alone prefers t = 1.
- *How many.* Two strands of degree 2 beside W cost the same as one. Two lines instead of V cost the same as W alone.
- *The price of V itself* is not counted. A strand more may cost more than the 4 that it saves.

So what it would say, with the missing page, is: *given W, a V is there.* That is not nothing, but it is not the number nine for α.

## 5. Which loops, and which colours (N2, N3, N5)

*Loops see less.* A loop of V round the step d has the value q^d + q^-d, and it is the same for d and −d. So does every colour and every number of turns, since the value of a colour is symmetric. The nine steps give five values. Only an oriented loop of a *line* can tell d from −d.

*Ladders that occur.* The weights of the arrows between the letters, as states of a pair, sort into ladders of these lengths k (exact):

| case | lengths k | sum of [2k] |
|---|---|---|
| bound, all pairs of V and W | 1, 2, 3, 4, 5 | [5][6], 30 at q = 1 |
| joined to one strand of five letters | 1, 3, 5, 7, 9 | [10]²/[2], 50 at q = 1 |
| all colours to nine | 1, ..., 9 | [9][10], 90 at q = 1 |

The second sum is proved for any number of odd colours (`odd_colours_sum`). In it each length is taken once, and in the joined case each length does occur once. So the sum with a natural list exists, and it is *not* the formula.

*These lengths are not colours of the strands (independent reader).* They would be colours if one and the same sl2 acted on all letters. No page gives that. V and W have their own quantum groups: W with its dual is the vacuum and one strand with 8 states, V with the dual of W is one strand with 6 states, and one joined strand of degree 5 gives 1 + 24. So a loop of V cannot even be linked with "colour 5 of W and its dual" in the sense of [2k]. This makes the no stronger.

*Is there a family with all nine?* Yes: **four** letters of V and W have the lengths 1 to 9, and 9 once. But the others occur up to 33 times, and "four letters, each length once" has no reason. It is a new choice. A different way to stop at nine is a root of unity with q^20 = 1. Then [10] = 0, and the whole sum is 0. So that way is closed.

*The loop of colour 2.* The colour 2 is V. The loop of V has the value [2] = δ, and it is the loop value of the vacuum ring (`def:aether-parameter`). So it is the vacuum loop of the book. This is a good name, and it is not a reason why it is linked with other loops. The sum rule itself belongs to the other session (#23029 and its follow-up), and is not repeated here.

## 6. The spacing (N4, N9)

Each step once, with the factor q^d, gives [9] at the *half* step, and not [9]. With q^(2d) it gives [9]. Two operations give q^(2d):

- **K² on the arrow**, where K is q to the weight. The quantum trace uses K once. K² is the fourth power of the antipode. I found no page that uses it on an arrow.
- **The full turn with the letter 2 of W.** The full turn of two weights m and d is q^(md), so m = 2 gives q^(2d). But a loop of W has all three letters, 2, 0 and −2. Summed over the nine steps it gives 9 + 2[9], and not [9].

In both cases "each step once" is a choice. There are 25 arrows, 5 − |d| for the step d. Over all arrows K² gives [5]², and [5]² = [1] + [3] + [5] + [7] + [9]. So [9] is the largest part of it, and the four others are left out.

**Why would the last colour be the number of steps?** In the joined case it is: the top colour of pairs is 2N − 1, the number of steps. Here the two theorems do touch. But the same case gives only the odd lengths. So the gap is now exact, for ladders: *the even ones 2, 4, 6, 8 are missing*.

## 7. Does the line give one ladder for the bound strands?

*Two objections, from another group of sessions, passed on by the swarm manager. Both are right.* (1) The nine steps, each once, have the character [5] + [4], and this is [9] at half steps. These are the spins 2 and 3/2, and not one state space of nine. (2) The weight of a letter of V and that of a letter of W are charges of two different things. Neither strand carries that of the other. So "one ladder" uses a sum of two charges that the strands do not share. This also holds against the ladder of section 4.

The line L is what both do share. With the line charge n in units with V at 3 and W at −2, the sum (weight + n) gives 4, 2 for V and 0, −2, −4 for W. That is the full ladder of five letters. So the question is: *does a page add the line with just this strength?* **No page found does, and one condition on the pages speaks against it.**

Exact, from the conditions of `def:bound-to-a-line` with the scales r_V² q = 1 and r_W³ q = 1: the unit charge crosses itself by q^(1/30), a turn of the charges n and n' is q^(n n'/15), and both charged strands have the scale q^(-1/5).

| operation | factor of V against W | what it needs |
|---|---|---|
| turn round a line of charge n' | q^(n'/3) | n' = 15 (or −15) |
| m ticks of the clock, as a number on each charged strand | q^(-m) | m = 5 (or −5) |
| quantum trace with an extra factor λ^n | λ^5 | λ = q or q^-1 |

- *The line of charge 15* and *the five ticks* are possible. I gave no reason for 15 or for 5 here, and found none on a page; the first tick at which all turns are whole is the subject of a later note. Each is chosen so that the ladder comes out.
- *The clock is weaker than a charge.* A strand and its dual get the same factor from the clock, and opposite ones from a charge. So the ticks do not move the duals in the way a charge does (independent reader).
- *The quantum trace.* Traces differ by a factor of this kind (`prop:pivotal-structures-torsor`), so λ is a choice. But the ribbon condition of `thm:curl-is-twist` leaves only λ² = 1 on a line: the extra factor is λ^n on a charge and λ^-n on its dual, and both twists must agree. So λ = q is excluded if that condition is kept.
- The loop of V or W gives the letters their scale q² in each case. It fits the line only with the numbers above.

**So two bound strands give the half-step character [5] + [4], and not [9].** The steps reading is closed with this, under the owner's decision to keep two strands. The general count stays, as a theorem about letters.

## 8. The vacuum ring (N6)

The Lean file `CoulombVacuumRing` proves: the forward q-step derivative of 1/r is −q^-1/r², and the backward one is −q/r². With the **open premise** [9][10] e₀² = ħc it follows that the coefficient is q^-1 ħc/([9][10]). No page text uses the derivative: I found `jackson_coulomb` only in its own file.

- **Direction: moved.** The page on the two derivatives has both, and gives no preference. "Forward" is now the choice that q^-1 was before. The mean of the two gives δ/2 in place of q^-1.
- **Force: half replaced.** The chain had no reason why a share should be a coefficient of a force. Here a potential e₀²/r is assumed and a force follows. What stays open is why e₀² is the vacuum value, which is the same gap in another place.
- **A consequence that is not on a page.** The potential has the strength 1/([9][10]), and the force q^-1/([9][10]). They differ. The levels of hydrogen follow from the potential, and not from a force (with the ordinary kinetic part; with q-steps there too they would have to be worked out again). So one must say which of the two is called α. If it is that of the potential, the q is gone.
- **Factor 1: open.** The premise has ħc with the factor 1. In common units this is e₀² = e²/(4πε₀), so the 4π is inside e₀². Nothing in the ring fixes it. A loop sum gives a number and no unit.

So C has the form of the premise in B, as said. But it is a form: a sum of loop values is set equal to ħc/e₀², and that is the gap of the earlier notes ("why does the vacuum have this admittance").

## 9. Choices

*If this way is used in place of the chain:* (1) one sl2 for all letters, and all colours and not only the lengths that occur; (2) the last colour is nine, as the number of steps; (3) each colour once; (4) the other loop is V; (5) the sum of linked loops is ħc/e₀²; (6) the factor 1; (7) the forward derivative; (8) the strength of the force and not that of the potential is α; (9) one path through letters of both strands, if least action is to give V. W itself, t = 3, comes from the model.

So nine here too, or eight if V is taken from the model. This is **not** better than the chain in a clear way: the choices are of another kind, and number 5 carries the whole weight.

## 10. Literature and limits

- The colours in a product of two strands, the value [mk]/([m][k]) of two linked loops, the fourth power of the antipode, and roots of unity as a cut of the colours: textbook facts, from memory. No paper was opened.
- Section 7 was added after the first version of this note, as an answer to the two objections.
- The count was also checked for all 329 families of up to four strands with degrees up to 7.
- "No page" means: not found by search.
- The independent reader corrected the meeting of V and W, and "colours" in section 5.
- No measured value was used.
