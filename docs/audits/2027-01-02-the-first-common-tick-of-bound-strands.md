# Two strands bound to a line: the first common tick

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text. No comparison with the measured coupling.
Follows `2027-01-02-nine-steps-between-letters-and-linked-loops.md`, section 7.

Owner, verbatim, relayed by the swarm manager: "keep pushing on why 8 strands, bound to L" and "being bound to L space the letters of V and W evenly, without joining them --- so that their characters/gears are coherent?".

## 1. Rules, fixed before the checks

Known before, from the swarm manager: for coprime degrees d, e the first charge P = d e (d+e)/2 at which every letter gets a whole power of q gives one even ladder of d + e letters.

- **G1.** Prove the first tick and the ladder in general. State which condition picks P: whole powers for letters, whole powers for steps (differences), or even spacing. Report every charge that each of them allows, 0 and the negative ones too.
- **G2.** A meaning for P counts only if it is a number of the bound pair in general (all d, e), not a fit for 2 and 3. A page must be named, or "no page".
- **G3.** Count the different relations of bound strands with everything that can tell them apart. Nine counts only if nothing on the pages separates two arrows of the same step.
- **G4.** [10] and the factor q are not built in by hand.
- **G5.** Recount.

Second message of the owner (answer to the manager, whether "coherent" means that the strands are observed only at their common tick): "yes, observed only at the common tick, test as principle." So this is a **test**, not an adopted rule. Written before the pages were read and before the script:

> **CT.** Strands bound to L are observed only at ticks at which the turns of all of them are whole powers of q.

- **T1.** A "tick" must be one operation of a page. The candidates are a turn round L^m and m ticks of the clock (the twist). Both are worked out for all degrees, and both results are reported.
- **T2.** The first ticks of all states of the Standard Model are listed. CT fails if charged states that are known to have the same unit of charge get different numbers from it.
- **T3.** Conflicts with the note on gears that line up, and with the owner's card there, are named.
- **T4.** "Each outcome once" counts as explained only if a page gives an outcome the weight 1.
- **T5.** A sixth letter: the candidates are the lines made from the charged strands themselves, that is the singlets. The smallest one with a charge is taken. No other is tried. What it gives is reported for all degrees. (By hand, while writing this rule, I saw that it extends the ladder for the degrees 2 and 3. The target was known to me.)
- **T6.** The factor q and the direction are reported as they come.

Third and fourth message of the owner, relayed while the first results were there: "yes! at an observer can tell apart" and "keep pushing on the common tick and what observer can tell apart". So CT has two parts, both only tested:

> **CT1.** Observed only at the common tick. **CT2.** What counts is each outcome that the observer can tell apart, once.

- **T7.** CT2 counts as on a page only if the page's own rule for "the same to an observer" gives each outcome the weight 1.
- **T8.** Who sees the tick is asked for strands and for whole bodies, and states with the same electric charge must come out alike.

Further messages of the owner, relayed while I wrote: "what observer can tell apart--> discretre chararcter states/LCM"; "keep pushing on who sees tick 15, light's vacuum pairs. knot language is deprecated"; "knot only observation cap cup". So this note speaks of strands, and of strands closed by cap and cup. Added before the check:

- **T9.** The common tick is stated as the LCM of the periods of the characters. An average over one period counts as the same rule only if it gives the same result, for real q.
- **T10.** For light the electric charge is used, with *every* strength of its line. CT passes for light only if some strength gives one even ladder. If none does, this is said as a failure.

One more hint of the owner: "wick time". Added before the page was read:

- **T11.** The operation of CT2 counts as the thermal step of the page `def:reeb-thermal-circle` only if that step, as the page defines it, has the same exponents on the *bound* strands, with no factor put in for the line.

## 2. Answer

