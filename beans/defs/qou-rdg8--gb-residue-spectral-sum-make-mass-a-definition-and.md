---
# qou-rdg8
$schema: bean/1.0.0
title: 'gb-residue-spectral-sum: make mass a definition and the spectral decomposition a lemma (3-block change)'
status: completed
type: task
priority: normal
created_at: 2026-09-04T23:34:22Z
updated_at: 2026-12-22T16:04:25Z
parent: qou-v2om
---

Scoped out of `qou-tmmt` on 2026-09-04 (PR #6681), deliberately.

## The defect

`class GBResidueSpectralSum` carries `mass : R` as a **free field** and
`spectral_decomposition : mass = |descended| + ∑ ℓ, residue ℓ` as its only Prop
field. The class's own docstring states the consequence: *"any tuple inhabits
the class: choose the six data fields freely, set `mass := |descended| + ∑
residue ℓ`, and discharge this by `rfl`. So it fixes one field relative to the
others rather than constraining anything outside the class."*

That Prop field IS `prop:gb-residue-spectral-sum`, the block's own claim, and it
is satisfied by construction. It is a §3b-cond item-5 defect one level up from
the usual one — the projection is not in a theorem body (both consuming theorems
genuinely derive), so no body-shape detector can see it.

## The fix

- `mass` becomes `def spectralMass (S) : R := |S.descended| + ∑ ℓ, S.residue ℓ`.
- `spectral_decomposition` becomes a proved lemma (`rfl`), which is honest:
  it *is* true by construction, and saying so removes an axiom rather than
  dressing one up.
- The conjectural content then has to move to what the docstring says is
  genuinely unencoded: that `residue ℓ` is the cyclotomic projection of
  `Φ_q · gradedTrace ℓ`, and that `gradedTrace` is `tr_M` descended along
  `J^ℓ/J^{ℓ+1}`. Both need the Habiro-ring / GS-filtration infrastructure the
  module header defers, so the honest interim is a class field relating
  `residue` to `gradedTrace` at all — today nothing does, and the docstring
  says so.

## Why it is a three-block change, not a one-file one

Three siblings reference the class's fields by `lean.ref`:

- `gs-spectral-decomposition-existence.ts` → `qou:QOU.BraidKnot.GBResidueSpectralSum.spectral_decomposition`
  (it exists *only* to point at that field);
- `habiro-residue-sum-equivalence.lean` references `GBResidueSpectralSum.mass`;
- `gs-spectral-sum-finite.ts` → `qou:QOU.BraidKnot.spectral_sum_finite`.

There is also a **library twin**,
`folio/quantum-observable-universe/lean/QOU/BraidKnot/GBResidueSpectralSum.lean`,
which defines the same class and a `spectral_sum_finite` **of a different
statement** under the same name in the same namespace. It is imported by
`QOU.BraidKnot`, so changing it needs an olean rebuild (`lean -o`, never
`lake build` — the restore carries `RESTORED-NO-TRACES`).

**Decide the sibling-vs-library duplication first.** Two definitions of one
class, drifting (the sibling had `ℝ` hardcoded where the library is generic;
that direction was already corrected once), is the actual root problem here, and
fixing `mass` in only one of them would widen the drift rather than close it.

## Parented 2026-11-15 (owner-approved bean triage)

Parent `(none)` → `qou-v2om`. The old parent was missing or absent, so the bean had no epic; this attaches it to the subtree its subject belongs to. No other field changed.

## Progress Update (Round 66 — PR #8274)
- **Status**: `in-progress` (per active rule: no unilateral `qou` bean closures).
- **PR**: [`litlfred/qou#8274`](https://github.com/litlfred/qou/pull/8274) (branch `feat/round66-young-alien-lp-dt-spectral-43c1`, Commit 1 `efa6ab9e44128d259563d9e6208d6ab9d32edd74`, Commit 2 / Head `5423d4a1b0e6c19be96012412c48bd64329fdf2c`).
- **Lean 4 Artifact**: `folio/quantum-observable-universe/lean/QOU/BraidKnot/GBResidueSpectralSum.lean (`mass_sub_abs_descended_eq_sum_residue`)` (0 sorry, 0 findings across all 6 static vacuity audits).
- **80-dps Witness**: `computations/probes/young_kernel_alien_lp_dt_spectral_probe.py` (`scriptHash: 68202cff458f`) + `test/results/witnesses/young-kernel-alien-lp-dt-spectral.witness.json` (`allPassed: true`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



2026-12-20 (drum thread): fix done on branch claude/qou-rdg8-spectral-mass (f8c1329d3c4): spectralMass def, spectral_decomposition proved by rfl, mass abbrev kept; cone 404/404, ratchet and KG clean. Residue<->gradedTrace field not added (owner). PR awaits owner card.



2026-12-20: PR #16115 (issue #16114) opened, handed to the merge steward.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:04:25Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Done. PR #16115 merged 2026-12-20T12:25Z. `spectralMass` is a def, `spectral_decomposition` is a theorem proved by rfl, and both copies of the class (library file and block sibling) agree. Not covered, and it needs an owner decision: a law relating `residue` to `gradedTrace` (the class docstrings state that gap).
