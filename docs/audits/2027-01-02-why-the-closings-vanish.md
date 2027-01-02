# Why should the closings vanish?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value, no claim on the strength of light.
Follows `2027-01-02-why-degrees-two-and-three.md`. That note left open why `det F_V` and `det F_W` are zero, and which value they get when the joints open. Both leads below are the manager's.

## 1. Rules, written before the pages were read for this question

- **V1.** What a closing does to an operator is taken from the pages: the definitions of the closings, of an observation and of the axiom S1. If the pages know only the sum (infinitesimal) or only the product (map), that is the answer.
- **V2.** "Observed means that the determinants vanish" holds only if the page's observation makes `det F_V = 0` *and* `det F_W = 0`. If it makes one of them, or an invertible map, it fails.
- **V3.** One number or two: count the free numbers that S1, the frame and the common factor leave.
- **V4.** If a one-parameter family is left, find Bring's surface and the clock in it. If they are not in it, say so.
- **V5.** Choices are counted. A negative answer is a result.

*Known before:* an invertible map has no zero value, so its determinants are not zero. On the smooth surface with equal weights `F` cannot be an observable. For other members of the family I have not checked it.

## 2. Answer

1. **Lead 1 fails.** An observation does not make the determinants zero. On the page it is a conjugation, and a conjugation keeps every trace and every determinant.
2. **The premise of lead 1 fails as well.** Open joints do not forbid an observable. Only Bring's surface does.
3. **Lead 2: not one number, and not two, but four.** S1 does not tie them. A value that is only a multiple of the trace never opens the joints of a smooth surface.
4. **New: the clock picks the member.** Ask that the numbers in the conditions are rational and that the clock lies on the surface. Then Bring's surface is the *only* one. Its three conditions are exactly the rational relations up to degree 3 between the closings at the clock.
5. So for Bring the question turns around. The closings do not vanish. They have the values that they have at the clock.
6. **Still open:** why `F` should have the values of the clock, and why only relations up to degree 3 are kept.

## 3. Lead 1: observed or not

What the pages say that a closing does:

| Closing | Effect of `F` | Page |
|---|---|---|
| volume form, `F` a map | multiplies the form by `det F` | `su2-emergence-volume-determinant` |
| volume form, `F` infinitesimal (a charge) | multiplies it by the trace | `joint-volume-form-charges`, `separate-volume-forms-nucleon-charges` |
| cap and cup around one strand | a number, the trace of `F` | standard |

Both readings are on the pages: maps for gauge motions, sums for charges. The book does not choose one for an `F` on the sum of V and W.

- **A closing reads a number. It does not set it to zero.** It gives zero only if `F` already sends a state of the strand to nothing.
- **The page's observation** (`def:observation`) is `ψ ↦ e^w ψ e^(-w)`. This changes no eigenvalue, so no determinant becomes zero. Its second part is a shift of the parameter `q`, and that does not make a determinant zero either.
- **A gauge motion is the opposite case.** For a map, S1 says `det F_V · det F_W = 1` on the charged strands. So neither of them can be zero.
- **Open joints allow observables.** A real point on only one of the six spheres is a smooth point of the pinched curve. If the conditions are changed a little, with real numbers, a real point stays near it. Almost all such small changes give a smooth surface (standard). So there are smooth surfaces with real values. On Bring's surface there is none only because there the sum of squares is zero.

So "observed = joints closed, not observed = joints open" has no support on a page, and the mathematics does not separate the two cases in this way.

## 4. Lead 2: how many numbers?

Use what does not depend on the frame: `s = x₁+x₂` and `p = x₁x₂` on V, and `e = x₃x₄+x₃x₅+x₄x₅` and `c = x₃x₄x₅` on W. The trace condition gives `x₃+x₄+x₅ = -s`. If `p` and `c` get a value, the general conditions of degree 2 and 3 are

> `p = a s² + b e`,  `c = d s³ + f s e`.

(A term `s p` in the second one can be removed with the first.) That is **four numbers**. The pinched surface is `a = b = d = f = 0`.