1. **Yes, being bound to L spaces the letters of V and W evenly, and the book's own clock does it.** After d + e ticks all charged strands have whole powers of q, for the first time. In the Standard Model this is **tick 5**. There the letters of V and W, taken together with the weight of the trace, are one even ladder of five. No joining is used.
2. This holds for neighbouring degrees only (d and d + 1). With turns round L in place of the clock it holds for all coprime degrees, at the charge P = de(d+e)/2, here 15.
3. Tick 5 is the better reading. It is an operation of a page, it is the same for quarks, electron and proton, and closing the sum of the two strands (V or W, each with its line) by cap and cup after five ticks shows the whole ladder in one operation.
4. **CT2 is not on the pages in the form that is needed.** The book's quotient keeps how often an outcome occurs. That gives [5]², and not [9]. And for the book's processes the letters are no outcomes at all.
5. **CT fails for light, and so it does not reach alpha.** By electric charge the five letters give seven outcomes. And for *no* strength of its line are the letters of V and W one even ladder (section 5b).
6. **A sixth letter exists, and only for the degrees 2 and 3.** The smallest charged singlet, the one of the right-handed electron, stands exactly on the next place of the ladder. Five against six letters then give q^(±1)[10].
7. So [9] and q[10] both appear as counts of different outcomes. **This is not a derivation.** Why they are multiplied, why each outcome counts once, and why the product belongs to light are all open, and the target was known. With the two principles the count is nine again.

| Rule | Result |
|---|---|
| G1, first tick and ladder | **proved**, for turns and for the clock |
| G2, meaning of P | half the charge of all arrows between the strands; no page |
| T1, one operation | the clock, closed by the trace |
| G3, different relations | **13** if the line charge is read too, 9 if not |
| T2, T8, electron and proton | **equal**; but whole bodies fail the test, strands pass |
| T9, LCM | **yes** for the tick; the average over a period is **not** the same |
| T10, light | **fails**, for every strength of its line |
| T11, thermal step | same shape, but it does **not** see the line: five outcomes, not nine |
| T4, T7, each outcome once | **no page**: the page's rule keeps the multiplicities |
| T5, sixth letter | the singlet of charge 6; only for 2 and 3 |
| T6, factor q | appears with the sixth letter; its direction is a choice |

## 3. The first common tick

**Lean**: `QOU/Electromagnetism/CommonTick.lean`. Two strands of degrees d and e are bound to L with the charges e and −d. On main: u^(de(d+e)) = q for the unit charge (`strength_of_bound_line`), and the charged strands have the common scale s = q^(-1/(d+e)).

**Turns round L.** A turn round a charge m multiplies the charge n by q^(2nm/(de(d+e))).

- Both strands get whole powers exactly when 2m is a multiple of de(d+e) (`whole_for_letters_iff`, coprime degrees). So P = de(d+e)/2, which is 15.
- At P the letters are one ladder (`letter_add_iff`, `letter_disjoint`, `ladder_sum`): q^e[d] + q^-d[e] = [d+e].
- *For steps only, the tick comes earlier.* Between the two strands only the difference counts, and it is whole when 2m is a multiple of de (`whole_for_steps_iff`), which is m = 3. There is no even ladder there. So "whole for each letter" is part of the principle.
- *What P is.* There are de arrows from W to V, each with the charge d + e. So P is half the charge of all of them together. This holds for all degrees. No page has this.
- *Who carries it?* The lines that can be made from the charged strands are the singlets, with charges that are multiples of de = 6. So no line of charge 15 is made of them. 15 turns round the unit of L do the same as one turn round charge 15, but the unit line is not a state of charged matter either.

- *As an LCM.* The period of a strand is the least charge at which its own turn is whole: for V it is d(d+e), halved if that is even (5), and for W it is e(d+e), halved if that is even (15). P is the LCM of the two (`period_iff`, `common_iff_periods`; swarm manager). For the clock both periods are d + e.
- *One operation here too.* The turn round L^P is a number on each strand with its line. Close the *sum* V ⊕ W, each with its line, by cap and cup, with L^P running through it. The value is the trace times the turn, q^e[d] + q^-d[e] = [d+e] (swarm manager). It is larger than [d] + [e], the value without the line. So this does not contradict the earlier note, in which a closed strand with equal weights never costs a charge anything.

**No average.** Between the common ticks the exponents have fractional parts, and these are characters of the cyclic group of order P. If q^(1/P) were a root of unity, an average over a period would remove them. But q is real. Then q^(1/P) is a number above 1, nothing cancels, and the average over ticks is a sum of positive terms. One can project onto whole powers by hand, as a grading. But this keeps tick 0 as well, where there is no even ladder of step q², and it keeps V alone at the ticks 5 and 10. So the average is another rule, and "only at the common tick" stays a rule of its own.

**The clock** (`def:categorical-time`). One tick multiplies a strand by its twist. Charged strands have q^(d − 1/(d+e)) and q^(e − 1/(d+e)), here q^(9/5) and q^(14/5).

