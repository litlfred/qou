# The photon in a chart and the photon on the whole: three strands and nine strands?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Owner, relayed by the swarm manager: "thre is a photon in a chart, and a photon operator on QU."
Before: `2027-01-02-the-dual-of-the-photon-trace.md` (entry 1/([n][n+1]) on n strands), `2027-01-02-light-counts-crossings.md` (ten choices).

**The idea tested** (swarm manager): on a surface of genus g with one hole there is a chain of 2g curves. The Dehn twists along it are the braid group on 2g + 1 strands. Genus 1 gives the three strands of the photon in a chart. Genus 4 gives nine strands, and the entry 1/([9][10]).

## 1. Rules, fixed before the checks

- **E1.** The book ties the photon's algebra to a surface, or its chart to genus 1. Count only a page that says it, not a page that fits.
- **E2.** The rule that gives three strands for the chart gives nine for the surface with no new choice. Named test: one hole, two holes, no hole.
- **E3.** The twists along the chain satisfy the photon's own relation (s - q)(s + 1/q) = 0 with q free.
- **E4.** What is true of the chain in genus 1 and used there is also true in genus 4. Named tests: do the twists of the chain give all symmetries of the surface; is the chain compatible with S_5.
- **E5.** One rule gives both surfaces: the torus occurs among the surfaces g_N, or the chart is a named part of the whole.
- **E6.** Trace, basis, the entry that is read, and the factor q come from the same source.

*Derived* needs all six. Each one that fails is counted as a choice. Any n that comes out is reported.
Known or expected before the checks: the manager's order 18 in homology; by hand, that twists act on homology with (T - 1)^2 = 0, so E3 is in doubt there; and that from genus 3 on a chain is known not to generate all symmetries, so E4 is in doubt.

**Second set**, after two remarks of the owner, relayed: "the hole: without it you'd get 10 strands" and "yes there is an exception division with cone blowup to brings". Written before the checks on them, and after the first counts of section 3.

- **E7.** A page of the book gives the hole, for the whole surface and for the chart, by one reason.
- **E8.** The twist along the hole, with the book's crossing and the winding -6 of the cone, gives the factor q. Any other power is reported as it comes.

## 2. Answer

**Selected, not derived. But nine strands now have a place in the geometry of Bring's surface.**

Bring's surface has 20 shortest closed curves. Two of them that meet span a torus with one hole. The book already uses this torus (`rem:bring-systole-torus-skein`). Its braid group has **three** strands, as the photon of the book. The longest chain of shortest curves has **eight** curves, and its braid group has **nine** strands. No chain has nine curves. So nine is the largest number of strands that shortest curves give, and no hole has to be put in:

> n = 1 + the number of curves in a longest chain of shortest curves of the piece.

*Honest label:* I found this rule after the rules of section 1, and after nine was known as the target. It is a rule that fits, and not a prediction. For the chart it says almost nothing: the chart is *defined* as the piece of two curves that meet. Pieces with k curves and k + 1 strands exist for every k from 2 to 8. So the content is only that **nine is the largest** (second reader).

It is not a derivation of the coupling. On the homology of the surface the twists have q² = −1, and a free q needs an added datum, the chain is not symmetric under S_5, and the factor q and the choice of the entry remain.

| Rule | Result |
|---|---|
| E1, a page ties them | holds for the chart, as a reading of the book that it calls a choice; fails for nine strands |
| E2, one rule gives 3 and 9 | holds for the whole; for the chart by its definition |
| E3, the photon's relation with q free | fails on the homology of the surface, q² = −1; holds on the disc with nine points, with an added datum |
| E4, true in genus 1 and in genus 4 | **fails** |
| E5, one rule gives both surfaces | holds as part and whole; fails for the formula g_N |
| E6, trace, entry and q from one source | fails |
| E7, a page gives the hole | fails as stated; for shortest curves the hole is not needed |
| E8, the hole gives the factor q | **fails** |

## 3. The curves (E2)

Exact, script `computations/probes/ribbon_genus_four/systole_chain.py`. The number 20 and the length are known in the corpus (`computations/probes/bring_length_spectrum`). That shortest curves are simple and that two of them meet at most once is cited (Farb and Margalit, *A Primer on Mapping Class Groups*, from memory). With it the intersection numbers follow from homology. The second reader recounted all numbers below without homology and without the citation, from the crossings of the axes in the hyperbolic plane (decimal numbers), and found the same. So for these curves "at most once" is checked.

