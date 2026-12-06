# G3: the Markov dual trace, y_λ(h − z) = y_{λ′}(z) (2026-12-06)

Scope (a). Closes claim 12 and settles claim 13 of
[2026-12-06-hecke-quantum-involution-semidirect-s3.md](2026-12-06-hecke-quantum-involution-semidirect-s3.md).

## Literature
The Ocneanu/Jones trace weights on Hecke algebras and their behaviour under the sign/mirror
involution (λ ↦ λ′) are standard (Ocneanu; Wenzl; Jones). The corpus formula is
`HeckeTemperleyLieb/OcneanuWeight.lean`. The statement below is a direct computation from it.

## Result (Lean, generic commutative ring, sorry-free)
`QOU.SchurWeyl.ocneanuWeight_dual`: if `q·h = q² − 1` then `y_μ(h − z) = y_{μ′}(z)` for every Young
diagram μ, via the cell-wise identity `q^{2i}(q²−1−q(h−z)) + q^{2j+1}(h−z) = q^{2j}(q²−1−qz) + q^{2i+1}z`
and `hookLength_transpose` (hook lengths are transpose-invariant on cells of μ).
`ocneanuWeight_dual_conventionD_eq_zero_of_three_columns` (generic ring, `z_D` given by `z_D(q²+1)=q³`): the dual trace at
`h − z_D` kills every μ with a third column. Axioms: propext, Classical.choice, Quot.sound.

## Answer to the singlet question (claim 13 was a guess; now settled, scope (a))
Under convention D the ordinary trace kills every shape with ≥3 rows; the θ-dual trace kills every
shape with ≥3 columns. The colour-singlet rectangle (A,A,A) has 3 rows and A columns, so it has weight
0 under **both** traces for A ≥ 3 (Lean for the dual part; the ordinary part is the existing
`ocneanuWeight_conventionD_eq_zero_of_three_rows`), and nonzero dual weight only for A ≤ 2
(exact probe at q=2, 3, 5/3). So the quantum involution does **not** supply the missing singlet
weight beyond A=2. This is a negative for that route only: other pairings are not excluded.

## Status
| Claim | Status |
|---|---|
| y_μ(h−z)=y_{μ′}(z), all μ | Lean |
| dual trace zero for ≥3 columns at z_D | Lean |
| (A,A,A) zero under both traces, A≥3 | Lean (composition of the two) |
| nonzero dual weight for A≤2; identity for all partitions n≤8 | exact probe `computations/probes/s3_g3_dual_trace/` |
| tr_z∘θ = tr_{h−z} as a statement about traces (not only weights) | not proved here; weights only |

Note: the probe was written after the Lean proof, not preregistered; the earlier prediction is
recorded as claim 13 of the first audit. Nothing wired.