- m ticks are whole exactly when d + e divides m (`whole_clock_iff`). So the first common tick is **d + e = 5**.
- After it the two strands differ by q^((d+e)(e−d)). This is the right distance for one ladder exactly when e = d + 1 (`clock_gap_iff`, `clock_ladder`). For 2 and 3: V has 10, 8, and W has 16, 14, 12.
- After ten ticks there is no ladder any more: 19, 17 and 30, 28, 26. So CT1 must say "at the *first* common tick".

*A correction to the earlier note.* It said that five ticks are chosen for the ladder. Now there is a reason for 5 that does not look at the ladder.

**One operation.** The clock multiplies all letters of a strand alike, and the distances inside a strand come from the quantum trace. But closing an object by cap and cup after five ticks is one operation of the book. For the sum V ⊕ W, each with its line, its value is q^9[2] + q^14[3] = q^12[5]. This is for the one object that is *either V or W*. Axiom S1 uses this sum, in its exterior algebra. Two strands **side by side** give the product instead, q^9[2] · q^14[3] = q^23[2][3], and there is no ladder of five in it (independent reader). So the ladder is not put together by hand if the observer closes the strands. He then sees one number, and not its five parts.

## 4. Who sees tick 5?

*Every body.* A body of k charged strands (duals counted negative) has the twist q^(a − k²/(d+e)) with a whole. The reason: each strand brings s and each pair s², up to whole powers of q, so s^(k²) in all. So **after d + e ticks every body has a whole power**, of any colour. The danger "only bodies with open colour see the tick" concerns the turns round charge 15, where bodies without colour are whole already at 5, and not the clock.

| state | twist | first tick of the clock | first turn |
|---|---|---|---|
| quark doublet, right u, right d | 21/5, 16/5, 14/5 | 5 | 15 |
| lepton doublet, right electron, Higgs | 9/5, 6/5, 9/5 | 5 | 5 |
| nucleon | 9/5 | 5 | 5 |
| right neutrino, W, gluon | 0, 4, 6 | 1 | 1 |

For the turns: a body has no colour exactly when e divides its line charge (`colourless_iff`). So the electron and the proton agree there as well.

**But the first tick of a whole body must not set the strength.** It is 1 whenever k is a multiple of 5. The W boson and the charged pion have k = 0, and a nucleus with A nucleons has k = 6A, so a nucleus with A = 20 has the first tick 1 and one with A = 19 has 5. Their electric charges are counted in the same unit. So CT1 on bodies is refuted. CT1 survives only for the *strands*, as its text says: 5 is the common tick of the two strands, and so one number for all.

*The card of the owner* ("Only the ticks line up") says that the strength of L stays open until a rule is found. Here the strength is that of bound strands, which is the one-scale premise. CT1 needs it, since without it the clock of the charged strands has no common tick at a fixed place. *The note on gears* says that selecting common ticks and the lined-up line are two alternatives. There the line undoes each tick, and then every tick is common. With bound strands the line does not do this, so CT1 is the first of the two alternatives.

## 5. What can an observer tell apart? (CT2)

**What is right.** An observer who reads only the total factor of a pair at the common tick finds 2(d+e) − 1 values, [9] if each counts once (`outcomes_same`). The algebra made by this one operator has the dimension 2(d+e) − 1, and its trace on itself is [2(d+e) − 1] (swarm manager).

**What is against it.**

- *The page keeps the multiplicities.* The observable quotient of the book merges two processes when every readout agrees. The readout itself is not changed by this. So the trace on the quotient is the old one: each outcome with the number of pairs that give it, 5 − |j|. This is [5]². The trace of the algebra on itself is a *different* readout. CT2 is this change, and it is new.
- *Letters are not processes.* An elementary strand has only numbers as processes. For the book the clock on the bound pair has two values, and on a strand with a dual strand it has four: 0, 4, 6 and 5. The letters are seen only after the transcription, and only if the observer reads the weight of the trace as well.
- *The line charge tells more apart.* A step of 2 inside V is neutral. The same step between V and W has the charge 5. Who reads the charge as well finds **13** outcomes.
- *Light reads the electric charge.* The letters have the charges 1, 0 (V) and −1/3, three times (W). Their differences are 0, ±1, ±1/3, ±4/3: **seven** outcomes. So the observer of CT2 is not light. He is somebody who sees the factor of the clock and nothing else.
- *A strand and its dual get the same factor from the clock.* So a difference of exponents needs five ticks forward on one partner and five ticks back on the other. That is a reading (an antiparticle runs back), and it is a further part of the rule.

## 5a. Wick time: the thermal step

