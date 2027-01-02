# The tetrahedral flip and light

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Owner, relayed by the swarm manager: "and need to be able to do tetrahedral flip in electricl network/lightning claculation"; "prove for general model in QOU, not just SM"; "which vacuum loops are allowed".

## 1. Rules, fixed before the checks

- **F1. Light.** One number (the phase) on each edge. The curvature `F` of a triangle is the sum around it. The action is `Σ w_σ F_σ²`, one weight for each triangle. An edge that is new and inner is removed by least action.
- **F2. Allowed.** A move is *allowed* if the action before and after agree as functions of the phases on the old edges, after a change of the weights of single outer triangles. The weights may be any elements of a commutative ring, so they may depend on `q`. No weight is chosen to make it work.
- **F3. Scope.** All moves `k → l` with `k + l = D + 2` in every dimension `D`. A "no" holds for F1 and F2 only. If a wider class of boundary terms changes the answer, this is said.
- **F4. Colours.** The sum over the new edge is the one on `prop:quantum-six-j-identities`. Colours of neighbours are left free. No colour is put in to get nine; if the sum gives `[n][n+1]`, the note says for which neighbours and what is still chosen.
- **F5. Limit.** The large-colour limit of the 6j network is taken from a source or a page, with its hypotheses. What is not in a source is marked as my reading.
- **F6. The book's operator.** `tr D⁴` of the twisted operator, to second order in the phases, with the two cell conventions of the earlier notes.

Not blind. Known before: the manager's negative result for the 2-3 move, the target `[9][10]`, the state-sum theorem `face_two_three`. My hand argument for F1 to F3 was sketched before this commit; the scripts and the Lean were not written.

The rules were committed in c0953844187.

## 2. Answer

1. **Light as curvature squared, one weight on each face, does not allow the tetrahedral flip.** This holds for all positive weights, in every dimension from three on, also when the weights depend on `q`. For general weights it fails as soon as two of the new faces have non-zero weights with a non-zero sum (in a domain with `2 ≠ 0`). The exception is light of strength zero inside: all but one new face with weight zero, and the old inner face too.
2. **It does allow the other move, one new corner inside a cell,** exactly when the weights of the new faces are products (for positive weights). An overall factor passes through, so no strength is fixed.
3. **The 6j network allows the flip because it has light of strength zero.** A published result says it: three-dimensional SU(2) gauge theory is the 6j network *with one more term*, and that term breaks the invariance. The strength sits in that term and is put in by hand.
4. **The flip gives `[n][n+1]` if the outer triangle has the vacuum colour and the spokes have the colours `n-1` and `n`.** In general it gives `[a+1][b+1]`. So the last colour follows from the neighbours, each colour counts once by its own loop, and the neighbours 8 and 9 are still put in by hand.
5. **The book's operator `D⁴` does not allow the flip either,** with or without cells, up to boundary terms on single faces.

## 3. Light and the moves (question a)

**All moves.** Take `N = D + 2` corners, split in `A` (`k` corners) and `B` (`l` corners). Before the move a set of corners is there if it misses a corner of `A`, after it if it misses a corner of `B`. So the new inner faces are the triangles that contain `A`, and the old ones those that contain `B`.

| Move | What is new inside | Light |
|---|---|---|
| `1 → l`, `l ≥ 3` | a corner, `l` edges | allowed with product weights |
| `2 → 2` (two dimensions) | one edge on each side | allowed: two weights in series |
| `2 → l`, `l ≥ 3` | one edge, `l` faces (the face `B` disappears if `l = 3`) | **not allowed** |
| `3 → l`, `l ≥ 3` | one face `A`, no edge (the face `B` disappears if `l = 3`) | **not allowed** |
| `k → l`, both `≥ 4` | no edge and no face | nothing to see |

Three dimensions have `1 → 4` and `2 → 3`; four have `1 → 5`, `2 → 4` and `3 → 3`.

**Why `2 → l` fails.** Let `s, t` be the ends of the new edge, and `u_i` the weight of the face `s t i`. Least action removes the phase of the edge and leaves

