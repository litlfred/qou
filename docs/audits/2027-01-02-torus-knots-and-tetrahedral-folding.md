# The knots T(2,9), T(3,5) and the folding of two tetrahedra into three

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text.
Owner, 2027-01-02, relayed by the swarm manager: *"like T(2,9) and T(3,5) are associated to V and W and needed those 9 and 10 steps (or vice versa) to do the compute for tetrahedral folding"*.
Follows `2027-01-02-ten-edges-of-two-joined-tetrahedra.md` (answer there: selected) and `2027-01-02-light-as-a-network-of-the-line.md` (#22966).

## 1. Rules, fixed before the results

*Known beforehand:* the numbers 9 and 10 and the target. The manager sent the counts of edges, tetrahedra, strands, crossings and walks. While planning I had sketched the incidence test of K2 and the Seifert and Tait tests in my head.

- **K1. One crossing for each edge.** A page must say that light, or the Stokes product on this figure, goes along each edge once and makes one crossing per edge.
- **K2. A map, not equal numbers.** Edge to crossing and tetrahedron to strand must be a map that keeps something: which strands a crossing joins, or the symmetry of the figure. The standard constructions of a link from a graph are tried too. A bijection of sets of equal size does not count.
- **K3. General degrees.** With `d` letters in `V` and `e` in `W`, I ask for which `d`, `e` the counts agree. If only for (2, 3), agreement at (2, 3) is one equation met and not a structure.
- **K4. The product.** There must be a reason for `[9]·[10]` and not for the ratio or the difference.
- **K5. The base.** `[c]` needs the base `q`. I ask whether a power of `L` crosses itself by `q`.
- **K6. Which knot belongs to V and which to W** is read from the pages and compared with the figure.
- **K7. The open case.** Weights on edges, corners or tetrahedra that see the charge, under the move 2 → 3: each is refuted, or a counterexample is given.
- **Result.** *Derived* needs K1 to K6. *A map* needs K2. Otherwise *equal numbers only*. No measured number is used.

## 2. Answer

**Equal numbers only.** The counts agree exactly at degrees 2 and 3, and that is a true fact of counting. But no map from the walk to the knot was found, and the ones listed in section 4 are excluded.

| rule | outcome |
|---|---|
| K1 one crossing per edge | **fails**: on no page that I found |
| K2 a map | **fails**: the maps listed in section 4 are excluded |
| K3 general degrees | the counts agree **only** for degrees 2 and 3 |
| K4 the product | **fails**: one move gives a ratio or a difference |
| K5 the base `q` | **fails** under the premise of one scale; free without it |
| K6 which knot to which strand | the figure and the pages say the opposite |
| K7 weights on edges | **refuted**, also if the other edges change theirs |
| K7 weights on corners | no help, if each corner has its own factor; the rest is open |
| K7 weights on tetrahedra | **not refuted**: there is a counterexample, but it gives no strength |

## 3. What is right in the picture (K3)

Corners are the letters of `V + W`. Leave out a letter of `V`: this gives 2 tetrahedra, which share the triangle `W`. Leave out a letter of `W`: 3 tetrahedra, which share the edge `VV`.

| | tetrahedra | edges | knot | strands | crossings | genus |
|---|---|---|---|---|---|---|
| leave out a letter of `V` | 2 | 9 | T(2,9) | 2 | 9 | 4 |
| leave out a letter of `W` | 3 | 10 | T(3,5) | 3 | 10 | 4 |

For every knot drawn as a positive braid, crossings = strands + 2·genus − 1. So both rows have "edges = tetrahedra + 7". The manager's count is right.

**For general degrees it is an accident of (2, 3).** Take `d = 2` and any `e`, with the knots T(2, e²) and T(e, e + 2).
- First row: `e(e+3)/2 = e²` holds only for `e = 3`.
- Second row: `(e+2)(e+1)/2 = (e−1)(e+2)` holds only for `e = 3`. (The left side is right for `e ≥ 3`. For `e = 2` the edge `WW` is missing, and it is 5 against 4.)

For `d ≥ 3` both rows have all edges. For all degrees from 2 to 29 the script finds only (2, 3). Other ways to continue the knots to general degrees are possible. None is on a page.

**The walks.** With 9 edges a walk along each edge once goes from tip to tip, and there are 132. With 10 edges it closes, and there are 528 from each corner. Both are confirmed. They are one count: cut a closed walk at the tenth edge. So there are many walks, and nothing picks one.

## 4. Is there a map? (K1, K2)

**K1.** The pages with the Stokes product order it by *faces*. On the plaquette page each edge carries a phase. An edge lies in two or more faces, so it is used more than once, and on a closed surface the total is 1. I found no page where light goes along every edge exactly once, and none where an edge makes a crossing.

**Strand = tetrahedron, crossing = edge.** In a braid drawing that is as short as possible, every crossing joins exactly two different strands. Count how many tetrahedra contain each edge.

| | edges in 1 tetrahedron | in 2 | in 3 | sum | the knot needs |
|---|---|---|---|---|---|
| 9 edges | 6 | 3 | 0 | 12 | 9 × 2 = 18 |
| 10 edges | 3 | 6 | 1 | 18 | 10 × 2 = 20 |

So no such map keeps "which strands meet at this crossing". **Excluded.**

**Strand = corner, crossing = edge.** An edge is a pair of corners, and a crossing is a pair of strands. So this is the most natural map of all (named by the second reader). Five strands, and each pair crosses once: that gives exactly 10 crossings, and 9 without `VV`. It *does* keep which strands meet. But the braid is not one of the two knots:
- *10 crossings:* the only such braid reverses all strands. Its closure has 3 components. T(3,5) has one.
- *9 crossings:* there are four such braids. All their closures have 2 components. T(2,9) has one.
- Also by the formula of section 3: a positive braid on five strands that closes to a knot of genus 4 has 5 + 8 − 1 = 12 crossings.

So the figure gives a braid with 10 and with 9 crossings, but not these knots. **Excluded for the knots.** The count itself is followed up in a separate note on pairs of strands (#22972).

**The standard link of a planar graph.** It has one crossing for each edge, so it is the natural candidate. The figure with 9 edges is planar. Its alternating link has determinant 75, the number of spanning trees. T(2,9) has determinant 9. A drawing of T(2,9) with 9 crossings is always alternating (Kauffman, Murasugi, Thistlethwaite). So its graph has 9 spanning trees and not 75, and no choice of signs helps. **Excluded.** The figure with 10 edges is the complete graph on 5 corners, which is not planar. So it has no such link in the plane.

**Symmetry.** T(2,9) as a braid has a turn of order 9 that moves all crossings in one cycle. The figure with 9 edges has no symmetry of order 9. Its edges fall into 6 and 3. Order 3 does match: turning the three letters of `W` moves the 9 edges in three cycles of three, as the cube of the turn of T(2,9) does with its crossings. The reflections do not match. Exchanging two letters of `W` fixes 3 edges, and a flip of T(2,9) fixes 1 crossing. For 10 edges there is a partial match: a turn of the five corners splits the edges into pentagon and pentagram, 5 and 5, as T(3,5) has five crossings of each kind. But this turn mixes letters of `V` and `W`, and it does not keep the three tetrahedra. So it gives "crossing = edge" only by giving up "strand = tetrahedron".

**The walk on the line `L`.** The manager's point is right: on `L` a braid acts only by its number of crossings, so no bundle of equal strands is needed. But for the same reason the *knot* plays no role there. Every braid with 9 positive crossings gives the same number. So:
- on `L` the picture has the count and no knot;
- on `V` or `W` the knot matters, and the objection T3 of the earlier note returns, because the edges are not equal strands.

I did not show that no other construction exists.

## 5. Product, base, and which knot is which (K4 to K6)

**Product.** One move compares two sides. On `L` this gives the ratio `μ^10/μ^9 = μ`, or a difference. Doing one after the other gives `μ^19`, and braid minus mirror then gives `[19]`. The product `[9][10]` needs each side to be taken with its own mirror, separately, and each difference divided by `h`. One reason for a product would be a normalised square, `|⟨a|b⟩|²/(⟨a|a⟩⟨b|b⟩)`. It does not help: the norm of a walk is the braid *times* its mirror, which is 1, and not the difference.

**Base.** `[c]` at `q` needs a strand that crosses itself by `q`. Both knots have one component, so all strands have one colour `L^n`.
- With the line at `q^(1/30)`: `n² = 30`, impossible.
- With the electric part `3/4 · (k/3)²`: `k² = 12`, impossible.

So under the premise of one scale no power of `L` has the base `q`. Without that premise the crossing of `L` is free, and `q` is allowed but chosen. The extra factor `q` in `q[9][10]` has no reason either.

**Which is which.** In the figure the two tetrahedra of T(2,9) are labelled by the letters of `V`, and the three of T(3,5) by those of `W`. The pages read T(2,9) with the strong force and T(3,5) with the weak one, so the other way round. (Draft #22956 would call T(3,5) the vertex of beta decay.) The owner's words leave both open. The figure alone does not decide it, since T(2,9) goes with leaving out a letter of `V` and equally with sharing the triangle `W`.

## 6. Weights on edges, corners and tetrahedra (K7)

#22966 shows that weights on *faces* that see the charge do not survive the move 2 → 3. This is the rest.

**Edges: refuted.** Let edges carry whole charges that balance at every corner, as for `L^n` on a network. Written with a phase at each corner, an edge has a factor that depends on the difference of its two phases. *Premise:* the two sides of the move agree inside every larger network, so for all five phases, and no factor is zero anywhere.

The nine old edges may change their weights, and each corner may have a factor of its own. Only the tenth edge contains both tips. Call its factor `f` and the phases of the tips `a` and `b`. Keep the other phases fixed and take the ratio `F(a,b)F(a′,b′)/(F(a,b′)F(a′,b))`. Everything else cancels, and what is left is

`f(a−b) f(a′−b′) = f(a−b′) f(a′−b)`.

So `f` is a constant times `e^(ikθ)`. The tenth edge carries one fixed charge `k`, and `k = 0` if the weight is the same for `n` and `−n`. So its weight never sees the charge. ∎ (This form is the second reader's. My first version kept the old weights fixed.)

**Corners.** A factor for each corner is covered by this. A weight that depends on all charges meeting at a corner is a general state sum. That case stays **open**.

**Tetrahedra: not refuted.** There is a known weight that sees whole charges and survives the move: the tetrahedron index of Dimofte, Gaiotto and Gukov, a series in `q` with two whole charges on each tetrahedron. The book has pages on this index, and I found the move on none of them. The identity is

`I(m₁−e₂, e₁) · I(m₂−e₁, e₂) = ∑_{e₃} q^{e₃} I(m₁, e₁+e₃) I(m₂, e₂+e₃) I(m₁+m₂, e₃)`.

I checked it through order `q⁶` for 81 choices of the charges, and the second reader with a separate program through `q⁸`. That is a check and not a proof. So "no weight on tetrahedra" would be **false**.

What it does *not* give:
- *A strength.* The total does not change under the move, so it holds nothing that depends on the number of cells. The weight has no free strength that the move could fix. `q` stays free.
- *The numbers 9 and 10.* They do not occur in it.
- *A cost.* Its terms have both signs. So it is not a weight of the kind used for the line in #22966.
- *The charge that flows along an edge.* The index puts on each tetrahedron the numbers `m`, `e`, `−m−e` on its three pairs of opposite edges. They add up to 0 at every corner, and `e₃` shows on no edge: the tenth edge has the total 0. These numbers have no direction, while a charge that flows along an edge has one. If the three letters of `W` are treated alike, they all vanish on the nine edges (#22972, section 7). So they are not the charge of a strand. Another reading, for example a charge around a loop, is not excluded.

Also, the invariance is for ideal triangulations for which the sum exists. Not every triangulation has one.

## 7. What could still decide

A page or an axiom that says "light goes once along every edge and crosses once on each" would settle K1. K2, K4 and K5 would remain. I recommend not to pursue the identification with the knots. The index of section 6 is the better place to look for a rule on tetrahedra that sees charge, but by the above it will not give a strength.

## 8. What was checked

- Script `computations/probes/torus_knots_and_folding/checks.py`, whole numbers only: counts, incidences, walks, spanning trees, planarity, degrees up to 29, the identity of the index through `q⁶`.
- By hand: sections 4 to 6, with a second reader, whose points are marked. No Lean.
- Pages were searched by words, not read one by one.

## Literature

- L. H. Kauffman, Topology 26 (1987) 395–407; K. Murasugi, Topology 26 (1987) 187–194; M. B. Thistlethwaite, Topology 26 (1987) 297–309: alternating drawings have the least number of crossings, and conversely for prime links. From memory.
- T. Dimofte, D. Gaiotto and S. Gukov, *3-manifolds and 3d indices*, Adv. Theor. Math. Phys. 17 (2013) 975–1076. S. Garoufalidis, *The 3D index of an ideal triangulation and angle structures*, Ramanujan J. 40 (2016) 573–604. From memory; the identity was checked as stated above.
