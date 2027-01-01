---
name: lean-mathlib-qa-audit
description: >-
  Agent audit that asks two questions of every Lean theorem, in the library and in
  every content-block sibling: could it use a Mathlib result (reuse), and should it
  go upstream to mathlib4 or a Tier-B Reservoir library (contribute)? A script ranks
  what to read from a Mathlib name index and the file's imports, and stores verdicts
  with evidence; an agent decides. Use after changing Lean, when curating MathlibExt,
  or for "does Mathlib already have this", "should this be upstreamed".
roles: [collaborator]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Lean Mathlib reuse / contribute audit

Owner, 2026-12-28: *"is there QA checks for 'can this proof use mathlib core/contrib results or
contribute to them'? should be on each lean block"*. Card answer the same day: *"Both: qou now,
platform later"*. This is the qou half. The platform half (two `folio-assistant-sci` per-block
criteria) follows once the signals below are tuned on real verdicts.

[`lean-mathlibext-curator`](lean-mathlibext-curator.md) tells an author where new Lean goes.
Nothing re-checked that per theorem, and the corpus shows why it matters: the 2026-09-04
Mathlib inventory found five wrong or stale "Mathlib lacks X" claims, and the first census of
this audit found Lean theorems that are Mathlib theorems re-proved under the same name.

## The two questions

| Question | `yes` means |
|---|---|
| **Reuse** | Mathlib already states this result, or a general result that proves it in a line or two. The theorem should cite or call that declaration (`route`) instead of re-proving it. |
| **Contribute** | The result is general mathematics with no QOU model content and belongs upstream: `to` is `mathlib4` (a core PR), `MathlibExt` (staged with a `TODO upstream: Mathlib.<Module>` tag) or `reservoir` (one of the six Tier-B libraries). |

Each answer is `yes`, `no`, `done` (already reused or upstreamed) or `unsure`. `unsure` is a
proper answer when the choice belongs to the owner or was not checked.

## Procedure

1. **Have Mathlib source.** `python3 scripts/lean-mathlib-qa-audit.py --fetch-mathlib` shallow-fetches
   the pinned revision (about 120 MB, under `~/.cache`), or pass `--mathlib DIR`. Without it the
   reuse signals are reported UNKNOWN, never as clean.
2. **Pick.** `--queue 20 [--under QOU/Nuclear]` ranks theorems with no current verdict;
   `--changed` lists the ones your branch touches. `--census` prints signal counts for the tree.
   Signals are reasons to read, not findings.
3. **Reuse: search by statement, not only by name.** Open the Mathlib declaration the signal names
   and compare the statements, including typeclasses. A shared name with a different statement is
   `no` (say so: a borrowed name is worth a rename). Also try `exact?`, `lean_leansearch` or
   `lean_loogle` on the statement ([`corpus-grep-checklist`](corpus-grep-checklist.md)).
4. **Contribute: apply the curator's decision tree.** Model vocabulary anywhere in the statement
   means `no`. Otherwise check Mathlib does not already have it (step 3), then name the target
   module or library in `route`.
5. **Try it** where cheap: replace the proof with the Mathlib call in a scratch file and compile
   with `lean`. Set `checked` to `lean` only for what compiled; otherwise `read`.
6. **Record.** Put verdicts in a JSON list and run `--record FILE`. The script refuses a verdict
   without evidence, a `route` for `yes`, `checked` for a reuse `yes`, or `to` for a contribute
   `yes`. It stores a digest of the theorem, so a verdict expires when the theorem changes
   (comments do not count).
7. **Hand on.** The audit changes no proof. A reuse `yes` becomes a proposal for the thread that
   holds the file or [`proof-simplifier`](proof-simplifier.md); a contribute `yes` goes to
   [`lean-mathlibext-curator`](lean-mathlibext-curator.md). A math PR needs the owner's card, and
   removed Lean goes to fsh-guts. Put the issue, bean or PR in `followup`; set `done` when it lands.

