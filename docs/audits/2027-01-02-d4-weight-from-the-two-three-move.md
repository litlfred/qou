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