> `Σ_{i<j} u_i u_j L_ij² / Σ u`, where `L_ij` is the sum of the phases around `s i t j`.

This contains the product of the phases of the edges `s i` and `t j`. These two edges have four different corners, so no triangle contains both, and no square of a curvature of one triangle gives this product. So `2 (Σu) u_i u_j = 0` for all `i ≠ j`, in any commutative ring (Lean). In a domain with `2 ≠ 0` and `Σu ≠ 0`, at most one `u_i` is not zero. Least action then makes that face flat, so nothing is left inside. For positive weights this never happens.

**Why `3 → l` fails.** Two edges with a common corner lie in exactly one triangle. So the product of their phases occurs in one square only, and the squares of the curvatures of different triangles are linearly independent. The weight of an inner face cannot be moved to other faces: it must be zero.

**Why `1 → l` works.** With `u_ij = c_i c_j` on the face of the new corner and the old edge `i j`, and `C = Σ c`, least action gives

> `Σ_{i<j} c_i c_j (…)² = (1/C) Σ_{i<j<k} c_i c_j c_k F_ijk²`.

Conversely, for `l ≥ 4` and positive weights, the product form is needed, by the checker's proof: let `G` be the inverse of the network of the `u`. The product of the phases of `i j` and `k m` has the coefficient `-2 u_ij u_km (G_ik + G_jm - G_im - G_jk)`, and no triangle contains both edges. So `G_ij = f_i + f_j` away from the diagonal, and on vectors with sum zero `G` is a diagonal matrix `d_i`. That is the star with the resistances `d_i`, whose full network has `u_ij = (1/d_i)(1/d_j)/Σ(1/d)`. Both sides scale alike, so the strength stays free.

**As a circuit.** In three dimensions the curvature is a current through the faces, conserved in each tetrahedron, and the weight is a resistance. The move `1 → 4` is the star and its full network of six wires, the star-triangle move with one more lead. The flip would replace two nodes joined by a wire, with three leads each, by a triangle of nodes with two leads each. These have different answers at the six leads.

**What is not excluded.** Without cells, the difference of the two actions is always made of products of two outer faces *that share an edge*: `L_ij` is the difference of the outer faces `s i j` and `t i j`, and the inner face is the sum of three that meet in pairs. So the flip holds if the boundary may carry such bending terms. They are then no longer light with one weight on each face, and each further flip makes new ones. I did not study an action that has them from the start.

**Summed instead of least action.** For a sum over the phase of the new edge, `face_two_three` and `face_two_four` (`docs/audits/2027-01-02-dual-networks-lean.md`) already give a constant weight, for outer weights that vanish nowhere. The only other case I know is the opposite one: every face has curvature zero.

## 4. The 6j network and the strength of light (question a, second part)

- **Source** (abstract read): R. Anishetty, S. Cheluvaraja, H. S. Sharatchandra, M. Mathur, *Dual of 3-dimensional pure SU(2) Lattice Gauge Theory and the Ponzano-Regge Model*, arXiv:hep-lat/9210024. Written in colours, the lattice theory is the "Ponzano-Regge model of 3-dimensional gravity with a term that explicitly breaks general coordinate invariance". Conversely, the 6j network is the lattice gauge theory "where all plaquette variables are constrained to the identity matrix".
- **My reading.** A face without curvature is light of strength zero. So the flip and a strength exclude each other: the 6j network alone is the point of strength zero, and the breaking term, which depends on the colour of each edge, carries the strength. This agrees with section 3, where only the two ends survive: a constant weight and zero curvature.
- **Large colours.** For `q = 1` the source of the limit is Ponzano and Regge (1968), proved by J. Roberts (1999): one symbol goes like the cosine of the sum of edge length times angle, over the root of the volume (from memory of the literature, not read for this note). The pages have the version for real `q → 1` (`six-j-hyperbolic-asymptotics-real-q`) and for a root of unity. All are about one symbol. The exponent is an angle times a length, and the weight is a phase. It is the action of gravity in three dimensions. It is not a curvature squared with a positive weight. So I find no limit in which the 6j network becomes light.
- **At the book's `q`** there is a second reason: the state sum has infinitely many colours and its convergence is not established (`tv-rt-string-net-root-of-unity-only`).

