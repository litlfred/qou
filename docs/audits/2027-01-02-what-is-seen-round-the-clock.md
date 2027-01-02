# What is seen round the clock?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value, no claim on the strength of light.
Follows `2027-01-02-why-the-closings-vanish.md`. That note left open why V and W together should have the values of the clock. The lead is the manager's, who had computed it before these rules were written: the target was known.

## 1. Rules, written before the pages were read for this question

- **K1.** "Only the empty strand is seen in the joint complex" counts as a reason only if a page makes the *total* degree `i + j` of `Λⁱ V ⊗ Λʲ W` meaningful, and not each corner `(i, j)` by itself. The differential of the complex, the charge and S1 are the three places to look.
- **K2.** Which trace, with or without signs, is taken from the page.
- **K3.** The genus is computed for every choice of one seen degree, not only for 4.
- **K4.** "The free single strand is the observer or the Higgs strand" needs a page.
- **K5.** An opponent's section, and a count of choices. A negative answer is a result.

## 2. Answer

1. **The manager's count is right.** At the clock every corner `Λⁱ V ⊗ Λʲ W` has a trace that is not zero. Only the sums over a level `k = i + j` vanish, for `k = 1, 2, 3, 4`. Left over are the empty strand and `Λ² V ⊗ Λ³ W`, which S1 makes empty too.
2. **The differential gives no reason for adding up a level.** It never mixes corners.
3. **The book's clock does.** One tick multiplies a corner by a power of `q`. What is not whole in the exponent is `-k²/5`. It depends on the level only, and it is the same for `k` and `5 - k`. So the broken part of the tick sorts everything into three classes: the empty strand, `{1, 4}` and `{2, 3}`.
4. **These are the known particles.** Class `{1, 4}` is the lepton doublet with the right down quark. Class `{2, 3}` is the quark doublet with the right up quark and the right electron. (Each with its antiparticles.)
5. **Genus four in one sentence:** S1 makes the trace of `F` zero, and the class `{2, 3}` is not seen. This replaces "one condition of degree 2 and one of degree 3" by *one* condition, and equal weights come with it.
6. **Electric charge** tells the two classes apart: only `{1, 4}` has neutral states. But taken seriously it gives spheres and not genus 4 (section 6a).
7. **Still open:** no page says why the class `{2, 3}` should not be seen. And "round the clock" needs `q²` to be a fifth root of one, but the book's `q` is real.

## 3. Which page makes the level meaningful?

| Candidate | Result |
|---|---|
| Koszul differential (`koszul-pair`, `koszul-dirac`) | **no**. It moves one strand from the exterior to the symmetric side. The numbers of V's and W's stay. So each `(number of V, number of W)` is a complex of its own |
| signs, the graded trace (`koszul-dirac`, item 5) | **no**. It adds over symmetric *and* exterior strands, and it is zero for *every* `F`. So it puts no condition on `F` |
| definition of the exterior states of a sum | **half**. "Level n" is on the page. But the page `exterior-states-of-a-sum-splitting` splits each level into its corners |
| charge | **no**. The corner `(i, j)` has the charge `3i - 2j`. This separates all corners but the two empty ones. Only the charge *modulo 5* knows just the level, since `3i - 2j = 3(i+j) - 5j` |
| S1 | **half**. It knows even and odd levels (matter and antimatter) and the level 5 |
| the clock (`categorical-time`) | **yes**, for its broken part |

**The tick.** For strands of degrees `d` and `e` with the charges `e` and `-d`, one tick on the corner `(i, j)` is `q` to the power

> `i(d+1-i) + j(e+1-j) - (i+j)²/(d+e)`.

**Lean** `corner_tick`, for all degrees, with the denominators cleared, and `charge_level` for the charge. The strength of the line is the one of `2027-01-02-the-first-common-tick-of-bound-strands.md`. The formula gives all values of the table there.

**It depends on this strength** (the checker). V and W alone have the ticks `q^(3/2)` and `q^(8/3)`, and the line adds its strength times the square of the charge. Both charged strands have the same broken part only for the strength `1/30`, up to multiples of `1/5`. For these strengths every corner sorts by level, and for no other. So "the clock sorts by level" says exactly this: V and W, bound to L, have one common scale.