```json
[{"file": "folio/quantum-observable-universe/lean/QOU/Core/Foo.lean", "theorem": "foo",
  "reuse": {"result": "yes", "route": "Finset.sum_comm", "checked": "lean",
            "evidence": "Statement is Finset.sum_comm with the two sums named; compiled with exact."},
  "contribute": {"result": "no", "evidence": "Already in Mathlib, nothing to upstream."},
  "reviewer": "agent:<thread>", "reviewed_at": "2026-12-28"}]
```

## Signals

| Signal | Axis | Fires when |
|---|---|---|
| `mathlib-fqn` | reuse | the theorem's name, or a namespaced tail of it (`QOU.Foo.List.sum_perm` -> `List.sum_perm`), is a Mathlib theorem |
| `mathlib-name` | reuse | its last component (three or more `_` parts) is the last component of a Mathlib theorem |
| `pure-unplaced` | contribute | the file imports only Mathlib / Batteries / Aesop and uses no QOU model vocabulary, but sits outside the Tier-A and Tier-B trees |
| `untagged-tierA` | contribute | the file is in a MathlibExt tree and carries no `TODO upstream:` tag |

## Traps

- **Name-based reuse signals miss statements Mathlib holds under another name.** That is why step 3
  searches by statement. A clean queue is not evidence that nothing can be reused.
- **A `private` helper is still a reuse candidate.** Several bridge files carry private copies of
  `sq_pos_of_pos` and friends.
- **Same name, different statement.** Mathlib's `inv_lt_one_of_one_lt` is about ordered groups; a
  local private lemma of that name states something else. Answer `no`, suggest the rename.
- **The model-vocabulary filter is a regex.** A pure lemma in a file that mentions `Proton` in a
  docstring-free definition is filtered out; a physics file that avoids the words slips in. Read.
- **Generated files** are fixed in their generator (`Generated by` in the header).

## Where it runs

- `lean-qa.py` runs `--check` as a census (`mathlib-qa`): it lists open proposals and counts expired
  verdicts. It never blocks a merge. Run by hand, `--check` exits 1 only on a malformed ledger.
- [`proof-integration-watcher`](proof-integration-watcher.md) runs `--changed` on changed proofs.
- Verdicts: [`docs/audits/lean-mathlib-qa/`](../../docs/audits/lean-mathlib-qa/), one file per Lean file.
- Sibling: [`proof-pullback-audit`](proof-pullback-audit.md) asks whether a proof can be made
  simpler or proved at an earlier stage; this audit asks specifically about Mathlib.

## Per-block criteria on the platform

The platform reads this audit per content block through two criteria,
`lean-mathlib-reuse` and `lean-mathlib-contribute` (registry:
litlfred/cat-harness-tools#2772; checker: folio-assistant-sci
`pipeline/qa-checkers-mathlib.ts`, litlfred/folio-assistant-sci#389). Both
read `docs/audits/lean-mathlib-qa.witness.json` (`lean-mathlib-qa-witness/v1`),
which this script writes:

    python3 scripts/lean-mathlib-qa-audit.py --witness docs/audits/lean-mathlib-qa.witness.json

Regenerate it after recording verdicts or editing a block's Lean, and commit
it. A block whose Lean changed since the witness reads `warn` (stale), never
`pass`. The witness needs a Mathlib source tree for the reuse half; without
one it records `reuse_index: unknown` and every reuse check warns. (When
recording per-block agent QA attestations via `qa-agent-entry.ts`, always pass
`bun run --preload ./scripts/preload-registry.ts` so symlinked
`node_modules/@litlfred/folio-assistant-sci` configures `LEAN_PACKAGES` and
stamps all 4 `field_hash` keys `{ lean, lean_statement, md, ts }`; see
[`proof-narrative-lean-equivalence`](proof-narrative-lean-equivalence.md)
§"Record and gate".)