The page `def:reeb-thermal-circle` has the step σ_q. It multiplies a matrix element with the left weight ℓ and the right weight r by q^-(ℓ + r). It is the modular automorphism, and its character is the weight with which a cap closes a strand.

*What fits.* For one strand of five letters ℓ + r runs over −8, −6, ..., 8. These are the nine exponents of CT2. So the operation of CT2 has the shape of a thermal step, and the page gives a reason why an observer who closes with cap and cup has this weight. This helps with the question "why this operation".

*What does not fit.*

- **It does not see the line.** On L the character of the cap is 1 (this is λ² = 1 of the earlier note, with λ = 1). So on the bound strands the step has only the inner weights: 2, 0, −2 for V, and 4, 2, 0, −2, −4 for W. Together these are **five** exponents, and [5] if each counts once. A matrix element between V and W does not exist, since there is no map between them.
- **Two circles.** The page says in so many words that the thermal circle is not the clock: the clock is there before the transcription and carries no temperature. So the even ladder takes one part from each circle.
- **They can be used together, but no page fixes how.** The thermal step commutes with a step of a charge (Lean on main, `thermalStep_chargeStep_comm_of_preserves`, if the line charge is a grading that the thermal step keeps), so the product is well defined for *every* factor on the charge. In physical language this factor is a chemical potential for L. The even ladder needs one special value of it. The Haar state of the page has none.
- **The conditions on the pages give zero.** The Haar state is unique and has the factor 1 on L. The ribbon condition of `thm:curl-is-twist` leaves λ² = 1. And a neutral vacuum, with each strand and its dual in equal numbers, is not changed by exchanging charge and opposite charge, so λ and 1/λ must be the same, and for λ > 0 it is 1. Each of the three says: *chemical potential zero*. With zero there is no even ladder of step q². So this is not only a missing value. As long as these conditions hold for the closing, the value that the ladder needs is excluded, and the line can come in only through a turn or a tick that is put in before closing.
- **τ = t + iϑ does not join them.** The page on the Wick rotation says that it acts on the spectral parameter only.
- *One cap is half a step.* The cap has the character on one side, and the thermal step has it on both sides. So "closing is one thermal step" needs two caps, one for each end of the matrix element.

So Wick time explains the inner weights and not the line. The failure for light stays as it is.

## 5b. Who sees tick 15, and light

*A body of charge c turns k times round the closed strands.* The charge inside is then n = ck.

| body | first k with whole powers | n | ladder |
|---|---|---|---|
| lepton doublet, nucleon (c = −3, 3) | 5 | −15, 15 | **even**, nine outcomes |
| right electron (c = −6) | 5 | −30 | not even, thirteen outcomes |
| right d, right u (c = −2, 4) | 15 | −30, 60 | not even, thirteen outcomes |

So doublets without colour do see 15, at their fifth turn (swarm manager). But the two sides of the electron do not see the same thing. With the clock there is no such difference, since there the tick belongs to the strands.

*Light* belongs to the unbroken line. There both sides of the electron have the same charge. Let the turn multiply the charge 1 by q^t, for any t. The strength of this line is not fixed here, so all t are allowed. The letters have the exponents 1 + t and −1 (V, charges 1 and 0), and 2 − t/3, −t/3, −2 − t/3 (W).

- *One even ladder with step 2 is impossible, for every real t.* The middle letter of W must differ from −1 by an even number, so t/3 is an odd whole number, and t is odd. But 1 + t must also differ from −1 by an even number, so t is even. The same holds if the charge 1 sits on the other letter of V (**Lean**, `light_no_ladder`).
- *Without the weight of the trace inside V* the exponents t and 0 would need t = 6m, and the five letters span 8, so |m| ≤ 1. Then 0 is taken twice. So no ladder there either (by hand).

So **CT does not give light the nine**.

The reason is simple. The line of light turns the two letters of V *differently*, and it is no longer one number on the strand. The even ladder needs the line that treats V as a whole.

*And the clock?* The fifth tick does not help light either. The number 5 comes from the twists of V and W with their lines, and these contain the weak and the colour part with one scale. So it speaks of the strands **before the vacuum is chosen**. After that the clock is the one of colour and the line of light. It gives the letters of V two different twists, q^(tQ²) with Q = 1 and 0, and W has q^(8/3 + t/9). For no number of ticks and no real t is there one even ladder (exact: six placements of V against W, each way round, none with a whole number of ticks, positive or negative; `common_tick.py`).

