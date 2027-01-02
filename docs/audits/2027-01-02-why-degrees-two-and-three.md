# Why conditions of degree two and three?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Follows `2027-01-02-what-brings-five-are.md`, which left one question: five values, two on V and three on W. Why should they meet one joint condition each of degree 1, 2 and 3?

The two leads are the manager's. Nothing was fixed in advance, and the target was known. So this is a search for a reason and not a test.

## 1. Answer

1. **The closings are the better lead.** Take the trace of `F` and the determinants of its two blocks, of degree 1, 2 and 3. Set to zero, they give a surface of genus 4 that is pinched at nine places.
2. **It is the double tetrahedron.** Its corners are the five values, its 6 faces are six spheres, its 9 edges are the nine joints. The edge between the two corners of V is missing.
3. **What opens the joints:** `det F_V ≠ 0` opens the three joints of W, and `det F_W ≠ 0` opens the six others. In the double tetrahedron `det F_V = 0` forbids the inner axis and `det F_W = 0` forbids the middle triangle. These are the two pieces that the 2-3 move exchanges.
4. **The general rule is clean.** Strands of degrees `d_1, …, d_k`, with one condition of each degree and one of degree 1, give a surface exactly if `Σ(d_i - 1) = 3`. With two strands this means degrees 3 and 2. The genus is `1 + d_1⋯d_k/2`.
5. **The cost:** reading the closings as determinants is a choice. What the determinants should be equal to is not known. No page asks for any of this.
6. **Curvature does not work as a reason** (section 4).
7. Nothing here is a statement on the strength of light.

## 2. The closings as determinants

**The reading is a choice** (pointed out by the checker). `F` has the values `x₁, x₂` on V and `x₃, x₄, x₅` on W. There are two ways in which `F` acts on a closing:

| `F` as | on the area form of V | on the volume form of W |
|---|---|---|
| infinitesimal motion | `x₁ + x₂` | `x₃ + x₄ + x₅` |
| map | `x₁x₂ = det F_V` | `x₃x₄x₅ = det F_W` |

The condition of degree 1 uses the first line, and those of degree 2 and 3 the second. If everything is infinitesimal, there is no condition of degree 2 or 3. If `F` is a turn, no product is zero. In one reading one can say: `tr F`, `det F_V` and `det F_W` are quantities of an infinitesimal `F` that do not depend on the frame, and all three are set to zero:

> `x₁ + x₂ + x₃ + x₄ + x₅ = 0`, `x₁x₂ = 0`, `x₃x₄x₅ = 0`.

So one value on V and one value on W are zero. For each such pair this is a line, that is a sphere.

- **Six spheres, nine joints.** No point lies on three spheres, and each sphere has three joints. The spheres with their joints have `9 - 6 + 1 = 4` loops. Opening the nine joints gives genus 4 (script; the last step is standard).
- **Only exchanges inside the strands** are left, `S₂ × S₃`. The genus is 4 all the same.
- **There are real points** (the checker): one value zero on V, one on W, and the other three real with the sum zero, as in `(0, 1 | 0, 1, -2)`. So here `F` can be an observable. The joint traces with equal weights do not allow that.

**From here to Bring.** The smooth curves of degrees 1, 2, 3 form one connected family, and the six spheres lie on its edge (standard). Bring's surface is the member with equal weights. No page picks a member.

## 2a. The double tetrahedron (the manager's picture, checked)

Two corners for V, the tips, and three for W, the middle. Mark the values that are *not* zero:

| Double tetrahedron | Surface |
|---|---|
| corner | one of the five values |
| face, 3 corners | sphere: three values are not zero. 6 |
| edge, 2 corners | joint: two values are not zero. 9 |
| edge between the two tips | missing, since `x₁x₂ = 0` |
| middle triangle | missing as an outer face, since `x₃x₄x₅ = 0` |

Opened, the surface has one three-holed sphere for each face and one tube for each edge. These are the 9 loops of a cutting into 6 pieces. It is *not* the tube around the nine edges themselves. That one has genus `9 - 5 + 1 = 5`.

**What opens which joint.** Let a closing get a value instead of zero. The equations must not change when all values get a common factor, so "a value" means a multiple of another condition of the same degree, chosen in general position.