## 5. The sum over the new edge (question b)

On `prop:quantum-six-j-identities` the sum is `Σ_x (-1)^x [x+1]` times three tetrahedra over three face weights, for `x` allowed by the three faces at the new edge. Its colours are given by the neighbours: from the largest difference to the smallest sum.

**The case where the tetrahedra drop out.** Give the triangle `0 2 4` the vacuum colour. Then the three edges from `1` to it have one colour `a`, and the three from `3` one colour `b`. Each tetrahedron cancels one face weight, and the identity becomes (Lean: `vacuum_triangle`, where `[1], …, [a+b+1]` are units; `sum_even` needs no units)

> `Σ_x (-1)^x [x+1] = (-1)^(a+b) [a+1][b+1]`, `x = |a-b|, |a-b|+2, …, a+b`.

- For `a = n-1`, `b = n` the colours are `x = 1, 3, …, 2n-1`, which are `n` colours, and the sum is `[2] + [4] + … + [2n] = [n][n+1]`.
- So the unweighted sum of the `[2k]` is the flip with a vacuum triangle. **Gain:** each colour counts once because the flip gives each edge one loop `[x+1]`, and the sum stops by the triangle rule.
- `[a+1][b+1] = [n][n+1]` holds only for the neighbours `n-1` and `n` (compare the highest power of `q` and the value at `q = 1`). For `[9][10]` the spokes have the colours 8 and 9.
- **Still chosen:** the vacuum triangle, the two colours 8 and 9, and that they are neighbours. The factor `q` does not occur. The flip holds for every `a` and `b`, so it cannot select them.
- **Which object it is:** two separate loops with `n` and `n+1` states and their splitting; see section 11. The single terms `[2k]` are also values of linked loops of colours 2 and `k`; that is another diagram with the same number.
- With other colours on the triangle, the tetrahedra stay. I did not search for further coincidences.

## 6. The flip for general degrees (question c)

**True statement.** For `t ≥ 2`, on `N = 2t-1` corners split in `t-1` and `t`, the exchange is a move of a triangulation of dimension `N-2 = 2t-3`, with `t-1` cells before and `t` after. This is the general complement rule (`TetFlipWindow.pachner_complement`, in Lean). The dimension is three only for `t = 3`, that is `N = 5`.

**Two limits.**
- The new inner piece is an edge only for `t = 3`. For `t = 2` it is a corner. For `t ≥ 4` the `t-1` corners are already joined, and the new inner piece is a cell with `t-1` corners. Light sees a new face for `t = 4` and nothing for `t ≥ 5`.
- The figure "one cell for each tip on a common face" of the earlier note is this move only for two tips. For more tips it is another figure.

I built nothing on letters at the corners. No page says it.

## 7. The operator of the book (question d)

The pages have the twisted operator on corners, edges and faces (`twisted-plaquette-curvature`, `curved-hodge-dirac-square`). The square of a curvature occurs first in `tr D⁴` (`dirac-power-expansion-action-terms`). No page gives a rule for solid cells; the one used here is that of the earlier notes.

To second order in the phases, with the new edge by least action (exact):

| | Terms on single outer faces | Also pairs of outer faces at an edge |
|---|---|---|
| without cells | no | yes |
| with cells | no | no |

So the flip fails for `D⁴`. The earlier notes found the same for a fixed phase and for the sum.

## 8. What was checked and how