- **S1 does not tie them.** For an infinitesimal `F` it is the trace condition, which is already used. For a map it says `p c = 1`. This is not a condition on a surface of this kind, since it changes when all values get a common factor. The line L does not help: `det F_V` and `det F_W` are plain numbers, whatever the charges of the strands are.
- **One number, or two of the kind `p = a s²`, `c = d s³`, do not work.** With `b = 0` the condition `x₁x₂ = a (x₁+x₂)²` contains only the two values of V, so it splits into two planes. The surface stays in pieces. So the closing of V has to see the *second* quantity of W.
- **Bring** is `a = 1`, `b = -1`, `d = 1`, `f = -2`.

## 5. The clock picks Bring

The clock is the point `1, z, z², z³, z⁴` with `z` a fifth root of one. It is not a member of the family but a point, and the question is which members contain it. With arbitrary numbers there are many: two conditions on four numbers.

**With rational numbers there is exactly one, Bring's surface.** Give two ticks to V and three to W, in any of the ten ways. (The ten ways are one case: turning the clock and `z ↦ zᵏ` carry every pair of ticks to every other.) The reason is short. At the clock `e = s² - p`, so the first condition says `(1+b) p = (a+b) s²`. But `s²/p = 2 + zᵏ + z⁻ᵏ` is not rational; it contains the square root of five. So both brackets are zero, `b = -1` and `a = 1`. The second condition goes the same way.

More fully (script, all ten ways): among `s, t`, among `s², p, e` and among `s³, sp, se, c`, the rational relations at the clock are

| Degree | Relations | Means |
|---|---|---|
| 1 | `t = -s` | `tr F = 0` |
| 2 | `p = s² - e` | `tr F² = 0` |
| 3 | `c = sp - se`, and `s` times the one before | `tr F³ = 0` |

Here `t = x₃+x₄+x₅` was left free. So the trace condition and the *equal weights* come out too. They are not put in.

**Lean** (`QOU/BringsSurface/RelationsAtTheClock.lean`): `power_sums`, `quadratic_unique`, `cubic_unique`. The ring is any commutative ring, and the numbers come from any subring over which `p` and `s²` satisfy no relation. `cubic_unique` also needs that `s` is not a zero divisor. Both start from the relations `p = s² - e` and `c = sp - se`. These follow from vanishing sums of squares and cubes if 2 and 3 are not zero divisors. That the clock has this property over the rational numbers is in the script, not in Lean.

**What this is worth.**
- It is a reason for the equal weights and for the three conditions together: *the closings have at every point the relations that they have at the clock*.
- It is not a derivation. In plain mathematics it says that the five ticks are the roots of `x⁵ - 1`, whose middle coefficients are zero.
- **Bring does not pick the clock** (the checker). *Any* point of Bring's surface where `s²/p` is not rational picks Bring in the same way, for example the five roots of `x⁵ + ux + v` for general rational `u, v`. So "the clock is on it" puts in only this: the coefficients of `x⁴`, `x³` and `x²` vanish. What is special about the clock is that `u` is zero too.
- "Up to degree 3" is a choice. In degree 4 the clock has one more rational relation, `tr F⁴ = 0`, and with it only points are left. That the closings themselves have degrees 1, 2 and 3 is a hint for stopping there, not a reason.
- The pinched surface does not contain the clock, since there no value is zero.

## 6. Choices

| Before | Now |
|---|---|
| one quadratic and one cubic condition | relations up to degree 3: chosen |
| equal weights, or "the determinants vanish" | follows, if the clock is on the surface and the numbers are rational |
| | the clock is on the surface: chosen |
| | rational numbers: chosen. With the square root of five there are more members |

So I do **not** claim fewer choices. No weight and no number is put in by hand, but "the clock is on it" already says that three coefficients vanish. For which surface it is, this is stronger than the pinched one. For real values it is weaker, since Bring's surface has none.

## 7. Checks and limits

- Script `computations/audits/why_the_closings_vanish.py`: exact, no float. It covers the quantities of Bring and the relations at the clock for all ten ways.
- Not computed but standard: almost all small changes are smooth, and a real smooth point stays.
- Rules of section 1: V1 has the answer "both". V2 fails. V3 gives four. V4: Bring and the clock are found. Section 5 was not foreseen in the rules; it came out of V4.
- No Lean for sections 3 and 4.
