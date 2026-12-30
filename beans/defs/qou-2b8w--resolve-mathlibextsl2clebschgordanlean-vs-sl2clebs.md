---
# qou-2b8w
$schema: bean/1.0.0
title: Resolve MathlibExt/SL2ClebschGordan.lean vs Sl2ClebschGordan.lean git-index case collision (macOS APFS / Windows + prop:sym2-adjoint-traceless-spin-two)
status: completed
type: bug
priority: high
created_at: 2026-12-30T01:02:06Z
updated_at: 2026-12-30T17:35:00Z
parent: qou-5vkl
---

## Defect & Evidence (`origin/main @ 5927ad3d795`)

Two distinct Lean modules differing only in letter case are tracked simultaneously in the git index under `folio/quantum-observable-universe/lean/MathlibExt/`:

1. `100644 blob 0583e2b07c867230769cea7117e65bc0fd8aad76` — `folio/quantum-observable-universe/lean/MathlibExt/SL2ClebschGordan.lean` (`270` lines, `namespace SL2`): proves group-level `SL2.clebsch_gordan` (line 41), `SL2.sym2_adjoint_iso` (line 95), `SL2.eq_bot_or_top_of_unitary_stable` (line 213), and `SL2.unitary_sym2_adjoint` (line 247).
2. `100644 blob cdb410ed5179ea917cb2dfbbd77d938e7531403e` — `folio/quantum-observable-universe/lean/MathlibExt/Sl2ClebschGordan.lean` (Lie-algebra `Sl2Mod` Clebsch-Gordan).

### Concrete Blast Radius
- **macOS APFS & Windows checkouts:** Case-insensitive filesystems materialize only one file (`Sl2ClebschGordan.lean`), overwriting `SL2ClebschGordan.lean` on checkout and leaving a perpetual dirty `M folio/quantum-observable-universe/lean/MathlibExt/SL2ClebschGordan.lean` across every macOS worktree.
- **`result-completeness-ratchet.py --check` structural failure:** `folio/quantum-observable-universe/knots-particles-confinement/sym2-adjoint-traceless-spin-two.ts:15` sets `lean.ref: "qou:SL2.unitary_sym2_adjoint"`, which fails `LeanIndex.resolves` on macOS (`NEW ... structural:lean-unresolved,cites-but-no-provedIn`) because `SL2.unitary_sym2_adjoint` only exists in the overwritten git blob `0583e2b07c867230769cea7117e65bc0fd8aad76`.

### Complete Importer & Reference Inventory (`git grep` at `5927ad3d795`)
- **Importers of `MathlibExt.SL2ClebschGordan` (group-level `namespace SL2`):**
  - `folio/quantum-observable-universe/lean/MathlibExt/SL2UnitaryIrreducible.lean:2`
  - `folio/quantum-observable-universe/lean/QOU.lean:1883`
  - `folio/quantum-observable-universe/lean/QOU/Transcendental/Representations/SU2Irreducibles/Defs.lean:1`
- **Docstring / content references to `MathlibExt.SL2ClebschGordan` / `SL2.unitary_sym2_adjoint`:**
  - `folio/quantum-observable-universe/knots-particles-confinement/sym2-adjoint-traceless-spin-two.ts:15,28` (`.jsonld:32`)
  - `folio/quantum-observable-universe/lean/QOU/Transcendental/Representations/SU2Group.lean:11,20`
  - `folio/quantum-observable-universe/lean/QOU/Transcendental/Representations/SU2Group/ClebschGordan.lean:37`
  - `folio/quantum-observable-universe/notation/definition-index.md:1838`
- **Importers of `MathlibExt.Sl2ClebschGordan` (Lie-algebra `Sl2Mod`):**
  - `folio/quantum-observable-universe/lean/MathlibExt/SL2BinaryForms.lean:1` (imported by `SL2ClebschGordan.lean:1`)
  - `folio/quantum-observable-universe/lean/MathlibExt/UqSl2ClebschGordan.lean:2`
  - `folio/quantum-observable-universe/lean/QOU.lean:1927`