- **Lean** (compiled directly, standard axioms, no `sorry`): `MathlibExt/Electrical/CurvatureFlip.lean` with `squares_independent`, `new_edge`, `new_edge_pos`, `new_corner`, for any finite set of corners and any commutative ring; `MathlibExt/QuantumSixJ/VacuumTriangle.lean` with `vacuum_triangle`, `sum_even`, `neighbours`. The full library was not built.
- **Script** `scripts/flip_and_light_check.py`: the table of moves, the equations for `2 → 3`, `3 → 3` and `2 → 4`, the product weights for three to five corners, and section 7.
- **By hand only:** the need for product weights, the uniqueness of the neighbours in section 5, the bending terms in general, and the circuit picture.
- **Limits.** One phase on each edge, so light without colour. For a non-abelian field only section 4 speaks. No number was put in to reach nine, and nothing derives `q` or the strength.

## 9. Literature

- Read for this note: the abstract of arXiv:hep-lat/9210024 (section 4), and the pages and notes named above.
- Found by search, abstracts read, not used: D. Diakonov, V. Petrov, arXiv:hep-th/9912268 (Yang-Mills theory in three dimensions as gravity *plus* a further term, the same pattern); R. Oeckl, H. Pfeiffer, arXiv:hep-th/0008095 (the dual in any dimension).
- From memory: Ponzano and Regge 1968; J. Roberts 1999.
- I did not find the statement of section 3 in a source. I do not claim that it is new.

## 10. All allowed loops, and one of them (added later the same day)

Asked by the swarm manager, after the owner: "keep pushing on the tetrahedral flip and 6j vacuum loop limit". The two identities and the target were known to me before this section, so it has no blind part. Same rules F1 to F6.

**The rule for the allowed loops.** Two edges of a triangle carry `a` and `b` strands. The third may carry `x = |a-b|, |a-b|+2, …, a+b`, which are `min(a,b)+1` loops. Their loop values add up to `[a+1][b+1]` (section 5, `vacuum_triangle`, for all `a, b`, wherever `[1], …, [a+b+1]` are units). Each `x` occurs once; this is the Clebsch-Gordan rule (`MathlibExt/UqSl2ClebschGordan.lean`). The last loop is the triangle inequality, so no cut is put in.

**The link to the cup and cap.** The squared symbol of a tetrahedron with an empty edge is `1/([a+1][b+1])` up to sign, for *every* allowed `x` (`empty_edge_square`; for a single strand `x = 1` it is section 6 of `cup-cap-and-the-number-eight`). Together with section 5 this gives (orthogonality with the empty edge, where `[1], …, [a+b+1]` are units)

> `Σ_x [x+1] / ([a+1][b+1]) = 1` (`shares`).

So "all loops together" and "one cup and cap" are inverse to each other because they are the whole and the unit of one division into shares:

- two loops of `a` and `b` strands lie side by side, with nothing between them;
- the pair is in the joint colour `x` with the share `p_x = [x+1]/([a+1][b+1])`;
- each state of weight `w` in that colour has the share `w/([a+1][b+1])`.

For `q > 0` the shares are positive and add to one.

**The book's formula in this picture.** Take `a = n-1`, `b = n`, and the lowest colour `x = 1`, one strand V. Its two letters have the weights `q` and `q⁻¹`. So

> `q⁻¹/([n][n+1])` is the share of one letter of V, the one with weight `q⁻¹`, when a loop of `n-1` and a loop of `n` strands are found joined by a single V.

At `n = 9` this is the form of the bare formula, with its factor `q⁻¹`. The same number is the one-sided share of the chain. The step of the Jones-Wenzl projector is the number without the factor `q⁻¹` (`2027-01-02-fsc-phase5-synthesis.md`, test 5A). This is a third way to say one number. It is not a derivation: the letter, the colour `x = 1` and `n = 9` are read from the formula. The other letter gives `q/([n][n+1])`. And a share is not yet a strength of light: by section 4 the flip-invariant network alone has strength zero.

**Signs.** All allowed `x` have the parity of `a+b`. So `(-1)^x = (-1)^a (-1)^b`, and every sign cancels in the shares. In the sum without division the common sign is `-1` for neighbours.

**Where the triangle (V, n-1, n) comes from.**

