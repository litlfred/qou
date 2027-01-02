# Can the axioms produce the numerator, 9, 10 and the division?

2027-01-02, work item `qou-vwl3`. Owner: "We need a rule from the axioms that produces the numerator, 9, 10 and the division together.
The natural place to look is the Koszul bicomplex of two strands, where a coupling could appear as a ratio of traces. That is open, and no
number should be picked to fit."

## 1. The rule, written before any number is computed

Axioms used: N0-N2, W2, W3, S0-S2 as they stand. Nothing is added to them.

- **R1 (division).** A division is allowed only where the axioms force one. For a strand V and a degree t, let `o_t` be the ideal of those
  scalars r for which r times the identity of S^t V factors through the product S^(t-1)V ⊗ V -> S^t V by a map of comodules.
  The step t splits exactly when `o_t` is the unit ideal. The inverse of a generator of `o_t` is the division that the step needs.
- **R2 (two strands).** In the bicomplex a bidegree (s, t) needs the division by `o_s · o_t`.
- **R3 (selection).** A bidegree counts as selected only if a condition that is stated for all bidegrees, without a number, holds at that one and not at the others.
- **R4 (numerator).** The numerator must come from the same construction. An ideal is fixed only up to a unit; if the construction gives
  an ideal, the numerator counts as not determined.
- **R5.** If R1-R4 give a value, it is reported whatever it is. If they give none, no other rule is tried because of the measured value.

To be proved or refuted first, as a limit on all rules: with divisions by [1], ..., [9] only, 1/([9][10]) times a unit cannot occur.

## 2. Answer

**Not solved. The division and the pair [n][n+1] have a source in the axioms; n = 9 and the numerator have none that I found.**

| Part of 1/([9][10]) with its numerator | Result | Status |
|---|---|---|
| The division | One step of the tower of a strand, degree t-1 to t, needs the division by exactly [t] | necessity in Lean (`dvd_of_lowering`), sufficiency by hand, check for t ≤ 11 |
| The pair | Two steps, degree t-1 to t+1, need exactly [t][t+1] for t odd, and [t][t+1]/[2] for t even | hand, check for t ≤ 10 |
| The number 9 | Every odd t does the same. Nothing singles out t = 9 | R3 not met |
| The numerator | The rule gives an ideal, so the numerator is free up to a unit, and q^m is a unit | R4 not met |

So the rule gives no value, and none is reported (R5). Scope: the strand of degree two for quantum SL(2) at generic q. The one-step result holds for the
standard strand of any degree, because the argument uses two neighbouring letters only.

## 3. A limit on every rule

**Theorem** (`no_unit_over`, Lean, for every N ≥ 1). Invert q - 1/q and [1], ..., [N] in Z[q, 1/q]. In the ring obtained, [N+1] is not a unit, and no element
is a unit divided by a multiple of [N+1].

Proof in words: send q to a primitive root of unity of order 2(N+1). Every allowed division stays possible there, but [N+1] becomes 0.

For N = 9: a coupling (unit)/([9][10]) is never the value of an unnormalised closed diagram whose projections need only the divisions by [2], ..., [9]. Strands that all run in one direction, at most nine, are such a case.
Two limits of this (found by the independent check):

- **Normalised 6j symbols are not covered.** They divide by theta values, and these can contain [10] on nine strands. Example: the symbol with one trivial edge and edges of 8 and 9 strands has
  square exactly 1/([9][10]) (see `2027-01-02-cup-cap-and-the-number-eight.md`, section 6), and no edge has more than nine strands. So the theorem does not exclude 1/([9][10]) from a normalised symbol. It does not select it either.
- **Dual strands are not covered.** The top projection of r strands and s dual strands of degree k divides by [k+r+s-2] (hand): at degree 3, r + s = 9 already gives [10].


- The lead said that traces on few strands contain only cyclotomic factors of low order. That holds for the divisions and for the
  quantum dimensions of simple parts, but not for traces in general: every Laurent polynomial, [10] too, is a combination of powers of q.
- A simple part on n strands of degree k has as dimension a product of [k+c] over hook lengths, with c ≤ n-1. So [10] needs n ≥ 11-k: nine strands V or
  eight strands W. This is the smallest case: S^9 V has dimension [10], S^8 W has dimension [9][10]/[2]. (hand)
- The inverse 1/α = q[9][10] is a Laurent polynomial. For it there is no such limit, and for the same reason no content.

## 4. Proof of the two division statements

*One step.* Let x^t be the top vector of S^t V. The lowering operator gives [t] x^(t-1) y. A comodule map f sends x^t to c · x^(t-1) ⊗ x, the only vector of
that weight that can occur in the image of a top vector. Apply the lowering operator: the coefficient of x^(t-1) ⊗ y on the right is c times a unit, on the left it is a multiple
of [t]. So [t] divides c, and the product map takes f(x^t) to c x^t. The coproduct map has c = [t] up to a unit. Hence `o_t` = ([t]).