| Broken part | Levels | Corners `(V, W)` and ticks |
|---|---|---|
| 0 | 0, 5 | (0,0): 0. (2,3): 0 |
| `-1/5` | 1, 4 | (1,0), (1,3): `q^(9/5)`. (0,1), (2,2): `q^(14/5)` |
| `-4/5` | 2, 3 | (2,0), (0,3): `q^(6/5)`. (0,2), (2,1): `q^(16/5)`. (1,1), (1,2): `q^(21/5)` |

With "matter or antimatter" from S1 in addition, each level is known by itself. No joining of V and W into one strand is used. That the two classes are the two families of the joined strand is known since Georgi and Glashow. Here they come from the clock.

**How strong is this?** The clock separates more than the classes: the whole part of the exponent is different from corner to corner. To see only the broken part is a choice. It means that whole powers of `q` are not told apart. This is the same idea as "the first common tick" in the note named above, which is itself only a test.

## 4. Which class is seen?

Let `e_k` be the trace on level `k`. Let all levels between 0 and 5 be unseen but one.

| Seen level | Conditions of degree | Arithmetic genus | Without its singular points |
|---|---|---|---|
| 4 | 1, 2, 3 | 4 | 4, Bring's surface |
| 3 | 1, 2, 4 | 9 | 9, smooth |
| 2 | 1, 3, 4 | 19, with ten simple crossings at the points `(1, -1, 0, 0, 0)` (the checker) | 9, the mirror of the one above |
| 1 | 2, 3, 4 | 49 | 4, the mirror of Bring's surface |

- **The mirror** is `F ↦ F⁻¹`. It exchanges the levels `k` and `5 - k` (**Lean** `mirror`). So the seen levels 1 and 4 give the same surface. In the case 1 there are five singular points, one where only one value is not zero. Six sheets meet in each of them, and each costs 9: `49 - 5·9 = 4`.
- **Why the row of level 3 is smooth.** At a singular point of `e₁ = e₂ = e₄ = 0` the three functions `1, x, x³` would be dependent on the values `x` that occur. Then any three different values that occur have the sum zero. So at most three different ones occur. But in this family a value never occurs three times, and two double values `a, b` with a single `c` would need `2a+2b+c = a+b+c = 0`, so `a, a, -a, -a, 0`, where `e₂` is not zero. So this does not happen.
- **With S1.** For an infinitesimal `F`, S1 gives `e₁ = 0`. Then "class `{2, 3}` is not seen" is `e₂ = e₃ = 0`, and this is Bring's surface with level 4 left. With "class `{1, 4}` is not seen" instead, only `e₄ = 0` is new, and the result has two dimensions.
- **Why five.** For any prime `d + e = N`, S1 and "only the class of a single strand is seen" leave one free number. But only for `N = 5` is *one* other class excluded.

## 5. General degrees

At the `N`-th part of a turn the values are all roots of `x^N - 1`. So all levels between 0 and `N` vanish for every `d + e = N`, in whatever way the ticks are given to the strands. Neighbouring ticks are needed only for the corners: then the corner `(i, j)` is a product of two `q`-binomials, and it is not zero.

**The ladder is on a page's operation.** After five ticks the letters of V and W, with the weight of the trace, are `q^12 · [5]` (the note on the first common tick). So its levels are `q^(12k)` times the `q`-binomial of 5 over `k`. They vanish for `k = 1, …, 4` exactly if `q²` is a primitive fifth root of one (script, for ladders up to 8). So "V and W have the values of the clock" says: *the ladder of five at the first common tick, with `q²` a fifth root of one.* This uses a better operator than an `F` by hand. But for real positive `q` every level of the ladder is positive, and nothing vanishes.

## 6. The free single strand

- It is the level 1 or 4: the sum of the traces over V and W, or over their opposites. In matter it is the class with the lepton doublet.
- **Not the Higgs strand.** The Higgs strand has the tick of V, `q^(9/5)`, and is one corner of this class. The level adds the corner of W. On Bring's surface neither corner is zero in general.
- **Not the observer.** I found no page that makes the observer a single strand of this kind.

## 6a. Is electric charge the reason? (the manager's second lead)

Added after the rules; the target was known. The vacuum leaves one letter of V neutral. The other has the charge 1, and each letter of W has `-1/3`.

**The observation is right.** Only the levels 0, 1, 4 and 5 have a state of charge zero. It is the empty strand, the neutral letter of V, "the charged letter of V with all of W", and everything together. Levels 2 and 3 have none (script).

**What "seen" could mean.** Let `F` commute with the charge, and call its values `x₀` on the neutral letter and `x₁, …, x₄` on the charged ones.

