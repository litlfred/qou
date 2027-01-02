# The twisted Dirac operator under the 2-3 move

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Asked by swarm manager #2, after the owner: "teisted dirac is what we use for non-anelian stokes on
tetrahedra too".

**Honest ordering note.** The rule below was written into the probe's docstring before its first run,
but it was not committed on its own before computing, as the other notes were. It is recorded here as
written then, unchanged.

## 1. Rule

- Complexes. The corners are 0, 1, 2 (the shared triangle) and 3, 4 (the tips).
  - Two tetrahedra {0123}, {0124}: 9 edges, 7 faces, 2 cells.
  - Three tetrahedra {0134}, {0234}, {1234}: 10 edges (adding edge 34), 9 faces, 3 cells.
  - The boundary sphere (6 faces) is the same for both.
- Operator. Edges carry U(1) transport, and faces follow `twisted-plaquette-curvature`: the face is
  based at its smallest corner.
- **Missing rule, supplied by me.** The book fixes a base only for faces. I base each cell at its
  smallest corner and transport each face of the cell to that base along the direct edge, which exists
  inside a simplex.
- Reported quantities:
  - W = ½ log det′ D²;
  - tr D⁴;
  - the Ray–Singer combination T = ½ Σ_k (−1)^(k+1) k log det′ Δ_k, where Δ_k is the degree-k block of D².
- Backgrounds:
  - (a) flat on all 10 edges (pure gauge);
  - (b) flat on the 9 old edges, with a turn φ on the new edge 34; then all three faces around 34
    carry the same turn φ;
  - (c) generic phases on the 9 old edges.

## 2. Results

Probe: `computations/probes/twisted_dirac_two_three_move_probe.py`, mpmath dps 40.

1. **W is not invariant, even at a flat connection.** With cells, ΔW = 3.42960 at φ = 0. Without
   cells, ΔW = 2.22562. In background (b), ΔW depends on φ: 3.4296, 3.3398, 3.0739, 2.1021 and 1.2119 at
   φ = 0.001, 1/2, 1, 2 and π. tr D⁴ goes from 422 to 566 at flat, and it also moves with φ. So W and
   tr D⁴ count cells; they are not invariants of the 2-3 move.
2. **T is invariant under the 2-3 move at a flat connection, exactly.** Both complexes give
   T = 0.80471895621705 = ½ log 5. The difference is below 10⁻³⁹. This is what torsion does, and it does
   not depend on the cell rule, because a flat connection transports the same way along every path.
3. **With a turn φ on the new edge, T changes, by a function of φ alone.** In background (b) the
   change is the same for two different gauges (seeds 7 and 11, agreeing to every printed digit):

   | φ | ΔT | ΔT/(2 − 2cos φ) |
   |---|---|---|
   | 0.001 | 1.8000e−7 | 0.18000001 |
   | 1/2 | 0.0448784 | 0.183301 |
   | 1 | 0.177600 | 0.193170 |
   | 2 | 0.650294 | 0.229600 |
   | π | 1.046323 | 0.261581 |

   So ΔT starts as 0.18·(2 − 2cos φ) ≈ 0.18 φ², a Wilson-type term in the turn around the new edge, and
   is not exactly of that form at larger φ.
4. **That function depends on the missing cell rule.** Relabelling the corners as v → 4 − v changes
   which corner each cell and face is based at. With the same turn, it gives ΔT = 5.1e−7 at φ = 0.001
   (leading coefficient about 0.51 rather than 0.18), 0.5210 at φ = 1 and 2.2308 at φ = 2. The flat
   invariance of item 2 survives the relabelling; the φ-dependence does not.
5. Background (c), generic phases on the old edges: W and tr D⁴ change by amounts that depend on all
   the face turns. I did not separate a part that depends only on the turn around 34.

## 3. Answers to the questions

- **(1) Is it invariant?** log det′ D² (W) is not invariant, not even at flat, and neither is tr D⁴.
  The torsion combination T is invariant at flat (½ log 5 on both sides), so the tenth edge carries no
  weight there, as in the state sum of PR #22828.
- **(2) Does it see only the turn around the new edge?** For T, in a background flat on the old edges,
  yes: ΔT is a function of φ alone, gauge invariant, and vanishes at φ = 0. But its form depends on
  the cell base rule, which the book does not fix. So it is not yet a process of the book. For W the
  change is dominated by counting cells.
- **(3) General d, e.** Not done.
- Rule dependence: the invariance at flat does not depend on the rule. The function of the turn does.

## 4. What this means for the picture

The twisted Dirac operator alone gives an invariant of the 2-3 move only through the torsion
combination, and only at a flat connection. A turn around the new edge is seen, but the weight depends
on a transport rule for solid cells that the book does not give. A rule for cells is the missing input.
With it fixed, (2) would become a definite function of φ.
