# Does invariance under the 2-3 move fix the weight of D⁴ against D²?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, one measured value (§6,
see the note there), and
nothing that derives q (owner ruling 2026-08-02).

Lead (swarm manager #2, after PR #22896): the duration of a meeting is free, and it is the same number as
the coefficient K of the photon's own term. The owner wants a principle that fixes that one number.
Candidate 1: the weight of tr D⁴ against tr D² from a condition the book already uses, here invariance under
the 2-3 move for the twisted operator.

## 1. Rules, fixed before computing

- **W1. Set-up.** The two- and three-tetrahedra complexes of `2027-01-02-two-three-move-twisted-dirac.md`,
  with the book's face rule and the cell rule stated there (cells based at the smallest corner). The old nine
  edges are flat (pure gauge). The new edge 34 carries a turn z = e^{iφ}, so all three faces around it turn
  by z. Computed exactly: sympy, entries Laurent polynomials in z with conj(z) = 1/z. No float.
- **W2. Functionals.** S = a·tr D² + b·tr D⁴ (+ Λ·(number of cells), the a₀-type term, tested with and
  without). "Invariant" means ΔS = S(three) − S(two) = 0.
- **W3. Question.** Is there a ratio b/a, one number, for which ΔS = 0 (i) at the flat connection, and (ii)
  for every turn z? Report the ratio if it exists, and an exact "none" if it does not.
- **W4. Scope.** Only the 2-3 move and only this complex; say what a second move (1-4) or another complex
  would need. No measured number.

## 2. Results (exact)

Script `scripts/d4_weight_two_three_check.py` (sympy, no float). With the cells included:

| | tr D² | tr D⁴ |
|---|---|---|
| two tetrahedra | 94 | 422 |
| three tetrahedra, turn z on edge 34 | 118 | 638 − 36(z + 1/z) |
| difference | **24** | **144 + 36(2 − z − 1/z) = 144 + 36(2 − 2cos φ)** |

Without cells: tr D² goes 78 → 94 (difference 16), and tr D⁴ goes 354 → 482 − 12(z + 1/z) (difference
104 + 12(2 − 2cos φ) at the flat value plus the turn).

- tr D² does not see the turn: its diagonal counts incidences only.
- tr D⁴ sees the turn through a Wilson term: 36(2 − 2cos φ) with cells, of which the three faces alone give 4 each
  (12 together) and the cells give the other 24. For general turns, tr D⁴ with cells is not a sum over single
  faces (checker: a fit by faces fails).

## 3. Answer to W3

- **(ii) For every turn: no such weight exists, exactly.** ΔS = 24a + b(144 + 36(2 − 2cos φ)) vanishes for
  every φ only if b = 0, and then only if a = 0. Adding an a₀-type term Λ·tr 1 does not help: tr 1 does not
  depend on the turn either, so the turn-dependent part still forces b = 0. **So invariance under the 2-3 move
  with a turn on the new edge forbids a D⁴ term. It does not fix its weight; it sets it to zero.** Without b,
  the remaining condition 24a + Λ·Δ(tr 1) = 0, with Δ(tr 1) = 27 − 23 = 4, gives Λ = −6a with cells, and
  Λ = −16a/3 without cells (Δ(tr 1) = 3). So even the a₀ ratio depends on whether cells are counted.
- **(i) At the flat connection only: a ratio exists only without the a₀ term, and it is not a principle.**
  With the term Λ·tr 1 allowed (as W2 says), the condition is 24a + 144b + 4Λ = 0, so b/a is not fixed even
  here. With Λ = 0, ΔS = 24a + 144b = 0 gives b/a = −1/6 with cells, and −16/104 = −2/13 without cells. The value depends on whether the cells are
  counted. Its sign is negative, the wrong sign for the light term. (On a finite complex with turns of absolute value 1
  everything is bounded, so "unbounded below" would be wrong; checker.) And it fails as soon as any
  face carries a turn.
- **Scope (W4).** Only the 2-3 move on this complex was computed. A second move (1-4), or another complex,
  would give another flat ratio, and a principle would need them all to agree. This was not tested: the turn
  argument already excludes b ≠ 0 for the 2-3 move alone.

So candidate 1 fails, with an exact "no": the book's topological invariance, applied to the twisted
operator's polynomial action, removes the photon's curvature term instead of fixing its coefficient. This
agrees with §2 of the 2-3 note, where only the torsion combination is invariant, and only at a flat
connection. No measured number is used, and nothing about q is derived.

## 4. Candidates 2 and 3, briefly (by hand, no computation)

- **Candidate 2, refinement.** The cells here are three-dimensional. For a Wilson term β Σ_f (2 − 2cos φ_f)
  on a lattice of spacing a in d dimensions, the continuum limit is of order β a^{4−d} ∫F². In d = 3 a fixed
  point under refinement needs β ∝ 1/a, which is a length, not a number. In d = 4 every β is a classical
  fixed point: the coupling is marginal, so refinement does not select a value. So refinement fixes no
  number on these cells, and in four dimensions it fixes none classically either. Any selection would have
  to come from the running, which is quantum and which the book does not define on cells.
- **Candidate 3, duality of the line at real q.** Treated in §6.

**Overall:** candidate 1 gives an exact no (the 2-3 move with a turn forces b = 0). Candidate 2 gives no
number (d = 3; marginal in d = 4). Candidate 3 is in §6.

## 5. The summed case (state sum), as asked by the swarm manager

In a state sum one sums over the turn of the new inner edge and asks for invariance for every turn of the
old edges. Weight e^{−S}, S = a·tr D² + b·tr D⁴.

- **Old edges flat.** From the table of §2, with cells,
  Z₃/Z₂ = e^{−24a}·(1/2π)∫ e^{−b(144 + 36(2 − 2cos φ))} dφ = e^{−24a − 216b}·I₀(72b), where I₀ is the modified
  Bessel function. Invariance at the flat old edges is the single equation 24a + 216b = ln I₀(72b).
- **Old edges turned: no invariance for b ≠ 0 (checker's proof, without cells).** Without cells every face
  contributes −4b(H + 1/H) to −S, where H is the face's turn. Give edge 01 the turn x and all other old edges
  the turn 0.
  - The six outer faces are on both sides and cancel.
  - The three inner faces of the three-tetrahedra side all carry the turn of edge 34, so that side does not
    depend on x.
  - The two-tetrahedra side keeps the face 012, which gives a factor e^{8b cos x}.
  So Z₃/Z₂ depends on x unless b = 0. With cells the checker has numbers only: Z₃/Z₂ changes with x for
  b = ±0.02 and ±0.1. **So the summed case is also a "no" for this action, not "one relation".** The flat
  equation above holds only at flat old edges.
- **General statement, with its conditions (held source and my step).** Barrett–Westbury, *Invariants of
  piecewise-linear 3-manifolds* (library `s0002-9947-96-01660-1`, page 1): a state sum on a triangulation
  that is invariant under the moves on triangulations defines an invariant of the piecewise-linear
  3-manifold. My step, with the conditions named by the checker: **a weight without lengths that is
  invariant under all moves gives no Coulomb force.** It needs invariance under all moves, not only 2-3;
  weights that contain no lengths; and charges kept in place by the moves. Weights that depend on lengths
  are not covered: a lattice form of Maxwell's action can be unchanged under re-gluing if K is multiplied by
  lengths and areas. It is about 3-cells; for four dimensions it is known only by analogy (the moves of
  4-simplices).

## 6. Candidate 3, electric–magnetic duality

- For compact U(1) in four dimensions, duality exchanges e and the monopole charge g, with Dirac's
  condition eg = 2πn (ħ = c = 1, Heaviside–Lorentz units). The self-dual point e = g at n = 1 gives e² = 2π,
  so **α = e²/(4π) = 1/2**. In Gaussian units (eg = n/2, α = e²) it is also 1/2, so the value does not
  depend on the unit convention. It is exact for the Villain form of the lattice action, and approximate
  for the Wilson form.
- It is a fixed number with no choice in it, and it does not vanish as q → 1. **One comparison, 1/2 against
  the measured 1/137, a factor of about 68.5 apart.** Rule W4 said no measured number. The swarm manager
  asked for this one comparison (message of 2027-01-02, after W4 was committed), and it is recorded here as a
  change of rule. So the self-dual point is not the
  electron's coupling.
- What this excludes is only one reading: "the vacuum sits at the self-dual point". It says nothing about a
  coupling away from that point. Nothing here involves q.

## 7. Closing table

| Principle | What it fixes | Why it does not give K |
|---|---|---|
| Invariance under the 2-3 move, fixed turns (§3) | b = 0 | It removes the curvature term instead of fixing it. |
| Invariance under the 2-3 move, flat connection only (§3) | b/a = −1/6 only if Λ = 0 (with cells) | Not fixed once Λ·tr 1 is allowed; depends on counting cells; wrong sign; fails at any turn. |
| Invariance under the 2-3 move, summed (§5) | b = 0 (turned old edges); one relation only at flat old edges | A weight without lengths invariant under all moves gives no Coulomb force. |
| Refinement fixed point (§4) | nothing in d = 3 (needs a length); any β in d = 4 (marginal) | Classical refinement selects no value. |
| Electric–magnetic duality, self-dual point (§6) | α = 1/2 | A fixed number, but not the electron's; it excludes only "vacuum at the self-dual point". |
| Meeting time of two charges (clock note) | 2kxy, with k given by the S1 clause | No page turns a meeting into a duration or an energy. |
| Tie of the L-connection to the meeting (clock note §5) | a Chern–Simons-type level | Linking phases only, no 1/r. |

**Plainly: after these, I know of no candidate principle in the book that derives K (the named choice N76 selects q[9][10] by assumption; that is a selection, not a derivation).** Two I can add, neither
on a page:
- (i) a renormalisation-group condition, which needs the quantum running, and the book defines none on
  cells;
- (ii) an anomaly or index condition tying K to the matter content. That has the trace-over-matter form of
  the coupling note, whose premise "strength = constant/B" was withdrawn.
Both would be new statements, not derivations from the pages.