| Meaning | Result |
|---|---|
| average over the charge turn of the trace of `turn · F` | keeps only neutral states. On the levels 2 and 3 it is zero for *every* `F`. **No condition on `F`**, and no surface |
| the trace itself shows nothing charged, on every level | the charged parts vanish on all levels. Then `x₁, …, x₄` are a clock of *four*, and `x₀` is free. **Six spheres through one point, not genus 4.** With `tr F = 0` also `x₀ = 0`, and six points are left |
| the same, but for each charge by itself (the checker) | then `F` is zero on all charged letters. **One point** |
| a level without a neutral state has trace zero, the other levels are free | `e₂ = e₃ = 0`, and with S1 Bring's surface |

So the first meaning gives the equation in another sense, as the manager suspected. The second one is the consistent principle, and it gives the *wrong* surface. Its strict form, for each charge by itself, is further still from genus 4. Only the last one works. But it lets the charged states in the levels 1 and 4 be seen and forbids those in 2 and 3. This is a rule for picking levels, not a statement that the vacuum keeps the charge symmetry.

**S1 is still needed** to remove level 1. Level 4 is the one that stays.

**Other degrees.** Let the vacuum leave one letter of V neutral and treat the other `d - 1` alike. Then the charges are `1` and, on W, `-(d-1)/e`. The levels with a neutral state are exactly `0, 1, N-1, N` if and only if `d - 1` and `e` have no common factor (script for `d` up to 5, `e` up to 6; the reason is `a e = j (d-1)`). So it is **not special** for 2 and 3: for `d = 2` it holds for every `e`. But it does tell 2 and 3 apart: if the strand of degree *three* had the neutral letter, levels 2 and 3 would have neutral states as well.

**Verdict:** refuted as a derivation. It stays as a hint, because it names a real difference between the two classes. The count of choices is the same: "the class `{2, 3}` is not seen" is replaced by the rule in the last row.

## 7. Opponent

1. **Two readings again.** `tr F = 0` is for an infinitesimal `F`. The traces on the levels 2 and 3 use `F` as a map. An infinitesimal `F` has trace `0` on *every* level once `tr F = 0`.
2. **Maps only.** Then S1 says `e₅ = 1` and not `e₁ = 0`. With `e₁ = e₂ = e₃ = 0` put in, the surface has genus **76**, five sheets over Bring's with 30 branch points. It is genus 4 only if a common fifth root of one in all values is ignored. The class `{2, 3}` does ignore it, but the axiom does not say that one should.
3. **No turn walks along the surface.** For a turn, level 1 is the conjugate of level 4, up to a phase. If one vanishes, both do, and only the clock is left.
4. **It is still an identity.** That all middle levels vanish for the roots of `x⁵ - 1` is plain algebra. New is only that the broken part of the tick sorts by level.
5. **Real `q`.** At real `q` nothing vanishes at the ladder. Another session works on this.
6. **Why this class?** Seeing the leptons and the down quark but not the up quark and the electron is not something one observes. Section 6a has the best hint so far.

## 8. Choices

| Before | Now |
|---|---|
| one condition of degree 2, one of degree 3, equal weights | the class `{2, 3}` is not seen: **one** choice |
| | only the broken part of the tick is read: a choice |
| | levels 2 and 3 are read separately. The broken part does not separate them; matter and antimatter of S1 do (the checker) |
| `F` exists and is read in two ways | the same |
| values told apart; the base curve of the model is this surface | the same |

So the count is **the same at best** for genus 4. For Bring's surface itself the equal weights are no longer extra, but the separate reading of levels 2 and 3 is a premise that has to be named. What is better is the wording: the condition is now about particles and the clock, and not about degrees of polynomials.

## 9. Checks and limits

- Script `computations/audits/what_is_seen_round_the_clock.py`: corners and levels for all ten ways, ticks and classes, genera, singular points modulo 7 and 11, ladders up to 8, neutral states for other degrees, and the six spheres of section 6a by a count modulo 13.
- Lean `QOU/BringsSurface/LevelsByTheClock.lean`: `corner_tick`, `charge_level`, `mirror`.
- By hand or standard: the smoothness in section 4, the cost 9 of a singular point, the genus formulas.
- The tick on `Λⁱ` of a strand is the usual Casimir number. The traces of section 4 are at `q = 1`, or for `F` that commutes with the crossings. A braided form is not worked out.
