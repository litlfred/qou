---
name: lean-build-fix
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `lean-build-fix` skill: fix Lean
  compile errors and linter warnings one after another. Holds only qou's
  single-threaded overlay build, which replaces `lake build`, and its
  finishing checks.
allowed-tools: Read Write Edit Bash Grep Glob
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Lean Build Fix (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/lean-build-fix.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/lean-build-fix.md)
(`skill_fetch("lean-build-fix")`).
It has the MCP loop, the error and warning recipes and the order to work in.
This file holds only what is qou's; where the two differ on a qou rule, this
file wins. Read `content/` in the sci skill as `folio/`.

## The build command in qou

**Never run a bare `lake build`** ([`lean-build-hygiene`](lean-build-hygiene.md)):
at the root it builds nothing, or it evicts cached files. Where the sci skill's
fallback workflow says `lake build`, run this from the repository root:

```bash
export LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
       OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1

# One library file and what imports it, written to an isolated overlay
nice -n 15 bash scripts/lean-overlay-env.sh init
nice -n 15 bash scripts/lean-overlay-env.sh build HeckeTemperleyLieb/<Module>.lean   # or QOU/<Chapter>/<Module>.lean
nice -n 15 bash scripts/lean-overlay-env.sh check folio/quantum-observable-universe/<chapter>/<block>.lean

# The import cone of a target module, one worker
nice -n 15 bash scripts/lean-direct-cone.sh -j 1 HeckeTemperleyLieb.<Module>

# An open PR branch that still uses the old QOU/<OldSynonym>/ paths
nice -n 10 python3 scripts/apply-lean-reservoir-migration.py --fixup-branch
```

If the Mathlib cache returns 403, use qou's section
[Mathlib cache 403 fallback](lean-environment-setup.md#mathlib-cache-403-fallback-proven-workaround-2026-06-03)
before starting on the proofs: fixing without diagnostics cost about ten turns
of trial and error once, and the first three turns with them found four real
bugs (PR #1761).

## qou examples of the sci recipes

- **Ambiguous name.** `KnotTheory.vol_figure_eight` against
  `MassDerivation.vol_figure_eight`.
- **Spurious ℝ.** The rule is [`qou-lean-rules`](qou-lean-rules.md) §7c. The
  ℝ-evaluation goes in a separate file under `descartes-universe/` or
  `observations/`, through a `(R := ℝ)` instantiation.

## Before you finish

These replace "`lake build` passes" in the sci checklist.

- [ ] All `error:` lines of the overlay or cone output are resolved.
- [ ] All fixable warnings are too (`dupNamespace`, `unusedArguments`,
      `simpNF`, `docBlame`).
- [ ] `nice -n 15 python3 scripts/lean-best-practices-lint.py --diff` exits 0
      (`critical=0`, `BP001` to `BP009`).
- [ ] No `sorry` in Tier-A or Tier-B community modules. In QOU, no new
      `sorry` without a `-- Ref:` line and a handoff note naming the blocker.
- [ ] No `.olean` or `.trace` file is staged.
