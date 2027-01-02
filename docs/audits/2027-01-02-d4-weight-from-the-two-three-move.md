# Does invariance under the 2-3 move fix the weight of D⁴ against D²?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value, and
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
- tr D⁴ sees the turn through a Wilson term: 36(2 − 2cos φ) with cells, that is 12 for each of the three faces
  around the new edge.

## 3. Answer to W3

- **(ii) For every turn: no such weight exists, exactly.** ΔS = 24a + b(144 + 36(2 − 2cos φ)) vanishes for
  every φ only if b = 0, and then only if a = 0. Adding an a₀-type term Λ·tr 1 does not help: tr 1 does not
  depend on the turn either, so the turn-dependent part still forces b = 0. **So invariance under the 2-3 move
  with a turn on the new edge forbids a D⁴ term. It does not fix its weight; it sets it to zero.** Without b,
  the remaining condition 24a + Λ·Δ(tr 1) = 0, with Δ(tr 1) = 27 − 23 = 4, gives Λ = −6a with cells, and
  Λ = −16a/3 without cells (Δ(tr 1) = 3). So even the a₀ ratio depends on whether cells are counted.
- **(i) At the flat connection only: a ratio exists, but it is not a principle.** ΔS = 24a + 144b = 0 gives
  b/a = −1/6 with cells, and −16/104 = −2/13 without cells. The value depends on whether the cells are
  counted. Its sign is negative, which makes the quartic action unbounded below. And it fails as soon as any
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
- **Candidate 3, duality of the line at real q.** Not done here.

**Overall:** candidate 1 gives an exact no (the 2-3 move with a turn forces b = 0). Candidate 2 gives no
number (d = 3; marginal in d = 4). Candidate 3 is open.