**What CT can speak about.** The even ladder belongs to L, with the weak strand and the line both unbroken, or to the clock of the charged strands, which uses the same scale. So CT says something about L at most, and nothing about the strength of light. Light is a mixture of L and a weak part, and its strength is made from two strengths. A step from L to light is needed. I found no page that makes it with these counts. This is the older open point, *at which length the formula is meant*, in another form: the count would belong to the short length, before the vacuum is chosen.

## 6. A sixth letter

By rule T5: the lines made from the charged strands are the singlets, with charges that are multiples of de. The smallest with a charge is de = 6: two V, closed by their volume form. In the Standard Model it has the line charge of the right-handed electron, up to the sign.

- *Turns.* At P it has the exponent de. The next place on the ladder is d + e + 1. These agree exactly when (d − 1)(e − 1) = 2, so **exactly for the degrees 2 and 3** (`next_place_iff`).
- *Clock.* After d + e ticks it has the exponent de, and the ladder ends at 2d². The next place below is 2d² − 2. For neighbouring degrees this agrees exactly for d = 2 (`next_place_clock_iff`). The ladder is then 16, 14, 12, 10, 8, **6**. The sum of the three, closed by cap and cup, has the value q^11[6].

Five letters against these six have ten different outcomes, all shifted by one: q[10] or q^-1[10], depending on which is subtracted from which (`outcomes_next`, for every N). So *under CT2* the two counts are [9] and q^(±1)[10].

**What this is worth.** It is the first place where the factor q comes with the [10] without being put in, and where the degrees 2 and 3 are singled out. It is also a small arithmetic fact, (d − 1)(e − 1) = 2, found by somebody who knew the target. What is missing:

- **why only the singlet is added.** It is not the only body next to the ladder (independent reader). After five ticks, with the weight of the trace, the right up quark stands at 14, 16, 18, and 18 is the next place on the *other* side. The quark doublet stands at 18, 20, 22, 24. The right down quark and the lepton doublet stand on the places of W and of V. With all light bodies the places run on from 6 to 24. So "six" comes from stopping at the singlet;
- why five letters are compared with five *and* with six;
- why the two counts are multiplied. They belong to different pairs, and nobody has shown that both happen together. If each pair counts, the same pairs give [5]² and q^(±1)[5][6];
- why the inverse of the product is the strength of light, with the factor 1. Light is not the observer here;
- the direction. With the clock the singlet and its dual stand on the same place, so the side of the ladder is fixed. But new minus old gives q^-1, and old minus new gives q.

## 7. Choices

Principles of the owner, tested and not adopted: (1) CT1; (2) CT2. Own choices: (3) the first common tick only; (4) the sum of the strands is closed, and not the strands side by side, and the letters count as outcomes, read by one factor that joins the cap weight and the line; (5) the second count is five against six; (6) the sixth letter is the smallest charged singlet and only that, with no other body beside the ladder; (7) the two counts are multiplied; (8) the inverse is the strength of light with the factor 1, although light itself does not see the ladder; (9) the direction.

*The line on the tick.* The tick itself is the clock of the page `def:categorical-time`, and its number 5 follows from the scales of bound strands. So neither "which operation" nor "five" is in the list. What stays on the tick is CT1 (look only there), the word "first" in number 3, since tick 10 is common as well and has no ladder, and in number 4 the joining with the cap weight. So the clock saves one choice against the turns round L, where the charge 15 has to be brought in by something. The nine below are counted with the clock; with the turns they are ten.

**Nine**, as for the chain. Three of the chain's choices were principles of the owner too. What is better than in the chain: nothing is said about an end, a single charge or a chain of curves, and ten is not put in. What is worse: 7 and 8 have no picture behind them at all.

## 8. What could refute or help

- A page or a calculation in which one process contains both comparisons, five with five and five with six. Then the product would have a reason.
- A reason to count each outcome once. Without it the same picture gives [5]² · q^(±1)[5][6].
- For other degrees the picture has no sixth letter on the next place. So it is a statement about the Standard Model, and not about all models.

## 9. Literature and limits

- Twists and full turns of bodies: the balancing rule, a textbook fact, and the pages. The charges of the Standard Model: known. Nothing else was looked up; no paper was opened.
- The independent reader corrected "both strands" to the sum of the two, and named the other bodies beside the ladder.
- The statement on bodies of k strands is by hand, and checked on eleven states.
- No measured value was used. The equality of electric charges is used as a known fact in section 4.
