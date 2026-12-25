---
# qou-wh4o
$schema: bean/1.0.0
title: Restate SU(2) over Module.End to drain the last 3 per-theorem units of qou-dr17
status: completed
type: task
created_at: 2026-12-24T08:05:56Z
updated_at: 2026-12-25T16:40:00Z
parent: qou-tnz0
---

Follow-up of qou-dr17 (https://github.com/litlfred/qou/issues/17974). QOU/Transcendental/Representations/SU2Group.lean (mem_specialUnitaryGroup_fin_two counted archimedean via-definition), SU2Group/SpinRepIrreducible.lean and SU2Group/Sym2Adjoint.lean each carry 1 unit: algebraic statements about Matrix.specialUnitaryGroup (Fin 2) ℂ. Moving them to Core or MathlibExt as they stand crosses matrix-use (Matrix type, !![ literal), base-ring ([Field K]) and pre-transcription (stage T4). Way: define SU(2) as the unitary endomorphisms of determinant 1 of a 2-dimensional space with a sesquilinear form, over a commutative ring with an involution, keep the matrix literals in one thin concrete file, and move spinRep_irreducible and sym2_adjoint behind it. Done when: transcendental-per-theorem-audit.py --check lists none of these three files, and strangler-ratchet-diff.py is clean.

## 2026-12-25 progress
Done on branch claude/su2-module-end-2026-12-25 (632931a688): the three files are drained, and all 15 ratchets are clean against main. A PR awaits the owner's tap.
