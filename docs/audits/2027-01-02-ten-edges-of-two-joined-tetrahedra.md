# Ten edges of two joined tetrahedra

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Owner, relayed by the swarm manager: "teisted dirac is what we use for non-anelian stokes on tetrahedra too", and earlier "the 8 is the cap and cup two triangle faced tetrahead joined to do non-abenal stokes. funadmental part of volume/mass/geom/kashev conj etc." The reading below is the manager's.

**Reading.** The n = d + e letters are corners. Adding and removing a letter is the chain complex of the simplex on n corners. Two tetrahedra joined along a triangle have 5 corners: the triangle is W, the two tips are V. They have 9 edges. The tenth edge joins the tips, and the 2-3 move adds it.

## 1. Rules, fixed before the checks

- **T1.** The book itself puts the letters of W_x + V_y on the corners, and not only an isomorphism of complexes.
- **T2.** The step from n to n + 1 edges follows from the gluing for general degrees.
- **T3.** For general q the edges count as [9] and [10], or they are equal Hecke strands in one symmetric bundle.
- **T4.** The weight of the 2-3 move in the book is 1/([9][10]), or the Jones-Wenzl number of one strand added to nine.
- **T5.** The factor q has a reason.
- **T6.** One of the two counts of ten, edges or legs, is excluded by a reason.

*Derived* needs all six. Not blind: 9, 10 and the target were known.

The rules were committed in 1684284ae1.

## 2. Answer

**Selected. The picture explains why 9 and 10 are neighbours. It does not give [9] and [10].**
T2 holds. T1, T3, T4 and T5 fail. T6 goes against this count, for the photon.

## 3. What holds: the step from 9 to 10

Two simplices joined along a common facet with e corners have **two tips, always**. So d = 2 comes from the joining of two bodies (cup and cap), for every e. All pairs of corners are edges, except the pair of tips:

> edges: C(e+2, 2) - 1 before the move, C(e+2, 2) after it.

For d letters in the place of the tips, C(d, 2) pairs are missing. That is one exactly for d = 2. So "neighbours" belongs to degree 2. With e = 3, which means tetrahedra and ordinary space, the numbers are 9 and 10.
This is a better reason for the pair of plain numbers than the earlier ones, and it uses the owner's own figure.

The tenth edge joins the two tips. In the letters it is V V. It carries no colour and no weak charge, and it has the line charge of the charged lepton.

## 4. What fails

*T1.* In the book the figure is there with its move (`bipyramid-pachner-stiffening`), and the letters are there (axiom S1). I found no page that puts W on the triangle and V on the tips (text search). It would be a new identification. In the generation remark (`tetrahedral-generation-rays-scope`) the corners carry something else, the generations.

*T3.* Pairs of five equal strands count as [5][4]/[2] = [7] + [3]. By sectors the nine edges count as [3]([2] + 1) and the tenth as 1. None of these is [9] or [10]. The edges are permuted only through the corners: by S_3 x S_2 before the move and by S_5 after it, and not freely among themselves. So they are not ten equal strands.

*T4.* The book gives this move three weights, and none is 1/([9][10]):

| Page | What the tenth edge does |
|---|---|
| `bipyramid-pachner-stiffening` | the conductance from tip to tip goes from 3/[2] to 1 + 3/[2] |
| `quantum-six-j-identities`, item 1 | the colour x of the tenth edge is summed, with weight (-1)^x [x+1] and the theta weights of its three faces |
| `pachner-pentagon-borromean` | the move is the pentagon identity, and the value of the body **does not change** |

The last row is the strongest objection. The state sum is built so that the tenth edge has no effect. A coupling that is the weight of this move would have to come from something that is not invariant, such as the conductance.
The step 1/([9][10]) belongs to a bundle of nine strands that gets one more (Jones-Wenzl). The edges of the figure do not form a bundle.

*T5.* Nothing in the figure gives the factor q. The spokes have q on one side and 1/q on the other, and they enter as [2].

*T6.* Edges are pairs of letters. They are states. The photon is an operator, and for it the legs are the fitting count (earlier note). In the book the photon moves along an edge (`twisted-plaquette-curvature`), so an edge count is possible in principle. Both counts agree only at five letters, so the number 10 cannot decide.

## 5. What could decide

A process that is not invariant under the move, built from the twisted Dirac operator on this figure, with the coupling read off and not chosen. The owner's remark points there. I have not found one on the pages, and I do not invent one here.

## 6. Limits

Script: `scripts/ten_edges_check.py`, exact. The three pages of section 4 were read, not rebuilt. No Lean. The numbers were known before the rules.
