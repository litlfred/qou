---
# qou-2b8w
title: Resolve MathlibExt/SL2ClebschGordan.lean vs Sl2ClebschGordan.lean git-index case collision (macOS APFS / Windows + prop:sym2-adjoint-traceless-spin-two)
status: todo
type: bug
priority: high
created_at: 2026-12-30T01:02:06Z
updated_at: 2026-12-30T01:02:06Z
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
