# Why the strands stop at degree three

Question (Carl, 2026-12-29): is the 3 in Λ³ connected to the way the axioms build three dimensions,
and would a higher degree need a fourth relation? Follow-up: can "two strands act like one
antistrand", Λ²Y ≅ Y* up to a line, explain why the strands stop at degree three?

No axiom is changed here. No measured value is used.

## 1. Λ²Y ≅ Y* is not a reason

For a strand of Hecke type and degree m ≥ 1, dim Λ² = dim Λ¹ holds exactly when m = 3
(`DegreeThreeReason.pair_eq_antistrand_iff`; the input is the factorised exterior series of
Gurevich and Saponov, a hypothesis, as elsewhere in `ColourRankThreeHecke`). Asking for it is asking
for degree three. The statement is about dimensions; an isomorphism up to a line implies it.

For the bare definition of degree (`def:strand-degree`, pull request 21515) the two are not even related:

* Degree 3 without Λ²Y ≅ Y* ⊗ L. Take four lines x₁, …, x₄, c = −1, over a ring where 2 is a unit.
  Let x₁, x₂, x₃ be ordinary commuting lines, and let the double crossing of x₄ with each of them be
  a scalar s with s − 1 a unit, and the crossing of x₄ with itself be 1. An antisymmetric map
  vanishes on x₄xᵢ, because it is multiplied by s and by 1, and on xᵢxᵢ, because it is multiplied by
  1 and by −1. So Λ²Y has the 3 basis elements xᵢxⱼ with i < j ≤ 3, Λ³Y is the line x₁x₂x₃, and
  Λ⁴Y = 0. The degree is 3, but Y has rank 4 and Λ²Y has rank 3.
* Λ²Y ≅ Y* ⊗ L without a degree. Take a line Y whose crossing with itself is c. Then Λᵏ Y = Y^k for
  every k, and Λ²Y = Y* ⊗ Y³.

These two examples are by hand, not in Lean. Both have a self-crossing outside the Hecke type or
with a single eigenvalue c.

## 2. A reason that does not mention three

Let w be the volume form of a strand of degree k, and let its *ring of critical points* be the free
algebra on the letters modulo the first derivatives of w. This is the colour vacuum ring of clause 4
of `def:flavoured-quantum-observable-universe`, written for any k.

**Theorem** (`DegreeThreeReason.noetherian_iff_le_three`). Over a nonzero Noetherian commutative ring
and for every unit q, the ring of critical points of the q-antisymmetric volume form of degree k is
(left) Noetherian exactly when k ≤ 3.

*Why.* The first derivatives are labelled by the antistrand, one for each letter, and each is a sum
of words of k − 1 different letters. Keep two letters and put the others to zero.

| k | a relation joins | the ring | strand |
|---|---|---|---|
| 1 | nothing, it says 1 = 0 | zero | a line with trivial determinant |
| 2 | one letter | a quotient of the base ring | its own antistrand |
| 3 | two letters | quantum three-space | the first that differs from its antistrand |
| ≥ 4 | three or more letters | contains two letters with no relation, not Noetherian | excluded |

So degree three is the last degree at which the volume form still relates *two* strands. This is
also what Λ²Y ≅ Y* says: the antistrand labels the relations, and they are relations between pairs.

**The fourth relation** (`VolumeFormRing.le_of_isNoetherianRing`). With j-fold derivatives in place
of first ones, a Noetherian ring forces k ≤ j + 2. Each further degree needs one more derivative.

| derivatives of w | highest degree allowed | where it is used |
|---|---|---|
| none | 2 | axiom 3(b), for V |
| first | 3 | clause 4, for W |
| second | 4 | nowhere |

**Consequence.** Suppose a strand W has a volume form of some degree k ≥ 1 as above, the ring of
critical points is Noetherian, and W has no pairing with itself, Hom(1, W ⊗ W) = 0. Then k = 3: in
degree one W is the unit and in degree two the volume form itself is a pairing, so both are excluded
by the last condition, and k ≥ 4 by the theorem. Here 3 is an output. In the present definition
clauses 1 and 2 put it in.

## 3. What is still assumed

* **Which derivative.** This is the real assumption. The axioms use w itself for V and the first
  derivatives for W. Read as "k − 2 derivatives in degree k", the pattern bounds nothing: the ring
  is then the q-commuting polynomial ring in k letters, which is Noetherian for every k. The bound
  needs one rule for all strands, "first derivatives, always". The rule is natural (critical points
  of the volume form, one relation per antistrand) but it is a choice, and adopting it as an axiom
  is Carl's decision.
* **The form.** Settled for every form on three or more letters (Lean
  `VolumeFormRing.not_isNoetherianRing_of_three_letters`): Golod–Shafarevich for relations of any one
  degree (`GolodShafarevich.golodShafarevich_degree`) gives ranks at least 2^t, and Stephenson and
  Zhang, already in Lean, exclude that for a Noetherian ring. So the volume form of every Hecke
  symmetry of degree k ≥ 4 on n ≥ 3 letters is covered. On two letters the bound is false: the
  quantum Serre relations of sl₃ are the first derivatives of a form of degree four, and their
  ring, the negative half of U_v(sl₃), is Noetherian (`isNoetherianRing_serreForm`). A strand of
  degree k ≥ 4 on two letters must be excluded by its antisymmetry (at least k letters).
* **That such a strand exists.** The condition bounds the degree; it does not produce W.

## 4. Check of the first answer given in the project chat

* "Time gives the third dimension" is not right. Composing along the strand, tensoring and crossing
  already give braids and knots in three dimensions. The full turn T adds a framing (a ribbon), not
  a dimension.
* "In 4D the double braiding becomes the identity" is right, and it is a condition, not a new
  relation.
* "Λ⁴ needs no fourth relation" is right for building Λ⁴. There is however a real fourth step, one
  more derivative, when the vacuum ring has to stay Noetherian.
* "In degree 3, Λ²Y ≅ Y*" is right for strands of Hecke type, not from the bare definition of
  degree.
* "This is still an input to our model" is right for the definition as written, but clause 4,
  already in the paper, excludes every degree above three once it is stated for any degree.

The 3 of space and the 3 of Λ³ are not shown to be connected. Common to both is only that all
relations of the algebra are relations between neighbouring pairs.

## 5. Literature

* R. Berger and N. Marconnet, *Koszul and Gorenstein properties for homogeneous algebras*,
  arXiv:math/0310070, Remark 5.11: for antisymmetrisers of degree N > 2 the algebra contains the free
  algebra in x₁ and x₂ and is not Noetherian. This is the key step, and it is theirs.
* M. Dubois-Violette, *Multilinear forms and graded algebras*, arXiv:math/0604279, eq. (20) and
  §6.3: exponential growth of the derivation algebras outside (3 letters, quadratic) and
  (2 letters, cubic); the algebras A(ε, N).
* D. R. Stephenson and J. J. Zhang, *Growth of graded noetherian rings*, Proc. AMS 125 (1997).

New here: every nonzero commutative base ring, every q, no growth theorem for forms with different
letters, the comparison across degrees, and the use as a reason for degree three.

Lean: `MathlibExt/VolumeFormRing.lean`, `MathlibExt/HomogeneousRelationGrowth.lean`,
`MathlibExt/SerreCriticalRing.lean`, `QOU/BraidsAndKnots/DegreeThreeReason.lean`; no `sorry`,
only the three standard axioms.
