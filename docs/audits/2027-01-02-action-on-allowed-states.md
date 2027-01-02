# The action on the states that exclusion allows, for q other than 1

Date: 2027-01-02. Status: research note. Thread "Find what pays for a nuclear bond". It continues `2027-01-02-whole-braid-action.md`. No page text, definition or number changes, and no measured value is used.

## 1. Plan, written before the computation

**Question.** At q = 1 swaps are cheap only through states that exclusion forbids. Does a bond remain at q other than 1 when only allowed states are counted, and separate pieces multiply?

**What "allowed" can mean.** `2027-01-02-one-factor-exchange.md` (branch `claude/one-factor-exchange-2027-01-02`) shows that two wishes exclude each other for q > 0, q not 1. Both are tried.

- **A. Separate symmetries.** The crossing of two quarks is the product of the crossings of colour, isospin and spin. A pair is allowed when it lies in a sector antisymmetric as a whole: AAA, ASS, SAS, SSA. A state of n quarks is allowed when it lies in the largest subspace that all crossings keep and in which every neighbouring pair is allowed. Spin is tried in both directions (ratio q^-2 and q^2).
- **B. One factor.** One strand of rank 12 with its standard crossing. Allowed states are those where every crossing acts by the antisymmetric factor.

**Value.** The mean of the word over the allowed states of a connected piece; pieces multiply. The count of states is also reported without division. Trace as cost and as weight are both read. A crossing has any price from zero up, or crossings are counted first. All signs of crossings are allowed, and positive ones only is the second case.

**What I expect, before the computation.** In B every crossing is a number, so a word is seen only through its number of crossings counted with sign. In A I expect the same, because all allowed factors have one sign: two positive self-adjoint operators with the braid relation should be equal. If so, no word gains more by joining nucleons than by the same crossings inside one nucleon.

**To compute.** In A, the number of allowed states of three and of six quarks at q other than 1, in exact arithmetic, for each choice of spin direction. Nothing is chosen by how the pattern comes out.

## 2. Answer

**No bond remains.** On allowed states a braid is seen only through its number of crossings counted with sign. So whatever a braid between nucleons gains, the same number of crossings inside one nucleon gains too. This is proved for every definition of "allowed" in which the crossings keep the allowed states, are self-adjoint there, and have factors of one sign. Both A and B are of this kind.

With separate symmetries (A) exclusion is even stricter. At q = 1.05, 1.11 and 1.16 **no state of two nucleons is allowed at all**.

## 3. Why a braid sees only the number of crossings

**Lemma.** Let S and T be positive, invertible and self-adjoint on a finite-dimensional space, with STS = TST. Then S = T.

*Proof.* Put P = STS and D = S − T. Then PS = (TST)S = T(STS) = TP and PT = (STS)T = S(TST) = SP. So PD = −DP. Hence DPD = −D²P, and since the trace of D²P is the trace of DPD, the trace of DPD is zero. But DPD = (SD)* T (SD), and T is positive, so SD = 0 and D = 0. ∎

Lean: `positive_exchange_eq`, with any trace that detects positivity. If neighbouring exchanges are equal, every word acts as one power of one exchange (`word_sees_writhe`).

**Why it applies.** For real q > 0 the crossing of each label is self-adjoint, and so is their product. On pairs antisymmetric as a whole its factors are 1 on AAA, t_F t_S on ASS, t_W t_S on SAS and t_W t_F on SSA (relative to the common factor). All are positive, for any positive ratios, so for spin in either direction. In B there is one factor only. A common sign, such as the minus sign of fermions, changes nothing.

*In words.* A braid can tell one way of passing from another only if an exchange has factors of both signs, that is, if both symmetric and antisymmetric pairs take part. Exclusion removes one of the two. This is the reason behind the finding at q = 1 in the previous note, and it holds at every q > 0.

A further label, such as a place for each nucleon, does not change this, as long as the crossing includes it and exclusion is asked of the whole pair.

## 4. Why nothing binds