- **No metric is needed to name them.** They are the zigzag walks of the tiling {5,4}: turn left and right in turn, six edges (Petrie polygons). There are two for each pair of the five letters of S_5. Two curves meet only if their pairs share exactly one letter, and then each curve of one pair meets exactly one of the other. "Shortest" is a statement over the real numbers, "zigzag" is not. That the two agree is exact (same group elements).
- Each shortest curve meets six others, once each. S_5 moves any one to any other.
- 60 pairs meet. They form one family under S_5. This is the chart.
- Chains of eight: 1320, in 11 families under S_5. Chains of nine: none.
- The straight curves of the tiling {5,4} contain no such chain (`2027-01-02-light-counts-crossings.md`). That note says that the tiling names no A8 *as far as tested*. The shortest curves do contain A8, and E8 as well (1920 trees).

*The hole.* The owner's remark is right: on a closed surface of genus g ≥ 2 a chain can have 2g + 1 curves, which gives 2g + 2 = 10 strands. The ninth curve is then not a shortest one. A neighbourhood of a chain of eight has one hole by itself, and the rest of the surface is a disc. So with the rule above the hole follows from the chain. For the chart the reason is another one. A neighbourhood of two curves also has one hole, but the rest is not a disc. It is the other part of the surface, of genus 3. There the hole means "this is only a part".

*The chart.* On a torus without a hole the third curve of a chain is parallel to the first. So a closed torus too has only two different curves, and three strands. This answers the question about the colour cubic, which has no hole.

*Which of the 1320 chains?* For the number this does not matter: the entry depends only on the algebra, and a chain has its order along the line. (An order was the objection in section 7 of the earlier note.) For the operator it matters, see section 5. In all 11 families the rest of the surface is one disc.

*Can the observer's point name the chain?* Then a broken S_5 would be expected and would not count against it. But a point that is fixed by some symmetry cannot name a chain in a symmetric way, since no chain of eight is fixed by any symmetry except the identity. This excludes the corners, the middles of edges and pentagons, and all fixed points. A general point has 120 images, and each of the 11 families has 120 chains, so a rule is possible there, but the point does not choose the family. No page gives such a rule.

## 4. What the book says (E1, E5, E7)

- **`lepton-layers-on-bring-handle` already has the chart:** σ₀ is the twist along one shortest curve of Bring's surface and σ₁ the twist along another that meets it. The page is about leptons. It says: "The two tori are put together by choice." The photon's vertex is made of the same two letters.
- `rem:vol41-from-connector` sends the photon's vertex σ₀σ₁⁻¹ to the torus with one hole. It says that this step "is cited, not proved", and it uses it for the muon. `computations/probes/bring_surface_braids` lets the same vertex act on the torus of two shortest curves.
- `torus-genus-index-reading` already has the rule N = 2g + 1 with [3][4] for genus 1 and [9][10] for genus 4. It calls it "a reading, not a derivation", found with both targets known. There N is the label of a knot, here it is the number of strands of the photon.
- No page lets the photon act on nine strands of a surface. So this is a new identification.
- I found no page that ties light or a phase to shortest closed curves. "Least length" would fit a principle of least action, but the book does not say it.
- The family 2g_N − 2 = N!(1/2 − 1/(N−1) − 1/N) never gives a torus (**Lean** `torus_not_in_family`). The chart is a part of the surface and not a smaller member of the family.
- The point p in `def:observation` is a map from the empty strand to the algebra A (`def:categorical-point`). It is not a point of Bring's surface. So "an observer's point makes the hole" would be one more identification.
- *The cone.* `bring-and-exceptional-divisor` says that blowing up the tip of the cone gives Bring's surface, with Euler number −6. A bundle with that number has no section over the closed surface and has one after a point is removed. That is correct. But no page asks for a section. And for a closed torus the number is 0, so this reason gives no hole there. The chart inside Bring's surface does have a hole, because it is a part.

## 5. What fails

