# The dual operator of the photon: the inverse of its trace form

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Owner, relayed by the swarm manager: "there is a photon operator defined in terms of braid relations i thought... way back in vol 0", after "there is a spectral/dual operator at play".

**The object.** `def:observation` and `rem:observation-photon-probe`: the photon probes with the span of s_0, s_1, s_0 s_1^-1 in H_3. What it hears is the trace form (x, y) -> t(xy) on the Temperley-Lieb algebra TL_3 (`prop:photons-cannot-hear-tl-kernel`). The dual operator is the inverse of this form. Here the form is the closed loop value, with the loop d = [2], on n strands.

## 1. Rules, fixed before the checks

- **D1.** For every n, an entry of the inverse form is exactly +-1/([n][n+1]), and it joins two elements that are named without a choice.
- **D2.** At n = 3 these two elements belong to the photon of the book.
- **D3.** The factor q appears in the photon's own basis 1, s_0, s_1, s_0 s_1^-1, and not only after a choice.
- **D4.** The book defines the photon for n strands, or has a free object on nine strands that the coupling belongs to.
- **D5.** The value does not depend on the object that the photon meets, since the coupling is the same for all charges.

*Derived* needs all five. Known before this commit: for n = 2 to 5 the manager's common denominators of the inverse, and by hand that the dual of 1 is the Jones-Wenzl projector divided by [n+1].

The rules were committed in b23c939e95.

## 2. Answer

