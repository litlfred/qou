---
name: dispersion-per-braid-operation
description: 2026-12-03 q-Askey dispersion audit; PR #11039 merged (table + Lean BraidDispersion, BraneTowerResolvent); brane-tower bound fails at mode 2
metadata:
  type: project
  modified: 2026-12-03T17:08:55.610Z
---
Thread "dispersion audit" (2026-12-03), files in /mnt/project-files/dispersion-audit/.
- PR #11039 merged (rebase, 4892ac3287c): tbl:braid-operation-dispersion-table-data (braids-and-knots), Spectrum column on braid-group-n-strand table, Lean QOU/BraidsAndKnots/BraidDispersion.lean and QOU/Observations/BraneTowerResolvent.lean, all sorry-free.
- Findings: mtower q-6j correct (independent U_q(sl2) check to 5.7e-41); q-Casimir tridiagonal (Leonard pair), letter not. Coulomb q0^-2 forced only if bond = sigma^2, conductance = eigenvalue, sigma=q channel (scope a; no c).
- Brane tower (prop:brane-tower-q-laplacian-decay): boxed bound fails at mode k=2; all-plus tower diverges at k=9. The q-heat sign gives alternating/resolvent form x/(1+x), bounded. Tower=resolvent at s=hbar^-2 is an input. Owner chose 'Correct the block': PR #11046 merged (head 184cfc95c66): block restated in resolvent form, all-plus tower kept as labelled backup (owner: keep other tower as backup), mtower engine block cache (bit-identical, ~1.5x).

**Why:** avoid re-auditing. **How to apply:** cite before touching dispersion or brane-tower bounds.
