---
# qou-au2d
$schema: bean/1.0.0
title: 'Post-#21664 mechanical hygiene: refresh drifted non-OA bibliography tables and clear 2 stale July-7 jones-markov-trace da-* compile-artifact fails + 3 orphaned deleted-block attestations'
status: in-progress
type: bug
priority: normal
tags:
    - citations
    - qa-drain
    - stabilization
created_at: 2026-12-30T01:49:00Z
updated_at: 2026-12-30T23:27:30Z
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

## 2026-12-30 Wave-7 Expansion (`qsb4` Deep Root-Cause Triage on `origin/main` @ `0eccf6c1084`)
Line-by-line audit of all `12` live `da-*` fails in `qsb4` identified **two additional blocks (`3` fails)** whose underlying objections were already resolved on `origin/main` in Dec 26–28, expanding Item 2 from `2` to **`5` stale pre-fix `da-*` fails across `3` live blocks** (all clearable by post-`#21664` re-attestation):
- **`observations/q-plancherel-asymptotic-skeleton` (`conj:q-plancherel-asymptotic-skeleton`, `2` fails: `da-lean-narrative-divergence`, `da-referee-verdict`, dated `2026-12-23T17:25:38Z`, stale `field_hash` `md=02f26d1998c5, ts=a9b3f0d2d4b0` vs live `md=952a0b8e535d, ts=c0888282f23d`):**
  - The Dec-23 objection cited a `1/sqrt(n-3)` variance-majorant Lean theorem no longer stated on the page. Fixed on `2026-12-26` by commits `c23c2712b7c` (*"Prove the q-Plancherel identities and the law of large numbers for the rows"*) and `c4a8428cb02` (*"Track the open part of the q-Plancherel conjecture in bean qou-qpl2"*), which retired `QOU.Observations.QPlancherelAsymptoticSkeleton` and `QOU.Transcendental.QPlancherelSqrtBridge` to `fsh-guts`, removed `lean.ref` from `q-plancherel-asymptotic-skeleton.ts`, split the proved clauses into `prop:q-plancherel-identities` + `thm:q-plancherel-row-law`, and wired `tracking: ["qou-qpl2"]`.
- **`speculative-open-problems/q-geometric-langlands/q-hecke-eigenvalue-proof` (`prf:q-hecke-eigenvalue`, `1` fail: `da-non-sequitur`, dated `2026-11-15T22:00:14Z`, stale `field_hash` `md=a38fd7674279, ts=640c2c211df6` vs live `md=b102cffa736a, ts=fb2ca912e821`):**
  - The Nov-15 objection (`issue #8030`) cited false local-system rigidity from fibres and unstated braided Tannaka reconstruction of $\check{G}_q$. Fixed on `2026-12-28` by commit `7326b4092d5` (*"Prove three quantum geometric Langlands sketches: eigenvalues, eigensheaves of points, the rank-one obstruction"*), which rewrote `q-hecke-eigenvalue.{ts,md}` and `q-hecke-eigenvalue-proof.{ts,md}` to drop local-system rigidity, added an explicit Remark that fibres/residues do not determine a local system on $g \ge 1$, and proved `CategoryTheory.Eigenobject.eigenvalue_unique` 0-sorry over `[CommRing R]` in `MathlibContrib/Algebra/CategoryTheory/EigenobjectSkyscraper.lean:77-99`.

