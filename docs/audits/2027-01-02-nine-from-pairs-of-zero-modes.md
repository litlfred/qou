# 9 and 10 from pairs of zero modes on Bring's surface

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
It continues `2027-01-02-the-loop-as-spectral-operator.md`.

Reading under test (swarm manager). For a curve of genus g that is not hyperelliptic, with K the canonical bundle:
0 -> I_2 -> Sym^2 H^0(K) -> H^0(2K) -> 0. For Bring's surface, g = 4, the dimensions are 1, 10, 9.

## 1. Rules, fixed before the checks

- **Z1.** The neighbours 9 and 10 single out g = 4 among all g >= 3.
- **Z2.** The zero modes of the photon in the book are H^0(K), with this pairing, and not another count (real modes, both chiralities).
- **Z3.** Something makes the dimensions 9 and 10 into [9] and [10], or into a level n = 9 of the operator L with levels q[n][n+1].
- **Z4.** Something makes the product.
- **Z5.** The factor q comes once, from L or from one inverse meeting of weak strands, with a reason for which.

*Derived* needs all five. The integers 9 and 10 were tied to genus 4 before, by crossing numbers (N76), so any agreement here is after the fact.

Known before this commit: the dimensions, and the identity [n][n+1] = [2] x (q-dimension of the symmetric square of n states).

The rules were committed in 94203fb2a2.

## 2. Answer

**Selected, not derived.** Z1 holds. Z2, Z3 and Z5 fail or are open. Z4 has a form, not a reason.
It gives a good reason for the plain numbers 9 and 10 at genus 4, without knots and without quarks. It does not give [9] and [10]: the natural q-count is **[3][3] and [3][3] + 1**.

## 3. What holds

- **Genus 4 is singled out.** g(g+1)/2 - (3g-3) = (g-2)(g-3)/2. This is 1 for g >= 3 only at g = 4 (also by hand: (g-2)(g-3) = 2).
- **The sequence for Bring's surface.** Four holomorphic zero modes have 10 symmetric pairs. One of them, the quadric sum x_i^2, vanishes on the surface, and 9 stay. The canonical ring, with quadric and cubic, is on main (`prop:bring-canonical-ring-serre-duality`). Under S_5 the pairs are 1 + 4 + 5 (exact).
- **Two meanings of 9 meet here.** 3g - 3 = 9, and the crossing number 2g + 1 = 9 of N76. They agree only at g = 4 (exact, g < 2000, and by hand). So this is a second reading of the same integers, found after them.

## 4. What fails

*Z2, which modes.* The page on the zero mode of the photon (`conj:photon-ir-zero-mode-bring`) counts H^1, so 2g = 8 modes, holomorphic and antiholomorphic. Eight modes have 36 symmetric pairs. To take the four holomorphic ones is a choice of one chirality. The surplus term 2/(3 pi) on that page uses 8.

*Z3, the q-numbers.* A quadric of this kind is a product of two projective lines (over a field that splits it). So the four modes are 2 x 2 for two copies of SL_2, and

> 10 pairs = 3 x 3 + 1, with the 1 the vanishing quadric, and 9 = 3 x 3.

With q the natural count is [3]_q [3]_q' + 1 and [3]_q [3]_q', one q for each line. With q' = q this is the owner's [3][3] from the earlier question, and not [9].
It would be [9] for q' = q^3. Then the pairs are [9] + 1, which is not [10], so the neighbour still fails. I see no reason for that: the odd permutations of S_5 exchange the two lines, which asks for q' = q or 1/q.
For a single SL_2 with the four modes as spin 3/2 the pairs are [7] + [3]. Also not [10].

*With the operator L.* The levels q[n][n+1] need only the one integer n. If n = 9 is the number of pairs that survive, [10] and the product come by themselves, and Z3 and Z4 would be settled. But a level of L is the degree of a function on the sphere, and 9 here is a dimension. I found no rule that joins them.

*Z4, the product.* [n][n+1] = [2] x (q-dimension of the symmetric pairs of n states), exact for n up to 10. And q[2] is the level 1 of L. So

> q [n][n+1] = (level 1 of L) x (q-number of symmetric pairs of n states), for every n.

For n = 9 this counts pairs of the nine, which would be pairs of pairs of zero modes. That is a form of the product, with the [2] explained as one weak strand. It is no reason for n = 9.

*Z5, the factor q.* Two candidates exist: the order X_+ X_- in L, in one scale (a choice, since the book's own Casimir has no q), and the inverse of one meeting of two weak strands in the symmetric state, which is q^-1 at the scale of the trivial determinant. For degree d the meeting is q^(2(d-1)/d). Both are exact. Only one may be used, or the formula gets q^2.
The symmetric pairs in this note are pairs of zero modes. The symmetric state of the meeting is one of two weak strands. They are not the same.

## 5. For the record: the strength from one turn

With the strength 1/15.05 at the common scale and 8/3 of it for the electric one, 1/alpha is 40.1 there. With the one-loop running of the Standard Model, 1/alpha = 128 at the Z mass needs ln(M_X/M_Z) = 150. Up to the Planck mass there are only 39. So this route is excluded by physics (recomputed here; textbook running, measured input, no part of a proof).

## 6. What is left of the whole question

| Part of 1/alpha = q [9][10] | Best source | Open |
|---|---|---|
| the product and the neighbour [10] | level n of the Casimir on the quantum sphere, [n][n+1] | why this operator, why the inverse of one level |
| the factor q | L = X_+ X_- in one scale, or one inverse meeting of two weak strands | both are choices |
| the number 9 | genus 4: 3g - 3, or 2g + 1 | why a number of the surface is a level on the sphere |

So two questions are left. One is the factor q. The other is: **why does the coupling measure the level 3g - 3 (or 2g + 1) of the sphere operator?** A map from Bring's surface to the sphere would be the natural place to look. The two lines of the quadric give maps of degree 3, not 9.

## 7. Limits

Script: `scripts/zero_mode_pairs_check.py`, exact. By hand: the statement on the two lines and section 4. No Lean. Max Noether's theorem and the geometry of the quadric are standard, from memory and from the pages named. Owner's approval is needed before any of this enters a page.
