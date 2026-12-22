# N28: the central metric is the braided q-determinant of condition 5 (2026-12-20)

Owner card tap 21:04Z 2026-12-20, verbatim "Lean + one clause in N28".

## Literature
- Heckenberger and Schmüdgen, q-alg/9512001 (Comm. Math. Phys. 185, 1997), Lemma `l-invmetrika`:
  the two-parameter family `α A + β B` of invariant metrics on `Γ₁(u)`.
- Bimodule condition `β = −q_HS⁴ α`: `QOU.PreTranscription.T2BimoduleMetricRatio`
  (audit 2026-12-18-n28-n44-sibling-narrowing.md).
- Braided linear algebra (Majid's braided matrices): determinants built from a
  q-antisymmetric form via one braid crossing. The test below asks which crossing gives HS's
  central metric.
- Repo grep over folio/ and docs/ (`braided determinant`, `q-determinant` with `metric`, `N28`): no earlier result that
  identifies the HS central metric with a determinant of the volume form.

## Preregistered test
Preregistration, amendment and both runs:
`/mnt/project-files/n-table-2026-12-20/n28-braided/` (PREREG.md, braided_probe_v1/v2 and their
outputs). Exact over `ℚ(q)`; no measured values.

**Convention lock.** Of eight natural dictionaries between HS's `η_ij` and `V*⊗V` / `V⊗V*`, exactly
one makes both A and B invariant: `η_ij ↔ e^i ⊗ e_j ∈ V* ⊗ V` with weight `q^{−2(j+1)}`, so HS's
`q` is `q⁻¹` here. It was fixed by invariance before the candidate was computed (Amendment 1).

**Result.**

| Crossing on the middle strands | α | β | β/α | central |
|---|---|---|---|---|
| `c⁻¹` | `−q³` | `q⁻¹` | `−q⁻⁴ = −q_HS⁴` | yes (the bimodule ratio) |
| `c` | `−q³` | `q` | `−q⁻² = −q_HS²` | no |

At `q = 1` both give `−1`, the polarised `−2 det`.

## Lean
`QOU/PreTranscription/T2BraidedMetricDeterminant.lean`, ring-first over a commutative ring with
`p` for `q⁻¹` through `q p = 1`: `braidedDet_inv_eq`, `braidedDet_eq`, `braided_ratios`. No sorry,
no new axioms, no Matrix type.

## What changes in the N table
One clause in the N28 row: the central metric has an axiom-level origin (condition 5 plus one
crossing). Which crossing is still a binary choice. Reading it as the deck bit of N32 is plausible
but not shown. The soldering of `R_∫`'s curvature onto HS's Levi-Civita connection, which is what
N28 chooses, is unchanged. The count stays at 14.
