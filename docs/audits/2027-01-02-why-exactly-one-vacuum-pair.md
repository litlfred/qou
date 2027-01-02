# Why exactly one vacuum pair? The fourth power of a twisted Dirac operator

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text. No comparison with the measured coupling.
Follows `2027-01-02-twisted-dirac-yang-mills-gap.md`, section 4.

Owner, verbatim, relayed by the swarm manager: "keep pushing on why exactly one vacuum pair.   look at twisted dirac's D^4?"

## 1. Rules, fixed before the checks

Known before, from the swarm manager: on one and two triangles tr D² has no phase, tr D⁴ has −4(x + 1/x) for each face, tr D⁶ has one power of x with a weight that depends on the neighbours, and tr D⁸ has x². The constant 2/(3π) of the book's formula for 1/α is known to me, so anything that reproduces it is called a reading.

- **P1.** General statement for cells with any number of corners, over every commutative ring: which powers of D see a face, with which weight. The conditions on the complex are named and tested on the pentagons of Bring's surface.
- **P2.** The first power at which k turns round one face can occur is determined for all k, not only 2.
- **P3.** Letters with charges: the exact form first, then the expansion.
- **P4.** "The action stops at D⁴" counts as explained only by a page or by a property that selects the fourth power without choosing a step or a dimension. What the book's own action and its page on heat dimension say comes first.
- **P5.** "One vacuum pair" counts as D⁴'s term only if the two sides of the term are a particle and an opposite particle going round. If it is one face in two directions, this is said.
- **P6.** The size: what can fix it is said before any number. If it needs π, the source of π is named.
- **P7.** The count of choices, and an opponent's section.

The independent reader checked the head 0e9c17dbfa: Lean and both scripts pass, and the numbers 48 and 36 of section 12 were found again with separate code. Three corrections are worked in and marked.

These rules were written after the swarm manager's small cases and after my first look at the base note, and before my own computation. Their fingerprint (sha256) begins 77bac414cc0e5252.

## 2. Answer

1. **"One pair" and "one turn" are two different statements.** A single trace, of any power of D, is *one* closed line of the state. A closed line runs forward on one side and back on the other, and that is one vacuum pair. So *one pair* comes from the action being **one trace**, and not from the fourth power. Two pairs would be a product of two traces. The fourth power says something else: this one line goes round a face **once**.
2. **The fourth power is the first that sees light, and there it is exactly one turn for each face.** For cells with any number of corners, tr D⁴ = 4 Σ (2 − H − 1/H) + a number without phases. In general k turns round a face appear first in D^(4k), with the weight 4·(−1)^k, whatever the neighbours and the first corners are.
3. **Why the action stops at D⁴ is not derived.** The action in the book has D² only, and light is not in it. The argument with the step of a heat kernel needs dimension four. The book takes that as a choice, and its own page on heat dimension gives zero for every fixed q > 1. What remains is a rule: *take the first power that sees light.* It picks D⁴ without a step and without a dimension, but it is a choice.
4. **Higher powers are not simply small corrections.** More turns fall away with the step. But from D⁶ on the result depends on which corner of a face is called the first. D⁴ does not.
5. **A touch of light costs ħ_q.** The proposal that ħ_q cancels needs a connection that is 1 at rest. The page gives 0 on the unit of the algebra, and no state at rest for a module.
6. **D⁴ does not give the constant 2/(3π).** In the book this constant counts harmonic directions on Bring's surface. They are flat, so H = 1 at every face, and D⁴ gives exactly zero for them. The weight of D⁴ is also free.

So D⁴ gives a clean meaning to "one turn", and no number for α.

## 3. What the book has

- `prop:qou-canonical-action`: the trace part is tr 𝒟_∇², linear in the curvature. The page says that a term quadratic in the curvature does not occur there, and that the first one is q⁻⁴ tr(X⁴) in tr 𝒟_∇⁴. That power is not in the action. According to `2027-01-02-quartic-canonical-action-proposal.md`, section 13, the owner kept it so on 2027-01-02 (Option 2). That note says the decision is in `owner-rulings.md`; I did not find the row there.
- `q-laplacian-heat-dimension`: for its operator the heat trace has dimension 4 at q = 1 and 0 at every fixed q > 1. The number of modes grows with degree 4 in the logarithm. The page says that which of these gives the dimension of the gauge field is not decided, and remains a choice.
- Named choice N64: a space of dimension four is assumed for the long-wavelength action.
- `curved-hodge-dirac-square`: the Hodge–Dirac operator D = d + d′ of cells. Everything below is about this one. **No page identifies it with 𝒟_∇.**