*Two steps.* The iterated coproduct map sends x^a y^b, a+b = t+1, to terms with the coefficients [a][a-1], [a][b], [b][b-1] up to units, and the product map returns [t][t+1].
For a = t, b = 1 the coefficients generate ([t][t-1], [t]) = ([t]). For t odd, [t] ≡ ±1 modulo [2], and a = 2 contributes [2]; so the coefficients have no common factor and the order is
[t][t+1]. For t even one of a, b is even in every term, so [2] divides all of them, and it is the whole common factor.

`docs/audits/scripts/splitting_order_check.py` solves for the maps exactly and finds these orders, [9][10] among them.

## 5. The dilogarithm

With x_n the class of [n], the boundary of the class of 1/[n]^2 is -2 x_n ∧ (x_(n-1) + x_(n+1)), because 1 - 1/[n]^2 = [n-1][n+1]/[n]^2. The sum over n = 2, ..., N telescopes:

> boundary of Σ 1/[n]^2 = -2 [N] ∧ [N+1]  (`sum_boundary`, Lean)

So the pair of neighbours appears here too, as what is left over. At generic q it is not zero for N ≥ 2, since [N+1] has a cyclotomic factor that [N] lacks and [N] is not constant.
So no N is singled out at generic q. It is zero when [N+1] = 1 at a root of unity, which is the case of Kirillov's identities. I did not open a source that contains this
formula; the search found Kirillov, *Dilogarithm identities* (hep-th/9408113), by title and abstract only.

The single class of [2]/([n][n+1]) also exists for every n. I found no relation that forces n = 9.

## 6. Tetrahedra

Owner, 2027-01-02: "8 from tetrahedra?"

A tetrahedron with one edge V does give the division. With spins a, b, c (exact check, 40 cases):

> {a b c; 1/2 c-1/2 b+1/2}^2 = [a+c-b][a+b-c+1] / ([2b+1][2b+2][2c][2c+1])

For c = b and a = 2b this is exactly 1/([n][n+1]) with n = 2b+1 strands. For n = 9 two edges carry 8 strands V and the edge opposite V carries 16.
The edge with 8 strands is put in by hand: the formula holds for every n.

Eight faces do not give eight strands. In a state sum the strands sit on the edges; a face only carries the condition that its three edges fit. I know of no rule that puts one
strand on an edge for each face. The other eights (FCC, 2g on Bring's surface, sum of Q^2) are not connected with this edge either. So: nothing forces it.

## 7. The page `alpha-em-categorical-trace-ratio`

It writes α = h^2/(q · (q^9 - q^-9)(q^10 - q^-10)). The two brackets have a source: they are the differences of the top eigenvalues q^9 and q^10 of the two torus braids and their inverses.
The factor q has none: it is copied from `prop:em-coupling-projection`. The page is a rewriting of that formula, not a second derivation.

## 8. Other observations

- 1/([n][n+1]) = q^-n/[n] - q^-(n+1)/[n+1] (`inv_mul_succ`, Lean). The terms q^-n/[n] are, up to sign, the diagonal entries of the crossing in the basis of paths at axial distance n. So the sum over n ≥ 1 is 1/q for q > 1.
  The share of step n in that sum is q/([n][n+1]); its inverse at n = 9 is q^-1 [9][10], not q [9][10]. It is not adjusted.
- Genus 4: a second session finds that the quantum integers [9] and [10] are not graded characters of Bring's degree-two sequence (#22776). Read as reported, not checked here.

## 9. A determinant that counts each channel once

Question: V passed once round S^n V acts as q^n and q^-(n+2) on the two channels, with product q^-2 for every n (as reported in #22776, where it is in Lean). Can the Koszul complex supply this product as the numerator?

Apply Hom(S, -), S simple, to the complex of degree t, S^(t-2) ⊗ Λ² -> S^(t-1) ⊗ V -> S^t. Each of the two channels then counts once. The determinants of the differentials are
[t] on the channel S^t and 1 on the channel S^(t-2), up to units. So the answer is no, for two reasons (hand):

1. A torsion is fixed only up to a unit ±q^m, and q^-2 is such a unit.
2. The double crossing is an automorphism of the middle term. Together with the double crossing on the outer terms, which is 1 there, it is not a map of the complex.
   It does extend by other scalars: it is q^(t-1) on the channel S^t and q^-(t+1) on S^(t-2), so one can put these on the two outer terms. The alternating determinant is then 1, because
   the complex is exact. So q^-2 does not appear.

## 10. What would close the gap

One condition that is met at internal degree 8 and nowhere else, and a framing rule that fixes a power of q. The constructions of this note are uniform in n, so they cannot supply the first.
The conjecture stays open.

Corpus search: text patterns for seminormal form, extension class, splitting, dilogarithm, cyclotomic factors, tetrahedron; not the full six-path check.
