# Can the ten strands be derived from the general model?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Owner, relayed by the swarm manager: "and we need 9 strnads for the SM...", "can we dervie from QOU model general?", "keep pushing on the FSC, derive the 10 strands from general QOU". The reading below is the manager's.

**Reading.** Strands V of degree d and W of degree e, n = d + e letters. Matter of one generation is the exterior algebra on the n letters. A *leg* adds one letter or removes one: 2n legs. The photon uses two legs. Ordered pairs of different legs: 2n(2n - 1).

## 1. Rules, fixed before the checks

- **E1.** The axioms of the general model force the exterior algebra on all n letters. I state what is an axiom of the Standard Model only.
- **E2.** The charge of the photon is made of two legs, and the legs are counted without a choice.
- **E3.** For general q the legs count as [2n] and the ordered pairs as [2n][2n-1]: either the symmetry of the legs gives this q-dimension, or the legs are 2n copies of one Hecke strand, as in `prop:koszul-dirac`.
- **E4.** The coupling is the share of one ordered pair, for the charge of the model.
- **E5.** The factor q has a reason.
- **E6.** A reason excludes the other count, pairs of letters n(n-1)/2.

Formulas first, for all d and e; the values d = 2, e = 3 only at the end. *Derived* needs all six.
Not blind: the target 10 x 9 and both counts were known before this commit.

The rules were committed in e880e38d42.

## 2. Answer

**Selected. The plain number 10 follows from the axioms of the Standard Model. The q-number [10] does not.**
E1 holds in part. E2 holds for the 10 legs, and not for the 90. E3, E4 and E5 fail. E6 holds.

| Count | General | d = 2, e = 3 |
|---|---|---|
| legs | 2(d + e) | 10 |
| ordered pairs of legs | 2(d + e)(2(d + e) - 1) | 90 |

So to the owner's question "can we derive it from the general model?": **the formula 2(d + e) is general. The value 10 needs the degrees 2 and 3, which are axiom S0 of the Standard Model.**

## 3. What holds

- **E1.** The exterior algebra on the letters of W_x + V_y is axiom S1 (`def:standard-model`), one generation. In the general model it is not forced. With it, no new number enters: n = d + e.
- **E2.** One leg maps a generation to its dual, since it changes even to odd. So an operator on one generation needs an even number of legs, and two is the least. The charge is a sum of two-leg operators (exact). All 32 states are used, leptons too. Copies of the generation change nothing. No quark is counted inside a body, so the confinement argument does not apply.
- **The 90 is a choice.** Two different legs anticommute up to a number. So (a, b) and (b, a) give the same operator, up to sign and a number. There are 45 two-leg operators, and counting ordered pairs is a choice.
- **E6.** Pairs of letters, n(n-1)/2, are the *states* with two letters. Legs are *operators*. The photon is an operator, so the legs are the fitting count. The two numbers agree only at n = 5 (by hand: n - 1 = 4).

## 4. What fails

*E3, the q-number. This is the decisive gap.*
- The only relation between legs is that adding and removing the same letter pair to 1 (exact, n up to 5). So the symmetry of the legs is that of a quadratic form, so(2n), and not gl(2n). An exchange of all ten legs as equal strands is not a symmetry.
- For so(2n) the legs count as **[2n-1] + 1**, here [9] + 1, and not as [10]. Pairs count as [9][5](q^2 - 1 + q^-2) at n = 5, and not as [9][10]/[2].
- With the crossings of V and W themselves, the legs count as 2[d] + 2[e], here 2[2] + 2[3].
- In `prop:koszul-dirac` the square of D is <N> on N strands of *one kind that are present*. Legs are kinds of letters, not strands that are present. Matter on n letters has at most n exterior strands. So "D squared on ten strands" has no object here.

*E4, the share.* The charge is not one pair of legs but a sum over the five letters, with the charges 1, 0, -1/3, -1/3, -1/3. Its size is 4/3 in units of one pair. So the natural share of the charge among the 45 pairs is not 1/90.

*E5.* Nothing in this count gives a factor q.

## 5. The dangers of this count

The target 90 was known, and two counts hit 10. That is a warning. The count of legs passes as a reason for the plain 10. The claim [9][10] would need that the ten legs are ten equal Hecke strands, and the relations of the legs say that they are not.

*Worth a look:* the so(10) count gives [9] + 1, so a [9] with the right q-form does appear, together with a 1. I do not use it, since it gives no [10].

## 6. Limits

Script: `scripts/ten_legs_check.py`, exact. By hand: that the parity of legs forces an even number. so(10) and its 16 states are standard (Georgi; Fritzsch and Minkowski), from memory. No Lean.
