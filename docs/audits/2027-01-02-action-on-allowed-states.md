# The action on the states that exclusion allows, for q other than 1

Date: 2027-01-02. Status: research note. Thread "Find what pays for a nuclear bond". It continues `2027-01-02-whole-braid-action.md`. The lemma and the statement on words are on the page `prop:braid-on-allowed-states`. No definition or number changes, and no measured value is used.

## 1. Plan, written before the computation

**Question.** At q = 1 swaps are cheap only through states that exclusion forbids. Does a bond remain at q other than 1 when only allowed states are counted, and separate pieces multiply?

**What "allowed" can mean.** `2027-01-02-one-factor-exchange.md` (branch `claude/one-factor-exchange-2027-01-02`) shows that two wishes exclude each other for q > 0, q not 1. Both are tried.

- **A. Separate symmetries.** The crossing of two quarks is the product of the crossings of colour, isospin and spin. A pair is allowed when it lies in a sector antisymmetric as a whole: AAA, ASS, SAS, SSA. A state of n quarks is allowed when it lies in the largest subspace that all crossings keep and in which every neighbouring pair is allowed. Spin is tried in both directions (ratio q^-2 and q^2).
- **B. One factor.** One strand of rank 12 with its standard crossing. Allowed states are those where every crossing acts by the antisymmetric factor.

**Value.** The mean of the word over the allowed states of a connected piece; pieces multiply. The count of states is also reported without division. Trace as cost and as weight are both read. A crossing has any price from zero up, or crossings are counted first. All signs of crossings are allowed, and positive ones only is the second case.

**What I expect, before the computation.** In B every crossing is a number, so a word is seen only through its number of crossings counted with sign. In A I expect the same, because all allowed factors have one sign: two positive self-adjoint operators with the braid relation should be equal. If so, no word gains more by joining nucleons than by the same crossings inside one nucleon.

**To compute.** In A, the number of allowed states of three and of six quarks at q other than 1, in exact arithmetic, for each choice of spin direction. Nothing is chosen by how the pattern comes out.

## 2. Answer

**No bond remains when the value of a braid is an average over allowed states**, and crossings may also be placed inside a nucleon.

1. In every definition of "allowed" in which the crossings keep the allowed states, are self-adjoint there and have factors of one sign, all exchanges of a connected piece are one and the same operator. So a word is seen only through its signed number of crossings. This is proved (section 3).
2. If this operator is moreover one number, the same for a nucleon and for the joined piece, then whatever a braid between nucleons gains, the same crossings inside one nucleon gain too. That holds in B, and in A for three or more quarks (sections 4 and 5).
3. With separate symmetries (A) exclusion is even stricter: **for every real q > 0 other than 1, no state of two nucleons is allowed at all.**

## 3. Why a braid sees only the signed number of crossings

**Lemma.** Let S and T be positive, invertible and self-adjoint on a finite-dimensional space, with STS = TST. Then S = T.

*Proof.* Put P = STS and D = S − T. Then PS = (TST)S = T(STS) = TP and PT = (STS)T = S(TST) = SP. So PD = −DP. Hence DPD = −D²P, and since D²P and DPD have the same trace, the trace of DPD is zero. But DPD = (SD)* T (SD), and T is positive, so SD = 0 and D = 0. ∎

Lean: `positive_exchange_eq`, with any trace that detects positivity. If neighbouring exchanges are equal, every word acts as one power of one exchange (`word_sees_writhe`). The trace in the lemma is the ordinary one on the allowed states. The value of a word may still use the quantum trace.

**Why it applies.** For real q > 0 the crossing of each label is self-adjoint, and so is their product. On pairs antisymmetric as a whole its factors are 1 on AAA, t_F t_S on ASS, t_W t_S on SAS and t_W t_F on SSA (relative to the common factor). All are positive, for any positive ratios, so for spin in either direction. In B there is one factor only. A common sign, such as the minus sign of fermions, changes nothing.

*In words.* A braid can tell one way of passing from another only if an exchange has factors of both signs, that is, if both symmetric and antisymmetric pairs take part. Exclusion removes one of the two. This is the reason behind the finding at q = 1 in the previous note.

A further label, such as a place for each nucleon, does not change this, if its crossing is self-adjoint with a positive ratio, and exclusion is asked of the whole pair. This is only about what a braid can see. Whether the exchange is then one number, and how many states are allowed, has to be checked again.

## 4. Why nothing binds

**Value.** A piece has the value of its word, averaged over its allowed states, and separate pieces multiply. Let the exchange act on the allowed states by one factor x. A word with c crossings and signed number e then has the value x^e. By `one_place_does_as_well`, |e| crossings at one place between two quarks of one nucleon have the same value, and |e| ≤ c. So **separate nucleons do at least as well as any braid that joins them**. This holds for every added price of a crossing from zero up, with the trace as cost or as weight, and also with crossings counted first. With positive crossings only, e = c. If each strand must return to its own place, c is even, hence e is even, and the word at one place also returns them.

Details of the reading:

- *Price as a factor.* If each crossing multiplies the value by t < 1, add cancelling pairs at the same place: c − |e| is even, so one place reaches the same value with exactly c crossings.
- *Framing.* One framing factor for each signed crossing is part of x.
- *A factor for each closed strand* is not covered, unless each strand returns to its own place. Otherwise the number of closed strands can differ.
- *Crossings inside a nucleon.* They are allowed here and cost no more than between nucleons. The previous note inserted them only between nucleons. Under that rule a joined word can gain x^e against 1. In B this is the same for every three quarks, and in A no two nucleons are allowed.
- *No best word.* If the price does not outweigh x, one nucleon alone gains without limit.
- *What a nucleon is.* In B the separate labels are lost, so "nucleon" means any three quarks, and a proton is not told from a neutron. In A the statement is only formal for nucleons: with spin inverse two of them have no allowed state, and with spin the same not even one has.

**Counting states instead of averaging.** If the value is not divided by the number of allowed states, joining changes that number, because separate pieces multiply without exclusion between them.

- *Whole nucleons as single strands* with isospin and spin, all at one place, no crossings. Apart, a proton and a neutron have [2][2] spin states. Together they have [3] + 1 allowed ones, which is the same number (`pair_counts`). Two neutrons have 1 instead of [2][2]. So with the trace as weight neither pair gains. With the trace as cost two neutrons gain and a proton with a neutron does not.
- *Quarks in B.* Joined there are [12 choose 6] states and apart [12 choose 3]², which is more. As a cost, any six quarks gain from the count alone.
- *Quarks in A.* The trace for two nucleons is zero.

So as a cost the count favours joining whatever the nucleons are, or two neutrons and not a deuteron. I do not use this to choose between the readings.

## 5. How many states are allowed in A

All labels are counted. For q other than 1 the counts hold for every real q > 0.

| quarks | q = 1 | q other than 1, spin inverse | q other than 1, spin same |
|---|---|---|---|
| 3 | 220 | 84, with the nucleon (4) and the Delta (16) | 184, with the Delta (16), **without the nucleon** |
| 6 | 924 | 7: isospin 0, spin 3 | 14: isospin 0, spin 3, and isospin 3, spin 0 |
| 7 and more | 792 for 7, … | 0 | 0 |

*Why, for every q.* By the lemma all exchanges on allowed states are equal, with factor 1 or q⁴. The full twist of the first k strands acts on a shape of k boxes, up to sign, by q² to the power k(k−1)/2 + (sum of column minus row over the boxes). So these exponents for colour, isospin and spin, with spin counted negatively when it is inverse, add up to p·k(k−1), with p = 0 or 2. Checked for k = 2, 3, … this leaves for six quarks only (colour; isospin; spin) = (222; 33; 6) with spin inverse, and this together with (222; 6; 33) with spin the same. For seven quarks it leaves nothing, hence nothing for more. Each shape that is left is allowed exactly once: one label is fully symmetric and the other two pair to one state, or, for the nucleon, colour is fully antisymmetric.

*Checks.* Exact arithmetic modulo a large prime at q = 1.05, 1.11, 1.16 and at a generic q gives the same numbers. An independent reader got them again from explicit crossings, with other code and without assuming any factor.

*Two nucleons.* Two nucleons, each of spin ½ and isospin ½ and with no label of relative motion, reach at most 1 in each. The six-quark states that survive have spin 3 or isospin 3. Moreover any three neighbouring quarks in them are fully symmetric in spin or in isospin, so they never form a nucleon. So neither the deuteron kind nor two neutrons are allowed.

So A shows by counting what the one-factor note shows by algebra: exclusion for quarks of different nucleons and three separate symmetries do not fit together at q other than 1.

## 6. What this closes and what it leaves

- **Closed.** Binding from the averaged trace of a braid, with exclusion for every pair of quarks, at any real q > 0, when crossings may also be placed inside a nucleon. Under A or B, the gains found in the previous note come from states that exclusion forbids.
- **Not closed.** Without averaging, the number of allowed states depends on joining (section 4).
- **Open.** (1) Allowed states that the crossings do not keep. Then a braid leads out of them, and one has to say what that means. (2) A gain that is not the trace of a braid, such as an energy for each bond; the earlier notes show what it would have to be. (3) Exclusion for whole nucleons only, where quarks of different nucleons may be in forbidden pairs. The previous note imposed no exclusion for q other than 1, and section 4 has only the count without crossings.

## 7. Choices used

1. Spin is a label of the strand (not yet on a page).
2. Isospin crosses with the ratio of colour (N71). The lemma does not need it. The counts do.
3. Allowed means: the crossings keep the states, and every neighbouring pair is antisymmetric as a whole.
4. The value is an average over allowed states. Separate pieces multiply, without exclusion between them.
5. Crossings may be placed inside a nucleon at the same price.

None was chosen by the pattern of nuclei. The price, the signs allowed and the reading of the trace are not chosen: the result holds for all of them, within the details of section 4.

## 8. Sources and limits

- Self-adjoint representations of braid groups are studied by Egea and Galina, arXiv:0908.4423. A word search of its text did not show the lemma. The lemma is elementary and no novelty is claimed.
- Lean: `QOU/Nuclear/AllowedExchange.lean`, no `sorry`. It has the lemma, the statements on words (`allowed_word` and `allowed_word_one_place` join them) and the count for a proton and a neutron. It does not have the link from the lemma to the crossings, the counts of section 5, or the statements on strands that return and on positive words.
- Scripts are in the project folder `nuclear-bond-gain/allowed-states/`: `dims.py`, `atq.py` and `twist.py`.
- An independent reader checked the note and asked for ten corrections. All are made. The corrected text was not read again.
- After the plan was committed I added: whole nucleons as single strands, and the twist argument (from the reader).