## 4. One turn for each face

D acts on corners, edges and faces together. The steps along edges carry phases. The face map carries the transport from the first corner of the face, and d′ has the inverse phases.

**Proved in Lean** (`QOU.Electromagnetism.OneTurnPerFace`), over every commutative ring. The trace of a power is written as the sum over the closed walks on the cells:

- `face_map`: round a face with any number p of corners, d² is (H − 1) times the value at the first corner. The sum telescopes, and so p drops out.
- `trace_dirac_square`: tr D² has no phase.
- `trace_rest`: if two different cells share at most one cell below them, tr((d d′)²) has no phase.
- `trace_dirac_four`: under the same condition, tr D⁴ = 4 Σ (2 − H − 1/H) + a number without phases.

The condition means that two corners are joined by at most one edge and two faces share at most one edge. It holds for the cells of Bring's surface used here: 24 pentagons (30 corners, 60 edges), its dual with 30 squares, and 12 pentagons (12 corners, 30 edges). With random phases in a prime field the script finds the formula there exactly.

**All powers, by hand.** Draw corners, edges and faces as points, and join an edge to its corners and to its faces. A term in tr D^n is a closed walk of n steps in this drawing. Round the face f the drawing is flat: one small square (f, edge, corner, edge) for each corner. The turn H sits in the square at the first corner.

- A walk with H^k winds k times round that square. Cut it into simple loops. Each of them winds at most once, and none is shorter than 4. So **n ≥ 4k**.
- At n = 4k every loop must be that square itself, because under the condition it is the only loop of length 4 round it. The walk is the square run through k times. It can begin at 4 places, and the square has the sign −1. So the weight is **4·(−1)^k**.
- This is for a piece of the surface that can be laid flat. On a closed surface the product of all H is 1, so the powers of one H are not separate there.

The script confirms this up to D¹² for one cell of 3, 4, 5 and 6 corners, and for three pieces with neighbours:

| | D² | D⁴ | D⁶ | D⁸ | D¹² |
|---|---|---|---|---|---|
| H, one pentagon | 0 | −4 | −42 | −344 | −17664 |
| H, pentagon with a neighbour | 0 | −4 | −42 | −352 | −20160 |
| H, one triangle | 0 | −4 | −36 | −232 | −7080 |
| H², all | 0 | 0 | 0 | 4 | differs |
| H³, all | 0 | 0 | 0 | 0 | −4 |

So the weight is free of the surroundings *at the first appearance* of each number of turns. This is not special to D⁴. D⁸ has it for two turns.

**Two conditions inside the 4.**

- *The weight of the cells.* If d′ is taken with weights w for corners, edges and faces, the 4 becomes 4·w(face)/w(corner), by hand. With all weights 1 it is 4.
- *No signs.* If corners and faces count + and edges −, **every** power has trace zero (`signed_trace_zero`). Light then disappears from D⁴ as well. Half of the 4 comes from the edges, half from corners and faces. So the trace must be the one without the sign of the degree.

## 5. What is the pair?

The manager's reading was: H + 1/H is a letter and its opposite, one pair, and 2 − H − 1/H is a product of two defects. The product is right as algebra: (H − 1)(1/H − 1) = 2 − H − 1/H. But the reading does not pass rule P5:

- H and 1/H are **two terms of a sum**, and not two partners in one term. Each is a whole closed line: the line once round, and the same line run the other way.
- One closed line is already a pair. Cut it at two times: on one side a charge goes up, on the other side it comes down, and that is the opposite charge going up. This is the usual reading of a loop, and it is the book's cup and cap.
- So D⁴ has one pair, going round once, in both directions. D⁸ has H²: still **one** pair, going round twice.

*And two pairs?* They come from a product of two traces. Such a product is not in an action that is one trace. It comes when the action is put into the exponent: exp(−S) contains all powers of S, and so **any number of pairs**. So "exactly one" is true of the action, or of one connected piece. It is not true of the vacuum.

