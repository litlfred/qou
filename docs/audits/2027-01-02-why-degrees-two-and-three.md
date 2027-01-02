# Why conditions of degree two and three?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Follows `2027-01-02-what-brings-five-are.md`, which left one question: five values, two on V and three on W. Why should they meet one joint condition each of degree 1, 2 and 3?

The two leads are the manager's. Nothing was fixed in advance, and the target was known. So this is a search for a reason and not a test.

## 1. Answer

1. **The degrees of the closings are the better lead.** Degree 1 for the line, degree 2 for the area form of V, degree 3 for the volume form of W. Taken literally, they give a surface of genus 4 that is pinched at nine places.
2. **The general rule is clean.** Take strands of degrees `d_1, …, d_k` with one condition of each degree and one of degree 1. They give a surface exactly if `Σ(d_i - 1) = 3`. There are three cases, and with two strands only degrees 3 and 2. The genus is `1 + d_1⋯d_k/2`.
3. **The cost:** the literal closings give the pinched surface, not a smooth one. What opens the nine joints is not known. And no page says that the closings of `F` vanish.
4. **Curvature does not work as a reason.** On a surface the conditions of degree 2 and 3 are empty, and in four dimensions the one of degree 3 is empty. A charge that keeps both strands does not meet them.

## 2. The closings taken literally

`F` has the values `x₁, x₂` on V and `x₃, x₄, x₅` on W. The area form of V sees `F_V` by the product `x₁x₂`, and the volume form of W sees `F_W` by `x₃x₄x₅`. The line ties the two by the sum (degree 1, axiom S1). Set all three to zero:

> `x₁ + x₂ + x₃ + x₄ + x₅ = 0`, `x₁x₂ = 0`, `x₃x₄x₅ = 0`.

So one value on V is zero and one value on W is zero. For each pair of a letter of V and a letter of W this is a line, that is a sphere.

- **Six spheres, one for each pair (V letter, W letter).**
- **Nine joints,** each between two spheres: 6 where the W letter changes, 3 where the V letter changes. Each sphere has three joints.
- The spheres with their joints have `9 - 6 + 1 = 4` loops. Opening the nine joints gives a surface of genus 4 (script; the last step is standard).

*The figure is known here.* It is the double tetrahedron, two corners for V and a triangle for W. Its 6 faces are the spheres, its 9 edges are the joints, its 5 corners are the values. These are the nine edges "without the pair VV" of `2027-01-02-torus-knots-and-tetrahedral-folding.md`.

*Only exchanges inside the strands.* The picture keeps `S₂ × S₃` and nothing more. So here the two strands stay apart, and the genus is 4 all the same.

*From here to Bring.* All smooth curves of degrees 1, 2, 3 form one connected family, and the six spheres lie on its edge (standard). Bring's surface is the member with equal weights. So "the area form and the volume form vanish" and "the joint traces vanish" are two members of one family. No page picks one.

**About nine.** This nine counts joints, `3g-3`. The nine of `2027-01-02-why-nine-states.md` counts strands in a row, `2g+1`. They agree only for genus 4. That note shows that the nine joints have no symmetry of order 9, so they give no `[9]` with even steps.

## 3. The general rule

Take strands with degrees `d_i ≥ 2`, so `N = Σd_i` values, and conditions of degree 1 and of each `d_i`.

- The dimension of the solutions up to a factor is `N - 1 - 1 - k = Σ(d_i - 1) - 2`. It is a surface (one complex dimension) exactly if `Σ(d_i - 1) = 3`.
- The sum of the degrees less `N` is *always* 1. So a smooth one has Euler number `-d_1⋯d_k` and genus `1 + d_1⋯d_k/2` (standard).

| Strands | Values | Genus |
|---|---|---|
| one of degree 4 | 4 | 3 |
| **degrees 3 and 2** | 5 | 4 |
| three of degree 2 | 6 | 5 |

- **With two strands, only 3 and 2.** So "total five" is not a coincidence of the formula. It is the condition that the solutions are one-dimensional.
- On the pages the base of the model is a curve (`euler-char-stability`). If it is this curve, then `Σ(d_i - 1) = 3` follows. But that "if" is the old choice "the base curve is this surface".
- For degrees 3 and 2 the Euler number is `-d·e = -6`. So `2g + 1 = d·e + 3`.
- With equal weights two strands of the same degree would give the same condition twice. So *joint traces* need different degrees, and the closings do not.

## 4. Curvature

*The idea:* if `F` is the curvature of a connection on V + W, the joint traces are the parts of the Chern character. Their vanishing says that V + W looks like five empty strands up to degree 3.

*Against it:*
- **Empty conditions.** `F` is then a 2-form, and `tr F^k` a form of degree `2k`. On a surface every form of degree 4 or 6 is zero. In four dimensions every form of degree 6 is zero. So on the base curve of the model only degree 1 says something, and in spacetime only degrees 1 and 2.
- **Forms are not numbers.** The values `x_i` are then 2-forms, and some power of each is zero. They are not a point of the surface.
- **Charges do not meet it.** The charge of both strands, `F = (3, 3, -2, -2, -2)`, has the joint traces 0, 30, 30. So a field of this charge is excluded in degree 2 already.
- **Anomalies** are sums of degree 1 and 3 over *all* fields of a generation (`generic-qou-completeness-theorem`), not over V + W. Degree 2 is not among them.

It does meet "neither real nor a phase", since components of a curvature can be combined with complex factors. That is not enough.

## 5. Which lead is stronger

| | Closings | Curvature |
|---|---|---|
| where the degrees come from | the degrees of the strands | powers of `F`, up to 3 by choice |
| general degrees | yes, with a rule | `N - 2` is chosen |
| V and W kept apart | yes | joint trace |
| gives a smooth surface | no, a pinched one | yes |
| page | the closings are axioms. That they vanish on `F`: none | none |

**The closings.** They replace "why degrees 2 and 3" by two questions:
1. Why does `F` have a zero value on V and a zero value on W? In words: `F` has on each strand a state that it sends to nothing.
2. What opens the nine joints?

**Choices,** against the five of the note before: the two conditions of degree 2 and 3 become one rule, "all closings of `F` vanish". New is the opening of the joints. So still five, but with a plainer meaning.

## 6. Checks and limits

- Script: `computations/audits/why_degrees_two_and_three.py` (exact: the three cases, the six spheres and nine joints over a field with 7 elements, the traces of the charge).
- No new Lean. The genus formula and the opening of joints are standard facts on complete intersections and stable curves, from memory.
- Smoothness for three strands of degree 2 holds for almost all conditions. I did not look for natural ones.