*Value and price.* A piece has the value of its word, averaged over its allowed states, and separate pieces multiply. Let the exchange act on the allowed states by one factor x. That is so in B, and in A for three or more quarks (section 5). A word with c crossings and signed number e then has the value x^e, for any number of nucleons. By `one_place_does_as_well`, |e| crossings at one place between two quarks of one nucleon have the same value, and |e| ≤ c. So for every price of a crossing from zero up, with the trace as cost or as weight, and also with crossings counted first, **separate nucleons do at least as well as any braid that joins them**. With positive crossings only, e = c, and the same holds. If each strand must return to its own place, c is even, hence e is even, and the word at one place also returns them.

The comparison uses that a nucleon is allowed. Where it is not (A with spin in the same direction), there is nothing to compare.

*Counting states instead of averaging.* If the value is not divided by the number of allowed states, joining changes that number. I worked this out for whole nucleons as single strands with isospin and spin of the same ratio, all at one place, and for the trace without crossings. Apart, a proton and a neutron have [2][2] spin states. Together they have [3] + 1 allowed ones, which is the same number (`pair_counts`). Two neutrons have 1 instead of [2][2]. So with the trace as weight neither pair gains. With the trace as cost two neutrons gain and a proton with a neutron does not, which is the wrong way round compared with the deuteron. I do not use this comparison to choose between the readings.

## 5. How many states are allowed in A

Exact arithmetic modulo a large prime, at a generic q and at q = 1.05, 1.11 and 1.16, with the same result. A count modulo a prime can only be too large, so the zeros are safe. Each row gives the number of states with all labels counted.

| quarks | q = 1 | q other than 1, spin inverse | q other than 1, spin same |
|---|---|---|---|
| 3 | 220 | 84, with the nucleon (4) and the Delta (16) | 184, with the Delta (16), **without the nucleon** |
| 6 | 924 | 7: isospin 0, spin 3 | 14: isospin 0, spin 3, and isospin 3, spin 0 |
| 7 and more | 792 for 7, … | 0 | 0 |

- At q = 1 the counts are those of 12 states taken n at a time, as they must be.
- The six-quark states that survive have spin 3 or isospin 3. Two nucleons reach at most 1 in each. So neither the deuteron kind nor two neutrons are allowed.
- *Seven and more.* In every surviving six-quark state spin (or isospin) is symmetric in all six. Any six neighbours of a longer state are of this kind, so it is symmetric in all. Then colour and the remaining label must have transposed shapes, with at most 3 and 2 rows, and that leaves room for six quarks only.
- All of these states have one factor, as section 4 uses. The factor q⁴ with spin inverse would need three quarks antisymmetric in spin, which two spin states do not allow.

So A shows by counting what the one-factor note shows by algebra: exclusion for quarks of different nucleons and three separate symmetries do not fit together at q other than 1.

## 6. What this closes and what it leaves

- **Closed.** Binding from the trace of a braid alone, with exclusion, at any q > 0. The gains found in the previous note come from states that exclusion forbids.
- **Open.** (1) Allowed states that the crossings do not keep. Then a braid leads out of them, and one has to say what that means. (2) A gain that is not the trace of a braid, such as an energy for each bond; the earlier notes show what it would have to be. (3) Exclusion at the level of a whole nucleon only, where quarks of different nucleons may be in forbidden pairs. That is the previous note.

## 7. Choices used

1. Spin is a label of the strand (not yet on a page).
2. Isospin crosses with the ratio of colour (N71). The lemma does not need it. The counts do.
3. Allowed means: the crossings keep the states, and every neighbouring pair is antisymmetric as a whole.
4. Separate pieces multiply, and the value is an average over allowed states. The other reading is in section 4.

None was chosen by the pattern of nuclei. The price, the sign rule and the reading of the trace are not chosen: the result holds for all of them.

## 8. Sources and limits

Self-adjoint representations of braid groups are studied by Egea and Galina, arXiv:0908.4423; in a search of its text I did not find the lemma. It is elementary and no novelty is claimed. Lean: `QOU/Nuclear/AllowedExchange.lean`, no `sorry`. By hand: that the crossings are self-adjoint, the step to seven quarks, and the comparison in section 4 beyond the two theorems named. The counts are by computer, scripts in the project folder `nuclear-bond-gain/allowed-states/`.