**Selected. This is the best form so far, and it comes from the photon of the book.**
The number 1/([n][n+1]) is an entry of the dual operator of the photon, for every number n of strands, **for the loop trace and in the diagram basis**. Both are choices. With the book's own trace, t(1) = 1, the entry is [2]^n/([n][n+1]). D1 holds with these two choices, and D2 holds. D3 and D4 fail, and D5 speaks against the reading as a coupling.
**With the photon as the book defines it, n = 3, and the value is 1/([3][4]), not 1/([9][10])** (loop trace; [2]^3/([3][4]) with the book's trace).
(The choices were pointed out by the independent reading and were missing in a first version.)

## 3. D1 and D2 hold

Let e_0, ..., e_(n-2) be the generators of TL_n, and c = e_0 e_1 ... e_(n-2) the product of each one once, **in order along the strands**. Then, for the loop trace and the diagram basis,

> inverse form (1, c) = (-1)^(n-1) / ([n][n+1]), for every n >= 2.

*Why.* The Jones-Wenzl projector p_n is killed by every e_i, and its closed value is [n+1]. So p_n/[n+1] is the dual of 1, and the entry is the coefficient of c in p_n, divided by [n+1]. In the expansion of p_n in the last strand, the term p_(n-1) e_(n-2) ... e_0 has the coefficient (-1)^(n-1) [1]/[n], and it is the only one that contains that word. Indeed a term that ends in e_i has its last cap at place i, so i = 0. And a word other than 1 in p_(n-1) leaves a cup among the first n - 1 strands, which c does not have. For the reversed word the mirror image gives the same. **Lean**, for every n and every commutative ring in which [2], ..., [n+1] are units: `dual_entry`, and `dual_entry_normalised` for the trace with t(1) = 1, in `HeckeTemperleyLieb/JonesWenzlChainCoefficient.lean`. The coefficient of c is given there by its properties, and it exists over every commutative ring (`isChainCoeff_chainCoeff`). Exact check for n = 2 to 6.

*Order.* From n = 4 on, another order of the same letters is another element with another entry. At n = 4 and q = 2, e_0 e_2 e_1 gives 25/21 times the value. Only the two orders along the line give 1/([n][n+1]).

*In words.* The two elements are "do nothing" and "meet every neighbour once, in order along the strands". The entry says how much the response to the second counts when one reconstructs the first.

*At n = 3* the word is e_0 e_1. The photon's vertex term is s_0 s_1^-1 = (q - e_0)(q^-1 - e_1), and e_0 e_1 is its new part. So the pair [3][4] belongs to the vertex of the book's own photon. The same pair is in `prop:photons-cannot-hear-tl-kernel`, item 6: the photons hear all of TL_3 exactly when [3] and [4] are not zero divisors.

*The denominators of the whole inverse* are the least common multiple of [2], ..., [n+1] (exact for n = 2, 3, 4, as polynomials in d). That is the manager's pattern.

This is the cup and cap number of the earlier notes, now with a meaning. It is not the level n of the sphere operator: that one needs 2n strands in the state of spin n. I found no operator that is both.

## 4. What fails

*D3, the factor q.* In the basis 1, s_0, s_1, s_0 s_1^-1, s_1 s_0^-1 the inverse form times [3][4] has the entries 1 for (vertex, vertex) and q^4 for (1, vertex). So powers of q do come from the photon's own basis, but the power is 0 or 4, and not -1. The fifth element is also my choice.

*D4, nine strands.* `def:observation` allows a probe space in H_n for every n. But the photon is given only on three strands. In `prop:pieri-photon-shift` it acts on three neighbours inside a larger body, and it stays a three-strand photon. The nine-strand object of the book is the core of neutron decay, which consists of quarks. Free particles side by side also have nine strands, for instance three electrons, but then nothing singles out three.

*D5, one coupling for all.* If n is the number of strands of the object, the coupling changes with the object. An electron has three strands and would give [3][4]. Charge is measured to be the same for all. So n must be a number of the photon or of the model, not of the object.

## 5. What is left

The form is now natural: one entry of the dual of the photon. The open question is sharper: **why would the photon act on nine strands, and not on three?**

## 6. Limits

Script: `scripts/photon_dual_check.py`, exact; it tests its own multiplication for associativity and trace property. By hand: that the properties used in Lean fix the coefficient in the diagram basis. A diagram with a cup at place i is e_i e_j times itself, with j next to i. So it gives 0 unless its only innermost cup is at the last place, and then it has no other cup. The same holds for the caps. What is left is c and 1. (Argument of the independent reader, checked there on all diagrams for n = 2 to 7.)
Independent reading at b27458a669: PASS for this note and its four Lean files, each built alone; the library as a whole was not built. Jones-Wenzl projectors and their expansion: Wenzl; Frenkel and Khovanov; Morrison, from memory, not read here.

## 7. Can the nine edges of two joined tetrahedra be the strands of the photon?

Proposal of the swarm manager: (P1) the photon lives on all edges of the figure, one equal strand of degree 2 on each, so n = C(d+e, 2) - C(d, 2), which is 9 for d = 2, e = 3. (P2) The coupling is the entry of section 3. (P3) The factor q. The tests were set before the check: does the order matter, are the edges a line, and which model gives the book's n = 3?

**P1 fails.**

- *Order.* The entry depends on the order of the strands (section 3). So the strands must form a line.
- *The edges are not a line.* Two edges are neighbours when they share a corner. In the figure each of the nine edges has 5 or 6 neighbours (exact). The algebra of this relation is not TL_9. To number the edges is a choice.
- *The book's three strands.* Three edges occur for (d, e) = (1, 2), (3, 1) and (0, 3). In none of them are the tips of degree 2. So the rule that gives 9 does not give the photon of the book.

There is a second objection (Bring worker, `2027-01-02-share-of-one-pair.md` on #22803, not read here): the photon, acting by conjugation, commutes with the symmetric projection, so a closed symmetric state does not see it at all. "Equal strands in the symmetric state" and "the photon acts on them" exclude each other.

*The choice of the face.* For general degrees the strand that gives the tips is a choice. In the Standard Model with W as the tips there are 7 edges before and 10 after, and the change of the weight is [3]/([7][10]) instead of 1/([9][10]). The general formula is [m]/([N][N+m]) for m missing edges (**Lean** `stepWeight_sub`).

So no conjecture is proposed for the pages.

## 8. What is proved in Lean for general models

| Statement | File | Used |
|---|---|---|
| the dual entry, both traces | `HeckeTemperleyLieb/JonesWenzlChainCoefficient.lean` | commutative ring; [2], ... units |
| the weight [n]/[n+1] changes by [m]/([n+1][n+m+1]) | `HeckeTemperleyLieb/ProjectorWeightStep.lean` | two units; the cleared form none |
| edges of simplices joined along a face, for any finite family of degrees; one is missing exactly for two tips | `MathlibExt/JoinedSimplices.lean` | finite sets only |
| double crossing of a pair: q^(2(d-1)/d), and q, q^-3 in degree 2 | `MathlibExt/PairMeetingScale.lean` | r^d q = 1, the trivial determinant |

None of them is a statement about the coupling.

## 9. The owner's remark: the factor [2]^n goes away by symmetry

Owner, relayed: "[2]9 is large---> goes away b/c symmetric".

**This is right in the following sense.** [2]^n is the quantum count of *all* states of n strands, and [n+1] is the quantum count of the *symmetric* ones. Both are values of the category's own trace, in which a loop is [2]. The closed symmetric state of total weight 1 in this trace is p_n/[n+1]. It is the same element as the dual of 1 in section 3 (**Lean** `dualOne`, `loop_dualOne_one`, `dual_entry`). So for a symmetric state one divides by [n+1], and [2]^n does not enter.

Where the two factors come from:

- **1/[n] from the projector.** It is the coefficient of c in p_n, and no trace is used (**Lean** `IsChainCoeff.jw`).
- **1/[n+1] from the loop value of p_n.** Here the trace is used. With t(1) = 1 on all strands the value of p_n is [n+1]/[2]^n, and the factor [2]^n comes back.

So it is not free of a normalisation. But the normalisation is the category's own, and not one made for this question.

*The order.* The word c is the diagram in which a pair ends at one end of the row, a pair begins at the other end, and all other strands go through. In this form no order of letters is needed, only the row itself.

*What reads the coefficient.* It is the pairing with the element dual to c, so an overlap between the symmetric state and that diagram. By the objection in section 7 it is not the action of the photon by conjugation. I know of no process in the book that reads this overlap.

Still missing: nine equal strands in a row, the factor q, and a coupling that is the same for all charges.
