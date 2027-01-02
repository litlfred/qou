# Which torus knot operators are active, and can they account for [9][10]?

2027-01-02. Research note, draft. Work item `qou-flv1`. No page, number, choice or definition changes.

**Asked by** the owner, 2027-01-02, relayed by swarm manager #2, verbatim: *"what torus knot opeartors are active..."* and *"can they accoutn for [9][10] or [3][3][2][5]?"*.

## 1. The rule for the network question, written before any count with weights

Question: is there a network, fixed by Bring's surface or by the datum (V, W, L) without a choice, whose weighted tree count or conductance is `[9][10]` or `q[9][10]`?

- **T1 (networks from the surface).** Allowed are the vertex graph of the regular map {5,4} on Bring's surface and that of its dual {4,5}. They are fixed by the surface and its full symmetry.
- **T2 (weights).** A weight on the edges counts as free of choice only if every symmetry of the map keeps it.
- **T3 (readings).** Two: the weighted number of spanning trees, and the conductance between two vertices.
- **T4 (target).** `[9][10]` and `q[9][10]` as Laurent polynomials in `q`. Agreement at one value of `q` does not count.
- **T5 (datum).** For (V, W, L) I know of no network that the axioms name. If I find none, the answer is "not named", and I do not build one to fit.
- **T6.** A negative result is reported as it is. No other network is tried because of the result.

**Known before this was written:** the unweighted tree counts of the two graphs, `2²⁵ 3⁴ 5³ 7⁴` and `2²⁵ 3⁴ 5⁷` (Lean, `bring_spanningTrees`, `bringDual_spanningTrees`). So a negative outcome was to be expected.