This is known in physics: the sum over all closed lines is the exponential of the sum over one closed line. I use it as general knowledge.

## 6. Letters with charges

A letter of charge Q carries H^Q. Take V (charges −1 and 0) and the opposite of W (r letters of charge 1/r), and write t² for the turn of charge 1/r. Then, exactly (`charge_pairs`):

Σ (H^Q + H^−Q − 2) = (t − 1/t)² · (r + [r]²), with [r] = t^(r−1) + … + t^(1−r).

- For r = 3, with s = t²: (s + 1/s − 2)(3 + (s + 1 + 1/s)²). This is the manager's formula.
- For a small turn θ this is −θ² Σ Q², with Σ Q² = 1 + 1/r, so 4/3 for r = 3.
- The linear part is zero **for all charges**, because both directions are in the sum. It does not need Σ Q = 0. That is needed only if one direction is kept.

## 7. Why stop at D⁴?

**(a) The book's action does not reach D⁴.** It stops at D² and does not contain light's own term.

**(b) The step.** On finitely many cells, tr exp(−tD²) = Σ (−t)^m/m! · tr D^(2m). So D⁴ has the weight t²/2. It depends on the step, and so does every power but the zeroth. In a smooth space of dimension n there is one more factor t^(−n/2). Then D^(2m) has the weight t^(m − n/2), and it is free of the step exactly if 2m = n. This gives D⁴ for n = 4, **and only then**. But:

- n = 4 is put in. In the book it is N64, a choice. The page on heat dimension gives 4 at q = 1 only. At fixed q > 1 it gives 0, and then the term free of the step is the zeroth power, which does not see light.
- On a surface, such as Bring's, n = 2. The term free of the step is then the one of D². It is −1/3 of the Euler number, and the Euler number itself if the sign of the degree is taken (independent reader). In both cases it is not light.
- Also for n = 4 the other powers are there. Only their weights depend on t. "Free of the step" picks out D⁴ but does not remove the others.
- No page says that the action is a sum over steps.

**(c) The first power that sees light.** By section 4 this is D⁴, for all cells, without a step and without a dimension. It gives one turn, with a weight that does not depend on the surroundings. It would fit "least action" in the loose sense of "least that is needed". But it is a **rule about the action**, and not a consequence of it. The same rule asked for two turns gives D⁸.

So rule P4 is not met by a page. It is met by (c) only as a new rule.

## 8. The constant 2/(3π)

Is "one pair for each face" the one extra term in 1/α = q[9][10] + 2/(3π) + …? **No**, for three reasons.

1. **The place is wrong.** In tr D⁴ the strength of light is the *number in front* of Σ (2 − H − 1/H). The faces are where the field is, and their number adds nothing to 1/α. With an action f·tr D⁴, and (1/e²)(1 − cos θ) for each face, small turns give 1/e² = 8 f Σ Q². So D⁴ gives one number for all faces, and it is the free weight f.
2. **The harmonic directions are not seen.** In the book 2/(3π) is b₁/area, the number 8 of harmonic directions of Bring's surface over its area 12π. In a harmonic direction every face has H = 1, and D⁴ gives zero (`flat_not_seen`). The powers of D see them first when a walk can go round a handle. The script finds D⁸ for the cells {5,4} and {4,5}, and D⁶ for {5,5}. So it depends on the cells, and for {5,4} it is the same power at which two turns appear.
3. **No π.** Traces over finitely many cells are whole numbers times powers of H. A π can only come from an area, from a smooth limit or from α = e²/4π.

The same number 2/(3π) appears in physics in front of the logarithm for one pair of charge 1. The note on the quartic action (section 11) already records this and claims no link. Nothing here makes one.

## 9. The opponent

- *"You have answered a question about another operator."* Yes. 𝒟_∇ in End(A) has no faces. Its fourth power has the word XYXY, and no page reads it as a turn round a face.
- *"First power that sees light" is made for the answer.* The target, one pair, was known. The rule has no other use in the book so far.
- *"One pair in the action is no statement about the vacuum."* Yes, section 5. What an observer sees contains all numbers of pairs.
- *"The sign of the degree is natural for forms."* Yes. With it everything cancels. The trace without the sign is a choice that light needs.
- *"On which cells?"* The 4 does not depend on them. The smooth limit and the weight f do.
- *For the other side:* the law n ≥ 4k with the weight 4·(−1)^k holds for all cells under one plain condition. It uses no number of the Standard Model.