## 2026-12-30 Wave-11 Partial Drain (Ready PR `#21709` @ `a2b06defe881`)
- **Completed in Ready PR `#21709` (`Closes #21708`, head `a2b06defe881065d506ea7a86a4372ac4008fcb6`, `9/9 PASS` on `merge-guard.ts`):**
  1. Updated `scripts/audit-open-access-bibliography.py` (alongside `saddle-exactness-audit.py`, `me-mev-precision-ceiling-audit.py`, and `lean-best-practices-lint.py`) to scan all 5 post-`#21664` `folio/meqou-*` paper roots via `scripts/lib/paper_roots.py` (`1,865` cited references recovered).
  2. Retired all 3 orphaned deleted-block `.attestations.json` stores (`unified-iterative-correction-proof`, `wedderburn-bratteli-recursion-proof`, `q-beta-spectral-bridge-proof`) byte-identically to `cat/cat-harness/fsh-guts` (`32e23eb7dd1`) via `scripts/retire-to-fsh-guts.sh` (`fsh-guts-deletion-guard.py` OK).
  3. Recorded cold `pass` attestations clearing 3 of the 5 resolved `da-*` fails (`q-plancherel-asymptotic-skeleton`: `da-lean-narrative-divergence`, `da-referee-verdict`; `q-hecke-eigenvalue-proof`: `da-non-sequitur`).
- **Remaining after `#21709` + `#21669` merge:**
  1. Run `python3 scripts/audit-open-access-bibliography.py --write-md` in a prose-authorized follow-up PR to refresh `folio/meqou-foundations/authors-note/authors-note-open-access.md` and `folio/meqou-annexes/appendix-closed-access-index/closed-access-reference-index.md`.
  2. Clear the 2 stale July-7 compile-artifact `da-*` fails on `folio/meqou-foundations/quantum-observable-universes/jones-markov-trace.attestations.json` once open sibling PR `#21669` merges.

## Progress Reconciliation (`2026-12-30T17:35Z`)
- Reconciliation (`2026-12-30T17:35Z` on `origin/main @ 50ff25cfb8c`): PR `#21709` (`0e6f65bc278`) **landed** (5-volume `audit-open-access-bibliography.py` root update, 3 orphaned `.attestations.json` stores retired to `fsh-guts @ 32e23eb7dd1`, and 3 `da-*` re-attestations) and PR `#21669` (`50ff25cfb8c`) **landed**. **Still open:** prose-authorized `audit-open-access-bibliography.py --write-md` refresh + `jones-markov-trace` July-7 `da-*` re-attestation.

### Wave 31 Remediation Update (2026-12-30T23:27Z — S2)
- Opened Ready PR **[`#22093`](https://github.com/litlfred/qou/pull/22093)** (`Closes #22079`, `claude/fix-cold-audit-citations-oa-and-attested-2026-12-30` @ `fe4cfe7690099e71682a1087a57139dad926f4b3`, `merge-guard: 9/9 PASS`, `4/4 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`, `0` open-PR overlap):
  - **`qou-au2d`:** Regenerated `authors-note-open-access.md` and `closed-access-reference-index.md` (`1,484` non-OA / `1,874` cited; `audit-open-access-bibliography.py --check` exits `0`) and repaired the post-`#21664` `#meqou-annexes:app:closed-access-index` cross-paper anchor in `scripts/audit-open-access-bibliography.py:1193`.
  - **`qou-aubc` Item 2:** Added `schwinger1981` alongside `thomas1927-tf` and `scott1952` on `coupled-qou-beyond-sm-predictive-system.{md,ts,jsonld}` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au2c` Item 5:** Moved `\cite{mayer1949,haxel-jensen-suess1949}` directly onto `[2, 8, 20, 28, 50, 82, 126]` in `huygens-q-geodesic-caustic-and-belt-folding.md` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au7c` Item 3 / `qou-auyc`:** Replaced `garoufalidis2013` with `garoufalidis-kashaev2017` in `fivetwo-stokes-connection.{md,ts,jsonld}` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au7c` Item 2:** Clarified single-tetrahedron $\Phi_b$ simple-pole residues vs two-tetrahedron $4_1$ double-pole residues under `\cite[§1.3, §2.1]{garoufalidis-kashaev2017}` in `state-integral-residue-holomorphic-blocks.md` + cold `proof-narrative-lean-equiv` re-attestation.
  - **Deferred due to active open-PR overlap:** `accuracy-dashboard.md` template citation placement (`scripts/generate-accuracy-scorecard.py` / `ACCURACY.md` touched by open PRs `#21758` and `#21406`).