## Done when
1. Materialize blob `0583e2b07c867230769cea7117e65bc0fd8aad76` at a case-distinct module path `folio/quantum-observable-universe/lean/MathlibExt/SL2GroupClebschGordan.lean` (keeping `namespace SL2` and all declaration names unchanged so `qou:SL2.unitary_sym2_adjoint` resolves without changing `lean.ref`), `git rm --cached folio/quantum-observable-universe/lean/MathlibExt/SL2ClebschGordan.lean`, and restore `MathlibExt/Sl2ClebschGordan.lean` cleanly from `HEAD`.
2. Update the 3 `import MathlibExt.SL2ClebschGordan` lines (`SL2UnitaryIrreducible.lean:2`, `QOU.lean:1883`, `SU2Irreducibles/Defs.lean:1`) and docstring/index module links (`sym2-adjoint-traceless-spin-two.ts:28`, `SU2Group.lean:11`, `definition-index.md:1838`), regenerating `.jsonld` if `.ts` changes.
3. Verify single-threaded Lean compilation on `SL2GroupClebschGordan.lean`, `SL2UnitaryIrreducible.lean`, `SU2Irreducibles/Defs.lean`, and `QOU.lean`, verify `git status` has `0` case-collision dirty files on APFS, verify `result-completeness-ratchet.py --check --paths folio/quantum-observable-universe/knots-particles-confinement/sym2-adjoint-traceless-spin-two.ts` resolves `lean.ref`, and record an independent cold `proof-narrative-lean-equiv` review.

## 2026-12-30 03:32Z — Owner Decision Card Approved (`Question 3`, BOTH Options 1 & 2) + Ready PR `#21707` (`9/9 PASS`)

- **Owner ruling (`2026-12-30 ~02:51Z`, Question 3):** Selected **BOTH** Option 1 (`SL2ClebschGordan.lean -> SL2GroupClebschGordan.lean`, group-level `namespace SL2`) **AND** Option 2 (`Sl2ClebschGordan.lean -> Sl2LieClebschGordan.lean`, Lie-algebra `namespace Sl2Mod`) so neither mixed-case filename survives alongside `UqSl2ClebschGordan.lean`.
- **Ready PR opened:** **[`litlfred/qou#21707`](https://github.com/litlfred/qou/pull/21707)** (`Closes #21706`, branch `claude/2b8w-fix-sl2-clebsch-gordan-case-collision-2026-12-30` @ `03aa0141428682f7beaddab509d56cb34294170d`, **`9/9 PASS`** on `merge-guard`):
  - Commit 1 (`a6be6438316e`): `R099` `MathlibExt/SL2ClebschGordan.lean -> MathlibExt/SL2GroupClebschGordan.lean` + updates to `SL2UnitaryIrreducible.lean`, `SU2Irreducibles/Defs.lean`, `SU2Group.lean`, `QOU.lean`, `base-ring-exceptions.json`, and `README.md`.
  - Commit 2 (`03aa01414286`): `R100` `MathlibExt/Sl2ClebschGordan.lean -> MathlibExt/Sl2LieClebschGordan.lean` + updates to `SL2BinaryForms.lean`, `UqSl2ClebschGordan.lean`, `SL2GroupClebschGordan.lean`, `QOU.lean`, and `README.md` (`0` `.ts`/`.md` content edits; `git status` on APFS has `0` dirty files).
  - Verified `13/13` `Sl2*`/`SL2*`/`UqSl2*` `MathlibExt` overlay compile under Lean `v4.35.0` (`0 sorry`), `lean-best-practices-lint.py --diff origin/main` (`critical=0, major=0`), `strangler-ratchet-diff.py --jobs 1 --base origin/main` (`16/16` clean, including `result-completeness` resolving `qou:SL2.unitary_sym2_adjoint`), `fsh-guts-deletion-guard.py`, and `KG-UPDATE: PASS`.

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21707` (`ff47b835862`, `55c40622519`, owner card Question 3 `2026-12-30 ~02:51Z`): renamed `MathlibExt/SL2ClebschGordan.lean -> MathlibExt/SL2GroupClebschGordan.lean` and `MathlibExt/Sl2ClebschGordan.lean -> MathlibExt/Sl2LieClebschGordan.lean`, eliminating the macOS APFS / Windows git-index case collision and restoring `qou:SL2.unitary_sym2_adjoint` resolution.