## 10. Choices

For "one turn, by D⁴": (1) the operator of cells in place of 𝒟_∇; (2) a power beyond D² is put into the action; (3) the first power that sees light, and no more; (4) the trace without the sign of the degree; (5) equal weights of the cells. **Five.**

To get a strength of light from it: (6) which letters go round, V and the opposite of W; (7) the weight f. **Seven**, and f is a free number. To get the constant 2/(3π) one would need (8) a link to the harmonic directions, and section 8 speaks against it.

"One pair" in the sense of one closed line needs none of these. It needs only that the action is one trace, and the book's action has this for its trace parts.

## 11. What would help

- A page that gives 𝒟_∇ faces, or that maps the operator of cells to it.
- A reason in the book for the first power that sees light. Or a page where the state is summed out, so that all powers come with fixed weights.
- A face map without a first corner: does D⁴ then still stand out?
- This would refute the law: a complex that satisfies the condition, where H² appears before D⁸.

## 12. Higher powers

Owner, relayed: "keep trying higher D^k... i thought had result trivial, but regardless would be higher order correction terms that fally away quickly, no?" The swarm manager asked for four points. Sections 12 and 13 were added after the rules of section 1, with no new rule.

**Trivial for pure gauge, yes. For flat light, not always.** If the phases come from a change of phase at the corners, no power sees them (`pure_gauge_not_seen`). If only H = 1 at every face, D⁴ sees nothing, but on Bring's surface D⁸ does (D⁶ for the cells {5,5}), because a line can go round a handle.

**The number of turns falls away quickly, if the step is small.** In tr exp(−tD²), k turns begin with the weight 4·(−1)^k·t^(2k)/(2k)!. Two turns against one is −t²/12, for every cell and every neighbourhood. In the sum over lengths, −log det(1 − uD) = Σ u^n tr D^n/n, k turns begin with (−1)^k u^(4k)/k. These first terms together are −log(1 + u⁴H) − log(1 + u⁴/H).

**The strength of the one turn does not fall away by itself.** D⁶ against D⁴ is −3t for one triangle, −3.5t for one pentagon, −4t for a square in a grid. It is small only if t is small, and no page fixes t.

**From D⁶ on, the answer depends on a name.** The face map starts at a "first corner", and somebody must say which corner that is. On a square grid, for each face (script `first_corner_in_dirac_powers.py`):

| | the same corner for all faces | four first corners meet in one point |
|---|---|---|
| D⁴ | −4 (H + 1/H) | −4 (H + 1/H) |
| D⁶ | −48 (H + 1/H) | −60 (H + 1/H) and, on average for each face, +6 (HH′ + 1/(HH′)), for neighbours H, H′ |
| weight of θ² for long waves, D⁴ | 4 | 4 |
| weight of θ² for long waves, D⁶ | 48 | 60 − 6·4 = 36 |

So **D⁴ is the only power that sees light and does not depend on the first corner** in this test, which goes to D⁸. The reason: another first corner changes the row of the face by a phase, which does no harm, *and* by H on the edges that are passed over, which does (independent reader). D⁶ and D⁸ do. For D⁴ this is proved: the formula contains only H. This is a better reason to stop at D⁴ than those of section 7. It says: *light may enter only through what does not depend on the naming of the corners.* It is still a rule, and with a face map that treats all corners alike it might not select D⁴.

**Long waves.** The guess was that the part of D⁶ that depends on the neighbours goes like (cell/wave length)². This is **refuted as stated**, and half of it is right. With (θ + θ′)² = 2θ² + 2θ′² − (θ − θ′)², the pairs give a part with differences, and this part falls like (cell/wave length)². But they also change the weight of θ² itself, from 60 to 36, and that does not fall.

**N64.** It assumes dimension four and that the gauge, fermion and Hodge actions appear at second order in the fields, with errors (a/L)². So it assumes that light has its term. It does not name D, D⁴ or a step, and so it does not join the two operators. Its couplings lie in the vacuum ring. That limits the weight and does not fix it.

## 13. ħ_q for each touch of light