- One strand on an edge makes the other two edges neighbours, `b = a ± 1` (`one_strand`). So "neighbours" does not have to be chosen as soon as one edge is a single V.
- The number `n` stays free. The flip holds for every `a, b`. From outer edges with one strand each, the new edge has at most two strands. Repeated flips allow larger colours, but nothing stops at 8.
- In a closed vacuum diagram every colour is summed. At real `q` there is no last colour, and the sum of `[a+1]²` over all colours has no finite value. At a root of unity there is a last colour, and its choice is the choice of the level.
- The steps between the letters of V and W are not a reason for 8 either; the manager withdrew this idea (the nine steps are spins 2 and 3/2 at half steps).

**So "why 8 strands on the edge" is open.** I found no answer in the flip or in closed diagrams.

**Choices in this reading:**

1. a loop of `a` and a loop of `b` strands beside each other, unlinked (the vacuum triangle);
2. one V joins them (then `b = a ± 1`);
3. 8 strands (then 9);
4. one letter of V counts alone, the one with weight `q⁻¹` (the whole V has `[2]/([n][n+1])`; closing the trace on the other side exchanges the letters, so the letter and the side are one choice);
5. the share is the strength of light.

Five choices. The weight of each loop, the last loop, the signs and the neighbours are no longer chosen. This is a count for this reading only. I do not compare it with the count of nine for the chain, which may list finer steps.

**Lean** (compiled directly, standard axioms, no `sorry`), in `VacuumTriangle.lean`: `empty_edge_square`, `shares`, `one_strand`. By hand: the letters and the signs.

## 11. The vacuum triangle is two separate loops (added later the same day)

Asked by the swarm manager: is the flip with an outer triangle of the vacuum colour the same object as two vacuum loops of `n-1` and `n` strands side by side, and does this explain the triangle? By hand, no new Lean.

**Same object: yes.** Draw a line across each of the nine outer edges, with its colour, and a vertex in each of the six outer faces. This is a prism: a triangle of lines with the colours of the spokes from `1`, a triangle for the spokes from `3`, and three lines between them with the colours of the triangle `0 2 4`.

- If these three are empty, the prism falls apart into one closed strand of colour `a` and one of colour `b`. Its value is the product of the two loops, `(-1)^(a+b) [a+1][b+1]`.
- The new edge fuses the two strands: on `a` and `b` side by side the identity is the sum over `x` of `loop(x)/θ(a,b,x)` times "join to `x` and split again". Closed up, each term gives `θ · loop/θ = loop(x)`. This is the sum of the flip, term by term.
- It is also the splitting on `products-of-two-quantum-symmetric-powers` at `N = 2`: the part `i` has `a+b+1-2i` states, so `x = a+b-2i`, each once (`2027-01-02-linked-loops-general.md`, section 4). For the neighbours `n`, `n+1` the sum is also proved in the vacuum ring (`LinkedLoops.vacuum_sum`); for all `a, b` it is `vacuum_triangle`.

So this is one identity seen from two sides, and no new source for 8 and 9.

**Is it a reason for the vacuum triangle? Only half.**

- "An observation closes" is not enough. The prism with three lines between the triangles that are not empty is closed too. Closed means no open ends; the vacuum triangle means two pieces.
- "An observation is a knot or link, without vertices" gives more. Then at each of the six vertices two lines carry one colour and one is empty, or all three are empty. So the lines that are not empty form closed loops in the prism (the list is the checker's):
  1. **two loops:** only the two triangles, with the three lines between them empty. This is the vacuum triangle;
  2. **one loop** of a colour `c`: one of the 14 single loops of the prism, with 3, 4, 5 or 6 lines. Then some face at the new edge has an empty spoke, so the flip has a *single term*, `x = 0` or `x = c`.
- So *if* an observation has no vertices, the vacuum triangle follows as soon as there are two loops and not one. That premise comes to me as a relayed remark of the owner ("knot only observation cap cup"). I did not check it against a page, and I do not use it as proved.

**Effect on the count in section 10.** Choice 1, "two loops beside each other", and "the outer triangle is vacuum" are one choice, not two. With the premise it shrinks to "two loops and not one". The count stays at five, and 8 strands stays open.
