---
# qou-ghia
$schema: bean/1.0.0
title: "Fix LeanIndex .{u} universe suffix split, primed lean.ref quote regex, and lean-ref-check MathlibContrib indexing"
status: in-progress
type: bug
priority: high
parent: qou-5vkl
tags:
  - stabilization
  - result-completeness
  - tooling
targets:
  - "thm:formal-borel-divided-power-basis"
  - "conj:vacuum-epsilon"
  - "def:skew-poisson"
  - "prop:aether-parameter-unique"
created_at: 2026-12-30T02:05:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defect & Evidence (surfaced during S6 Wave-5 corpus-wide `lean.ref` resolver audit on `origin/main @ 6e5cfaac6633`; companion to `qou-f4ej`)

Cross-checking all `3,417` `lean.ref` declarations across `7,611` blocks in `folio/` against live `resolveCanonicalLean`, `scripts/result-completeness-ratchet.py` (`LeanIndex`), and `scripts/lean-ref-check.py` (`Index`) exposed three local script/platform regex bugs independent of `qou-f4ej`:

1. **`scripts/result-completeness-ratchet.py:145-147` (`LeanIndex`) breaks on universe-polymorphic `theorem foo.{u}` (`16` false-unresolved blocks):**
   - `DECL_RE` captures `foo.{u}` with `.{u}` attached, and `parts = d.split(".")` splits on the dot before `{u}`, indexing `parts[-1] == "{u}"` instead of `"foo"`.
   - Consequently `LeanIndex.resolves(ref)` returns `False` on **16 valid universe-polymorphic theorems** (out of all 23 `LeanIndex.resolves == False` blocks in the corpus!):
     `thm:formal-borel-divided-power-basis`, `prf:framing-spin-orbit-belt-scale`, `prop:framing-spin-orbit-belt-scale`, `prf:light-nuclei-v3-bond-deficit`, `prop:light-nuclei-v3-bond-deficit`, `prf:neutron-proton-isospin-two-row-em-bridge`, `prop:neutron-proton-isospin-two-row-em-bridge`, `prop:nine-strand-conditional-discharge`, `prf:seniority-alpha-preformation-and-qalpha-split`, `prop:seniority-alpha-preformation-and-qalpha-split`, `prf:tetrahedral-simplicial-network-saturation`, `rem:tetrahedral-electrical-stokes-binding-benchmark`, `prop:huygens-q-geodesic-caustic-and-belt-folding`, `thm:tetrahedron-plaquette-hinge-spectral-bridge`, `prop:electrical-network-constructive-strata`, plus 1 more sidecar `.{u}` theorem.
   - Fix: strip `\.\{[^}]*\}$` (or stop `DECL_RE` before `{`, matching `scripts/lean-ref-check.py:96,157`).

2. **Mismatched quote character class `["']([^"']+)["']` truncates primed Lean identifiers (`foo'`) in 5 TypeScript callers (`3` affected blocks):**
   - `cat-harness-tools/pipeline/qa-utils.ts:1058`, `cat-harness-tools/pipeline/qa-agent-entry.ts:169`, `cat-harness-tools/src/qa-agent-write.ts:170`, `scripts/check-wall-side.ts:77`, and `scripts/check-base-ring.ts:83` extract `lean.ref` via `ref:\s*["']([^"']+)["']`, which stops at an apostrophe/prime `'` inside double quotes `"..."`!
   - Affects 3 live blocks on `origin/main`:
     * `folio/quantum-observable-universe/appendix-surreals/vacuum-epsilon.ts:7` (`"qou:QOU.AppendixSurreals.VacuumEpsilon'"` -> truncated to nonexistent `VacuumEpsilon`, producing a 0-key `field_hash: {}` attestation!);
     * `folio/leitner2005-formal-groups/commutative-approximation/skew-poisson.ts:6` (`"leitner2005:Leitner2005.Thesis.IsStrictlyNoncommutative'"` -> truncated to unprimed `IsStrictlyNoncommutative`);
     * `folio/quantum-observable-universe/quantum-observable-universes/substrate-parameter-unique.ts:8` (`"qou:QOU.AetherParameterAlgebra.aether_parameter_unique'"` -> truncated to unprimed `aether_parameter_unique`).
   - Fix: match paired quotes with a backreference `(["'`])([^\n]*?)\1` (or `(?:"([^"]+)"|'([^']+)')`).