Owner, relayed: "keep pushing on the step size, ħ_q per touch of light".

The book's operator is 𝒟 = q⁻¹N + ħ_q P, with ħ_q = 1 − q⁻¹. On a module, light enters by right multiplication with ι(a), and item 4 of `module-connection-twist` gives the factor ħ_q for each touch. The manager proposed: sum the closed lines over all lengths, −log det(1 − 𝒟). Then between two touches the line waits, and if N = 1 at rest, the waiting gives 1/ħ_q. So ħ_q would cancel, and two touches would weigh exactly 1/2.

**The algebra is right, the premise is not on the page.** (`touch_weight`)

- For N = 1: 1 − 𝒟 = ħ_q·(1 − touch). ħ_q comes out in front.
- For N = 0: 1 − 𝒟 = 1 − ħ_q·touch. Each touch costs the full ħ_q, and j touches weigh ħ_q^j/j.

Which one is "at rest"? `module-connection-twist`, item 1, says that the connection is **zero** on the unit. Then P is zero on it too. N is a "representative" of the connection, and a representative that keeps this has N = 0 at rest. The page gives no other rule for N. N = 1 at rest would be a new choice, against the meaning of a connection. **So the cancellation fails, and a touch costs ħ_q.**

*Limit (independent reader).* Item 1 is about the connection on the algebra A without light. Light needs a module (item 3), and a module has no unit of its own. For a general module the page names no state at rest at all. So the premise N = 1 is without support in every case, and N = 0 is the value only where the page gives one. On a module, N = 0 holds for a section that the connection without light sends to zero.

**(a) The sum over lengths is not on a page for 𝒟.** I searched Volumes 1 to 3 for log det. There are determinants of closed walks on graphs (`hashimoto-trace-walk-count`) and −½ log det of a Laplacian under hypotheses (`lichnerowicz-wkb-corollary`). The independent reader found two more: h·ln det(1 + xJ/q) in `mtower-ladder-log-det`, which *is* a sum over lengths, but of another operator, and a Laplacian in `alpha-em-categorical-trace`. None is for 𝒟. It would be a new choice.

**What the book's own action says.** It has tr 𝒟², and with light: tr 𝒟² + 2ħ_q t(𝒟r) + ħ_q² t(r²), where r is the touch (`trace_sq_module_twist`, on main). So in the book there are **at most two touches, with the weight ħ_q²**. This is one closed line with two touches, and there is no second term to sum. But it is a term in the potential itself and not in the turn H. It is not light's own term.

**(c) For the operator of cells.** The sum over lengths exists as a power series in u. At flat light nothing becomes infinite in det(1 − uD): a direction with D = 0 gives the factor 1. It becomes infinite only when 1/u is a value of D. For log det D itself the flat directions are a problem, as section 5(a) to (c) of the base note says. u is again a free number.

**(d) The logarithm.** With N = 1 − ck² for slow waves, the factor for two touches is δ²/(δ + ck²)², δ = q − 1. In four dimensions the sum over k gives (1/(16π²c²))·δ²·ln(1/δ) for small δ, by hand. So there is a logarithm of 1/ħ_q, but with ħ_q² in front. In n < 4 dimensions it is a power δ^(n/2). It also needs N = 1 at rest, which fails. So this is **not** the place where a logarithm with a pure number comes from.

## 14. Literature and limits

- In the repository: `2027-01-02-twisted-dirac-yang-mills-gap.md` (the 4, with conditions), `QOU.BraidsAndKnots.TwistedDiracPlaquette` (the law behind the 4, for any cyclic trace; proved again here for closed walks), `QOU.Electromagnetism.HolonomyInTraces` (one square, powers up to four), `2027-01-02-d4-weight-from-the-two-three-move.md`.
- General knowledge, not looked up here: the first closed turn of a lattice field appears at the fourth order in the steps; the heat kernel and the spectral action; closed lines and the exponential.
- By hand, not in Lean: the law n ≥ 4k and its weight; the weights of cells (one exact check on a triangle); the step argument; the long waves and the logarithm; the step from the sum in `face_map` to the entries of d².
- Scripts: `one_turn_in_dirac_powers.py` and `first_corner_in_dirac_powers.py` in `computations/probes/ribbon_genus_four`, whole numbers and a prime field. The full Lean library was not built.
