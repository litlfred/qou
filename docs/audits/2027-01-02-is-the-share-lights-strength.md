# Is the share the strength of light?

Date: 2027-01-02. Status: research note. Work item `qou-vwl3`. No page text. Follows `2027-01-02-the-letter-and-the-share.md` (#23043).

Owner, verbatim, relayed by the swarm manager: *"keep pushing on why this share is light's strength."*

**What is tested.** In one sorted, closed row of `n` strands V, the word "`n-1` alike, the last different" has the share `s = q^(n-1)/[n] - q^n/[n+1] = 1/(q[n][n+1])` (`2027-01-02-why-nine-states.md`, section 3c, version on #22783). The manager reads it as a drop in conductance: for resistors `1, q^-2, q^-4, …` in a row, `G_n = q^(n-1)/[n]`, and `s = G_n - G_(n+1)`. Proposed sentence: *joining the observer's strand changes the conductance of the vacuum row by one quantum `e²/h`, when the first resistor is light's own, `Z₀/2`.*

## 1. Rules, fixed before the results

*Known to me beforehand:* the formula, the target, and the manager's six questions. While reading I saw that `transport-material-boundary` has `h/e² = Z₀/(2α)`, and I expect that the proposed sentence is equivalent to `s = α`. So nothing here is blind.

- **S1.** "Strength" means `α = (Z₀/2)/(h/e²)` and nothing else.
- **S2.** A sentence that is equivalent to `s = α` is a restatement and is called so. It is a reason only if a part of it follows from a page.
- **S3.** All places for `Z₀/2` are computed, for every `n`: the first resistor, the whole row before, the whole row after. Which one is right is decided by what light meets, and not by the number.
- **S4.** Ratio or odds (`1/s` or `1/s - 1`) is decided by what the denominator contains.
- **S5.** Light multiplies a state by a phase that depends on its charge (`field-of-light`). A reading that needs more than this is not light.
- **S6.** No measured value is used, and no comparison with one is made.
- **S7.** "No" is an answer. The choices are counted.

The rules were committed in ca32c7cf74a.

**Two objects, one number** (the checker). In section 3c the word belongs to *one* row of `n` strands. No strand is added, and `[n+1]` is the trace of the same `n` strands. In the circuit `n` strands are `n` resistors, and `[n+1]` needs one more. So nine strands give both numbers in the word, and only `[9]` in the circuit, where a tenth is joined. Sections 3 and 4 are about the circuit, section 6 is about the word.

## 2. Answer

**Not yet. The proposed sentence is the formula itself in the words of a circuit.** But the attack makes it sharper, and it removes one assumption.

1. **Why the change, and not the last resistor: this has an answer.** Adding the last resistor does the opposite of one open channel laid beside the whole row. Conductances side by side add, so a channel shows up as a change.
2. **"One closed strand is one channel" fails as a rule.** The drop is different at every step. At most one step of the row can be one quantum, and the row does not say which.
3. **The first resistor is the weak half.** Light would meet the whole row. The rule of the sheet then decides: the strength is `q^(-(n+1))/[n]`, and not the formula.
4. **No chance is needed.** As a drop in conductance the strength is `s` itself, and the Born rule is not used. If the word is read as the sheet and the other words as the vacuum beside it, the strength would be the odds `s/(1-s)`, and the book's form would not come out.
5. **Light does not single out the word.** It sees only how many letters are charged.

## 3. The change as a channel (question 2)

Let `a` be the resistance of the row of `n`, `b = a + r` that of the row of `n+1`, `r = q^(-2n)` the last resistor. Take `X` with `r X = a b`. Then (Lean, `bypass`, `drop_is_channel`)

> `X` beside the longer row gives exactly the shorter row, and `1/a - 1/b = 1/X`.

For this row `X = q[n][n+1]`, in units of the first resistor (`row_product`). So bypassing the last resistor and opening a channel `X` across the whole row are the same thing for the two ends.

- **Gain.** `transport-material-boundary` says that one open channel has the conductance `e²/h`. Channels lie side by side, and their conductances add. So if there is a channel, it is in the *change*. The last resistor itself lies in the row. Its value `q^(-2n)` is no conductance of a channel, and there is no reason why it should be one.
- **Direction.** The channel is open when the observer's strand is *bypassed*. Joining the strand closes it.
- **Limit.** `X` is defined by the two rows. That it is a channel, and fully open, is put in.

**Every strand one quantum? No.** For `q > 1` the number `q[n][n+1]` grows with `n`. So the drops `1/2, 1/6, 1/12, …` at `q = 1`, and likewise for `q > 1`, are all different. If the strands are equal and each were one channel, all drops would have to be equal. So the sentence can hold at one step only. "One closed strand = one channel" is not a law from which the step at nine follows; it is a statement about that step.

## 4. Where `Z₀/2` sits (question 1)

`drop_over_short` and `drop_over_long` give the ratio for all three places:

| `Z₀/2` is | (drop) · `Z₀/2` |
|---|---|
| the first resistor | `1/(q[n][n+1])` |
| the whole row before | `q^(-n)/[n+1]` |
| the whole row after | `q^(-(n+1))/[n]` |

- **What light meets.** In the definition `α = (Z₀/2)/(h/e²)`, `Z₀/2` is the vacuum as a wave meets it, both sides together (`sheet_reflection`). If the row is the vacuum, light meets the whole row. That gives the second or the third line, and not the formula.
- **Which of the two** (the checker). Lay the channel `X` beside the longer row. Its share of the current is `q^(-n)/[n+1]`, the second line. Its odds are `q^(-(n+1))/[n]`, the third line. In the sheet the strength is the odds, with the vacuum beside it (section 5). So if the longer row is the vacuum and `X` the sheet, the strength is the *third* line (`drop_over_long`). Rule S3 is decided: this is not the formula.
- **The first line needs the vacuum twice:** as one resistor for the unit, and as `n` resistors for the row.
- **A row with one strand is not the vacuum.** It is one strand V. The row without strands has resistance zero.
- **Two sides are not a row.** The two sides of the vacuum lie side by side for a sheet, `Z₀` and `Z₀`. The resistors of the row lie one after the other.
- I found no page with a resistor for a strand, or with `Z₀/2` as the first of several.

## 5. Ratio or odds, chance or not (questions 3 and 4)

**The sheet.** A sheet with the conductance `2a/Z₀` lies beside the vacuum with `2/Z₀`. Of the whole current it takes the share `a/(1+a)`. So the *strength* `a` is the odds of the *share*. The rule is in the denominator: the share contains the sheet, the strength does not.

| Reading of `s` | Denominator | `1/α` |
|---|---|---|
| drop of the conductance, in units of the first resistor | one resistor, without the channel | `1/s` |
| share of the word, *if* the word is read as the sheet and the other words as the vacuum beside it | the whole, with the word itself | `1/s - 1` |

So the two readings are not the same. The book's form needs the first one. Without the premise in the second line, "the share is light's strength" says only `s = α`. With it, the sentence is *not* the book's form. The better sentence is "the *drop* is light's strength", in units of the first resistor.

**Chance.**
- `measurement-observation-intro` says that the book does not derive the Born rule. I found no other page that names it.
- `stationary-measure-is-pivotal-trace` does give chances to words, as the steady state of a hopping process. It is for strands that are not sorted, and the page calls it a way to estimate the trace.
- In the sheet no chance equals the strength as a function of `a`. The amplitude sent back is `a/(1+a)`, its chance is the square, and the chance to be absorbed is `2a/(1+a)²`.
- **Gain:** the drop in conductance needs no chance at all. So this assumption falls away. The price is section 4.

## 6. Does light read the word? (question 5)

- Light multiplies a state by a phase that depends on its charge (`field-of-light`). It changes no letter. The word is read, and `u` does not become `d`.
- But the phase depends only on the *number* of charged letters. All `n` words with one different letter get the same phase. Together they have the share `q^(n-2)/[n+1]`, and `[n]` does not occur in it.
- To find the different letter in the *last* place, all strands must be read one by one. That is more than this phase does.
- The share belongs to one state of the row. The strength of light is the same for every charged thing. A word in one state is a property of matter; a conductance of the vacuum is a property of light. This also speaks for the drop and against the word.

**So the picture of the word does not survive as light.** The number does, as a property of the row.

## 7. What it replaces in the book (question 6)

`em-coupling-projection` chooses three things, the numerator `q⁻¹`, the 9 and the 10, and it says that the coupling "is taken to be" their quotient.

| Chosen there | With the row |
|---|---|
| 10 | follows from 9: in the circuit by one more strand, in the word as the trace of the same nine |
| `q⁻¹` | follows, up to one yes or no: which letter is the equal one |
| 9 | still chosen |
| "is taken to be" | still there, now as the sentence below |

The row itself is new and is put in: nine strands V, sorted, closed by the trace.

## 8. The shortest honest sentence

> **Assumption.** Nine strands of the vacuum are a row of resistors `1, q⁻², …, q⁻¹⁶` in units of `Z₀/2`, and joining a tenth closes one open channel.

By section 3 and the page `h/e² = Z₀/(2α)` this says `α = 1/(q[9][10])`, no more and no less. So it is a restatement (rule S2) and not a reason.

**Choices in it:** (1) the vacuum is a row with these resistors; (2) the unit is the first one, and not the whole row; (3) nine; (4) this one step is one open channel. Beside them one yes or no: `q⁻²` or `q²` for the steps. So four choices and one sign, as in #23043. The Born rule is no longer among them.

**What would be a reason:** a page or a proof for (2) or (4) that does not use the number. For (4) the test is hard, because of section 3: it must explain why the step from nine to ten is one quantum and the other steps are not.

## 9. Checks

- **Lean** (compiled directly, standard axioms, no `sorry`): `QOU/Electromagnetism/SeriesRow.lean` with `row_sum`, `row_product`, `bypass`, `drop_is_channel`, `drop_over_short`, `drop_over_long`, for every `n` and any commutative ring with `q q' = 1`. The full library was not built.
- **By hand:** the growth of `q[n][n+1]`, the shares of the sheet, and sections 6 to 8.
- **Searched:** the pages for the Born rule, for `Z₀`, and for Landauer's conductance. A page with other words may have escaped me.

## 10. Does the surface single out the step from nine to ten? (added later)

Lead of the swarm manager: on genus 4 a row of loops closed by discs has at most `2g+1 = 9` loops (`2027-01-02-why-nine-states.md`, section 3a). So the tenth strand would be the first that does not fit. Target known, nothing here is blind. Rules S1 to S7 stay.

**Answer.** As stated the lead fails, by a shift of one and by the parity. But the step *is* singled out by another property: it is the last one that fits, and the only one whose new loop can never be new on the surface. That gives no quantum.

**The count** (ends from the rank of the table of crossings of the loops, exact; `n` strands have `n-1` loops):

| Strands `n` | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Loops | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| Ends (holes) | 1 | 2 | 1 | 2 | 1 | 2 | 1 | 2 | 1 | 2 | 1 |
| Genus of the row | 0 | 0 | 1 | 1 | 2 | 2 | 3 | 3 | 4 | 4 | 5 |
| Fits on genus 4 | yes | yes | yes | yes | yes | yes | yes | yes | yes | yes | no |

There is never a third hole.

**Against the lead:**

1. **Shift.** `[9]` and `[10]` belong to 8 and 9 loops, and 9 loops still fit. The first strand that does not fit is the *eleventh*.
2. **Parity.** The step to ten strands opens a second end. So does every step from an odd to an even number. The step back to one end follows each time. So ends do not single out nine.
3. **Sign.** In section 3 joining the strand *closes* a channel. Here joining it opens an end. If ends were channels, the sign would be the opposite one.

**What counts as a channel** (question 2). On `transport-material-boundary` a channel is a mode of a wire, with a transmission `T` between 0 and 1 and the conductance `(e²/h) T` for each spin. So channels are counted by *states*, and neither by ends nor by loops. Ends are where a current can enter and leave. Two ends are needed for a conductance, but they do not say how many channels lie between them.

**What does single out the step, for every genus `g`** (question 3).

- It is the last step that fits: from `2g` to `2g+1` loops.
- A surface of genus `g` has room for `2g` independent loops. Up to `2g` loops, each loop of such a row can be new. **The loop `2g+1` never is.** The loops number 1, 3, 5, …, `2g+1`, with suitable directions, together bound one half of the surface (a sphere with `g+1` holes), so their sum is zero. With that loop comes the second disc. The two cancel, and the surface stays as it was.

So at this one step the row grows and the surface does not. This is a property without the number 9 in it; the 9 comes from `g = 4`.

**Read as an opponent:**

- *The genus is put in,* as before.
- *The chain does not see it.* The dependence holds for the crossings with their signs, `V - Vᵀ`. In the formula of the book this is the value `q² = -1`. For real `q > 0` the form is `qV + q⁻¹Vᵀ`, up to the choice of the side, and its determinant for `2g+1` loops is `[2g+2]`, which is not zero. So in the circuit the ninth loop is as new as the others, and the drop is one of a smooth sequence.
- *No quantum follows.* "The surface does not change" suggests a change of zero just as well as a change of one. No page links a loop with its disc to `e²/h`.
- *Two other steps could claim the same.* The step to `2g` loops is the first that leaves only a disc. The step to `2g+2` is the first that does not fit.

**So:** a real reason for a last step, and not for its size. The choices of section 8 stay: nine is exchanged for genus 4, and "this one step is one channel" is not touched.

**Checks.** The table: exact, and the same counts are in `2027-01-02-fsc-phase7-synthesis.md` and in `why-nine-states`. The rest by hand. No Lean.