3. **`scripts/lean-ref-check.py:85-89,188-197` omits `MathlibContrib` and `"fothleitner2003"` (`458` false `missing` + `71` `external`):**
   - `PACKAGES` omits `"fothleitner2003": "folio/fothleitner2003-quaternionic-flags"` (present in `schemas/lean-packages.ts:53-57`), and `build_index()` does not walk `scripts/lib/mathlib_contrib_src.py` (`CONTRIB.modules(ROOT)`), causing 458 `MathlibContrib`-migrated block refs to report `missing`.

## Progress (`2026-12-30T02:28Z`, Ready PR `#21696` @ `9b220da7cd674d39161fa0f46749e62d59fa801b`)

- **Local `litlfred/qou` `scripts/` half completed and opened as Ready PR `#21696`** (`claude/ghia-fix-lean-ref-universe-prime-scripts-2026-12-30`, `Closes #21694`, `merge-guard` `9/9 PASS`, `16/16` strangler ratchets clean, `KG-UPDATE: PASS`):
  1. `scripts/result-completeness-ratchet.py`: strips trailing `.` on universe-polymorphic declarations (`theorem foo_package.{u}`) in `LeanIndex`, preserves primed `lean.ref` strings (`VacuumEpsilon'`, `IsStrictlyNoncommutative'`, `aether_parameter_unique'`) in `LEAN_REF_RE` (preserving single capturing group `1` for `proved-result-axiom-audit.py:291`), and passes `--selftest` (`--check`: `127 -> 127`, `0` new regressions).
  2. `scripts/lean-ref-check.py`: indexes `MathlibContrib` (`CONTRIB.modules(ROOT)`), registers `fothleitner2003` + `speculative-open-problems` + all 9 `qou` `[[lean_lib]]` root prefixes (incl. `ElectricalNetworks`), preserves primed `BLOCK_REF_RE`/`LABEL_RE`, and passes `--selftest`. Measured before -> after: indexed files `33,311 -> 37,755` (`214,814 -> 267,044` decls); `block` `decl` `2,728 -> 3,307` (`+579`), **`block` `missing` `436 -> 1` (`-435`)**; `glossary` `missing` `29 -> 9`; **`tag` `missing` `13 -> 0`**; **`doc` `missing` `1 -> 0`**.
  3. `scripts/check-wall-side.ts` & `scripts/check-base-ring.ts`: `extractManifestLeanRef` inside `lean: { ... }` with paired quote backreference + `--selftest`.
- **Remaining upstream platform half (`litlfred/cat-harness` / `cat-harness-tools`):** `cat-harness-tools/pipeline/qa-utils.ts:1058`, `cat-harness-tools/pipeline/qa-agent-entry.ts:169`, and `cat-harness-tools/src/qa-agent-write.ts:170` paired-quote `lean.ref` regex fix.

## Done when
- [ ] `scripts/result-completeness-ratchet.py` strips `.{...}` universe parameters before `d.split(".")`, resolving all 16 `.{u}` theorems cleanly.
- [ ] All 5 `ref:` extraction sites (`scripts/check-wall-side.ts`, `scripts/check-base-ring.ts`, and `cat-harness-tools` `qa-utils.ts` / `qa-agent-entry.ts` / `qa-agent-write.ts`) preserve primed Lean names (`VacuumEpsilon'`, `IsStrictlyNoncommutative'`, `aether_parameter_unique'`), with a regression test.
- [ ] `scripts/lean-ref-check.py` indexes `"fothleitner2003"` and `CONTRIB.modules(ROOT)`.

## Progress Reconciliation (`2026-12-30T17:35Z`)
- Reconciliation (`2026-12-30T17:35Z` on `origin/main @ 50ff25cfb8c`): Local `litlfred/qou` half **landed** via PR `#21696` (`8b6f68b6e78`: `.{u}` universe-param indexing in `result-completeness-ratchet.py`, `MathlibContrib` + `fothleitner2003` indexing in `lean-ref-check.py` [`block missing 436 -> 1`], and paired-quote `lean.ref` extraction in `check-wall-side.ts` / `check-base-ring.ts`). **Still open:** upstream `litlfred/cat-harness-tools` paired-quote regex in `qa-utils.ts:1058`, `qa-agent-entry.ts:169`, `qa-agent-write.ts:170`.

## 2026-12-31 15:29Z — Status Update
Repo half landed in PR `#21696` (`8b6f68b6e7`); upstream `cat-harness-tools` half is now open in `litlfred/cat-harness-tools#2780`.
