---
# qou-au2d
$schema: bean/1.0.0
title: 'Post-#21664 mechanical hygiene: refresh drifted non-OA bibliography tables and clear 2 stale July-7 jones-markov-trace da-* compile-artifact fails + 3 orphaned deleted-block attestations'
status: open
type: bug
priority: normal
tags:
    - citations
    - qa-drain
    - stabilization
created_at: 2026-12-30T01:49:00Z
updated_at: 2026-12-30T01:49:00Z
parent: qou-5vkl
---

Mechanical cleanups measured read-only on `origin/main` @ `6e5cfaac6633` (`2026-12-30`, Wave-6 `qou-au9r` + `qsb4` audit), deferred from editing `folio/` and `test/attestations/` until PR `#21664` (5-volume paper split) lands:

1. **Generated non-OA bibliography table drift (`scripts/audit-open-access-bibliography.py --check` currently exits `1`):**
   - `folio/quantum-observable-universe/authors-note/authors-note-open-access.md` and `folio/quantum-observable-universe/appendix-closed-access-index/closed-access-reference-index.md` are out of sync with `folio/references/` (`3,228` total entries, `1,865` cited [`1,560` monograph, `305` lean-only], `475` OA, `1,390` non-OA).
   - Fix: run `python3 scripts/audit-open-access-bibliography.py --write-md` and verify `python3 scripts/audit-open-access-bibliography.py --check` exits `0`.

2. **Two stale `2026-07-07` `gemini-3.1-pro` false-compile-error `da-*` fails on `jones-markov-trace` (`qsb4`):**
   - `folio/quantum-observable-universe/quantum-observable-universes/jones-markov-trace` still carries latest-wins `fail` verdicts on `da-reproducibility` and `da-referee-verdict` dated `2026-07-07T14:26:55Z` (`gemini-3.1-pro`), citing `jones-markov-trace.lean:38:13: error: unexpected token 'section'; expected 'lemma'` — the exact July statement-extractor parse artifact documented in `scripts/reaudit-da-compile-claims.py:27-28`.
   - Meanwhile `jones-markov-trace.ts` now points at 0-sorry `qou:QOU.SchurWeyl.JonesMarkovCommRing.jones_markov_trace_commRing` (`validation: "leanok"`).
   - Fix: run `scripts/reaudit-da-compile-claims.py` (or append current deterministic/verified verdicts on `test/attestations/block-qa/folio/quantum-observable-universe/quantum-observable-universes/jones-markov-trace.attestations.json` and retire legacy `jones-markov-trace.qa.json` if superseded).

3. **Three orphaned `test/attestations/block-qa/` files carrying `da-non-sequitur` fails for retired/deleted proof blocks (`qsb4`):**
   - `test/attestations/block-qa/folio/quantum-observable-universe/mass-theory/unified-iterative-correction-proof.attestations.json`
   - `test/attestations/block-qa/folio/quantum-observable-universe/mass-theory/wedderburn-bratteli-recursion-proof.attestations.json`
   - `test/attestations/block-qa/folio/quantum-observable-universe/nuclear-interactions/q-beta-spectral-bridge-proof.attestations.json`
   - None of the three `.ts`/`.md` blocks exist on `origin/main`. Retire their orphaned `.attestations.json` files cleanly via `scripts/retire-to-fsh-guts.sh` per `skills/local/fsh-guts-recycle-bin.md`.

Done when:
- `python3 scripts/audit-open-access-bibliography.py --check` exits `0`;
- `jones-markov-trace` no longer carries the stale July-7 `unexpected token 'section'` `da-*` `fail` verdicts;
- the 3 orphaned deleted-block `.attestations.json` files are retired to `fsh-guts`.
