# Result: no per-tetrahedron constant at order ħ⁰ on M_{Vⁿ} (negative)

The run follows PREREGISTRATION.md, which was committed before the run (15d743279). Script `probe.py`, data `result.json`.

- Gate passed: m004 gives |τ|² = 3/4.
- |τ(M_{Vⁿ})|², all with regular triangulations of 4n tetrahedra:

  | n | tetrahedra | cusps | abs(τ)² |
  |---|---|---|---|
  | 1 | 4 | 2 | 3 |
  | 2 | 8 | 2 | 588 = 3·14² |
  | 3 | 12 | 4 | 34992 = 3·108² |
  | 4 | 16 | 2 | 1470000 = 3·700² |

- **T1 fails.** The ratios are 196, 2916/49 and 30625/729, which are not equal. The 1-loop term is not extensive along the family, so on these manifolds no shape-free per-tetrahedron constant sits at order ħ⁰. T2 was not run, by the pass rule.

## Remarks (no conclusion drawn from them)

Every value has the form 3·k², with k = 1, 14, 108, 700. That shape suggests a global monodromy factor, of the det(φⁿ − 1) kind, rather than a local one. It is not followed up here. The cusp count is 4 at n = 3 and 2 otherwise, as noted before the run; that does not change the verdict.

Reading R2 (12 = one vacuum per tetrahedron) therefore gets no support from the ħ⁰ term. The only extensive term on record is the volume at order ħ⁻¹, which is already used in the pole term. R2 stays a named hypothesis with no instance.