*E3, the parameter q.* A twist acts on homology as 1 + n with n² = 0. If a multiple of it satisfies the photon's relation (s − q)(s + 1/q) = 0, then q² = −1 (**Lean** `twist_forces_root`). There [4] = 0 and [10] = 0 (`four_vanishes`, `ten_vanishes`), and 1/([3][4]) and 1/([9][10]) have no value. So the surface gives the braid group of nine strands but not its parameter. To put the photon's q on it is a choice, in genus 1 as well.

*Where q is free* (second reader, from memory, standard). Divide the piece by the involution of its double cover. What is left is a disc with nine marked points. Give each point a phase t: a loop round it multiplies by t. The homology with this coefficient is the Burau representation. Its letters have the two eigenvalues 1 and −t, so the photon's relation holds up to a scale, with q² = t and **q free**. The homology of the surface is the case t = −1, which explains q² = −1. So q would be the phase round a branch point. This phase is an added datum. And it is one representation of the nine strands, not their whole algebra.

*E4, the symmetries.* In genus 1 the two twists of the chain generate all symmetries of the torus with one hole (cited). In genus 4 the eight twists do not: modulo 2 they give a group of 9! = 362880 elements, and all symmetries give 47377612800. All 20 shortest curves together give more than the chain. They keep one quadratic form modulo 2, with 136 zeros. The set of 20 is symmetric under S_5, but its algebra is not the one of nine strands, and the entry 1/([n][n+1]) is not defined for it.

*The double cover.* Nine strands are the branch points of a double cover, with the hole as the tenth. Its involution commutes with all twists of the chain. It is not in S_5, since it acts as −1 on homology, and in S_5 only the identity commutes with everything (**Lean** `five_letters_no_center`). So it is a cover of the bare surface and not of Bring's curve. The price: each of the 1320 chains breaks S_5 completely.

*E8, the twist along the hole.* It is the full twist taken twice, (s_0 ... s_7)^18. With the book's crossing, eigenvalues q and −1/q, it acts on the part with rows (n − k, k) by q^(4c), where c is the sum of the contents:

| n | k = 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| 3 | q^12 | 1 | | | |
| 9 | q^144 | q^108 | q^80 | q^60 | q^48 |

Every exponent is a multiple of 4, and a winding of −6 multiplies it by a whole number. So the factor q does not come from here.

*Is [9] "open" and [10] "closed"?* No. Both are closed values: [10] of the projector on nine strands, and [9] of the projector on eight, which enters when one strand is taken off.

## 6. Choices that remain

1. The surface is Bring's surface with its tiling {5,4} (or its metric), and not only "genus 4". Another surface of genus 4 has other shortest curves. (The genus: the other session.)
2. The photon's strands come from the shortest curves (the zigzags).
3. One takes a longest chain of them.
4. The coupling is read on the largest piece and not on the smallest, the chart. In the chart it would be 1/([3][4]).
5. The photon's q is put on the twists, for example as the phase round a branch point. The homology of the surface has q² = −1.
6. The loop trace and the basis of diagrams.
7. The entry between "nothing" and "each neighbour once".
8. The factor q.
9. The result is the coupling.
10. `def:photon` lives on three strands, with its weights. Which element is the photon on nine strands is open. The entry does not need it. But then it is an entry of the trace form on nine strands, and not of the photon.

Before there were ten. What is no longer needed: a knot with the genus of the surface, positive braids, strand number equal to degree, and a separate reason for the *product*. [9][10] is now one entry. Four are new: 2, 3, 4 and 10. So the count is ten, as before. What has changed is their kind, and not their number. Which chain one takes is a further choice for the operator, but not for the number.

*For general strands:* g_N and n = 2g_N + 1 give [2g+1][2g+2]. That is the product of the two crossing numbers of section 3 in the note before, for every datum with degrees 2 and 3. Whether the shortest curves give a chain of 2g curves for other N is not checked.

## 7. Limits

Lean: `QOU/Electromagnetism/PhotonSurface.lean`, no `sorry`; it has the algebra and no topology. Cited from memory and not opened: Birman and Hilden; Farb and Margalit; Humphries. E3 is shown in homology only. In other representations of the surface a twist usually has more than two eigenvalues; this is by hand and not checked. By hand: the table in section 5, and that the rest of a chain of eight is a disc (Euler numbers −6 and −7).