| Closing with a value | Opens | Left |
|---|---|---|
| `det F_V` | the 3 joints where two values of W are not zero | 3 spheres, each two with 2 joints |
| `det F_W` | the 6 joints with one value of V and one of W | 2 tori with 3 joints |
| both | all 9 | one smooth surface of genus 4 |

(Count by script. That general conditions give smooth pieces is standard.) So each closing opens the joints that the *other* strand could not open alone. Both are needed.

**The 2-3 move.** On the page `two-three-move` the double tetrahedron is cut in two ways: into two tetrahedra along the middle triangle, or into three around the axis. The nine outer edges and the six faces stay. In our picture the middle triangle is the closing of W and the axis is the closing of V.
- So the move exchanges the two missing pieces, and with them the roles of `det F_V` and `det F_W`.
- **It does nothing to the surface.** The surface is made from the outer faces and edges, and these do not change.
- "Put in the missing edge" is not the same as `x₁x₂ ≠ 0`. The point where only the two values of V are not zero lies on no sphere, and in general also not on the opened surface.

This is a match of pictures. The corners of the page are points on a projective line, not values of an operator.

**General degrees.** For `d` and `e` the figure has `d·e` faces and `e·d(d-1)/2 + d·e(e-1)/2` edges. Its two inner pieces are the closings of degree `d` and `e`, and the exchange is the move of Pachner in dimension `d + e - 2`. Only for `d + e = 5` is the solution a surface and the figure three-dimensional.

**The face rule.** The sum over faces in `tr D⁴` has one term for each face. Here each face is a sphere with three holes. I found no page that joins the two. The thread on the twisted operator works on that side, and I did not go further.

**Two nines, and eight loops.** The nine joints are `3g-3`. The nine of `2027-01-02-why-nine-states.md` counts strands in a row, `2g+1`. They agree only for genus 4. The eight loops of the row are **not** eight of the nine edges:
- the nine loops do not meet each other, and in a row of eight at most four loops do not meet;
- so at most four edges are in the row, and the other four loops run across them;
- there are 75 ways to choose four edges that do not cut the surface apart (script). Each can be completed to a row of eight (standard), in many ways. So the figure does not pick a row.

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
- **Charges do not meet it.** The charge of both strands, `F = (3, 3, -2, -2, -2)`, has the joint traces 0, 30, 30. As numbers they do not vanish. As forms, `tr F²` is `30 f∧f`, which is zero for a plane wave or a purely electric field. So only fields with `E·B ≠ 0` would be excluded (corrected by the checker).
- **Anomalies** are sums of degree 1 and 3 over *all* fields of a generation (`generic-qou-completeness-theorem`), not over V + W. Degree 2 is not among them.

It does meet "neither real nor a phase", since components of a curvature can be combined with complex factors. That is not enough.

## 5. Which lead is stronger

| | Closings | Curvature |
|---|---|---|
| where the degrees come from | the degrees of the strands | powers of `F`, up to 3 by choice |
| general degrees | yes, with a rule | `N - 2` is chosen |
| V and W kept apart | yes | joint trace |
| `F` can be an observable | yes, on the pinched surface | no |
| gives a smooth surface | no, a pinched one | yes |
| page | that the strands have closings is an axiom. That determinants of `F` vanish is on no page | none |

**What is left open:**
1. Why are `det F_V` and `det F_W` zero? In words: `F` has on each strand a state that it sends to nothing.
2. What values do they get instead, so that the joints open?

**Choices,** against the five of the note before. "One quadratic" and "one cubic condition" become "the determinants of both blocks vanish", with the reading of section 2 as a choice. "Neither real nor a phase" is no longer needed on the pinched surface. The opening of the joints is new. So **not fewer**. But the degrees now come from the strands.

## 6. Checks and limits

- Script: `computations/audits/why_degrees_two_and_three.py` (exact: the three cases, the six spheres and nine joints over a field with 7 elements, which joints open, the 75 choices, the traces of the charge).
- No new Lean. The genus formula and the opening of joints are standard facts on complete intersections and stable curves, from memory.
- Smoothness for three strands of degree 2 holds for almost all conditions. I did not look for natural ones.
