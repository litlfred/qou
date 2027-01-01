---
name: result-completeness
description: "Every result block is proved here (narrative statement, narrative proof and a Lean proof that resolves and agrees with them), a conjecture with tracking beans, or a result provedIn an external paper. Use when authoring or changing a theorem, proposition, lemma, corollary or conjecture, when reviewing or merging a PR that touches one, and in post-publication QA. Drain-only ratchet: only what a change adds is blocked."
roles: [collaborator, owner]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Result completeness

Owner, 2026-12-07 (issue [#13032](https://github.com/litlfred/qou/issues/13032)),
verbatim: *"we need to start putting in a commit check that a results schema has all
of the narrative statement, the narrative proof and a lean proof and that they are
consistent"*; *"It can't be an explicit gate because we might not have approved, but
in that case, there should be proper stories and it should be stated as a conjecture
or there should be a citation to an external paper"*; *"This is for offering,
review/post publication QA"* (read as authoring, review and post-publication QA).

## The rule

Every result block is exactly one of:

| Case | Kind | What it must carry |
|---|---|---|
| **(a) proved here** | theorem, proposition, lemma, corollary | a non-empty narrative statement (`.md`); a narrative proof (a `prf:` block named in `proofs[]` or `prf:<same stem>`, with a non-empty `.md`, or an inline **Proof.** paragraph); a `lean.ref` that resolves to a declaration or module in the Lean tree; and a current QA verdict that narrative and Lean agree |
| **(b) conjecture** | conjecture | a `tracking: ["qou-xxxx", …]` field (or a bean id in its author notes), or `cites[]` naming the external paper that poses it |
| **(c) proved elsewhere** | theorem, proposition, lemma, corollary | `provedIn: { cite: "<bib key>", locator: "Thm 3.2" }`, the external paper that proves it |

A result that is not yet proved is not a gap to hide: restate it as a conjecture
with a bean ([`corpus-grep-checklist`](corpus-grep-checklist.md),
sci `claim-status-discipline`). A `cites[]` entry alone does not make case (c): a
result of this paper cites papers too. Name the proving source in `provedIn`.

**A citation counts as a proof and carries a Lean bean** (owner, 2026-12-11,
verbatim: *"external citation counts as a proof.... but then needs bean to
formalize in lean"*). Every case (c) block names a bean that formalises the
cited result in Lean, in `tracking: [...]` or in its status author note. Whoever
adds a `provedIn` creates that bean in the same change.

**Agreement** (case (a) only) is read from the per-block QA report, all three
stores (`<block>.qa.json`, `test/results/block-qa/`, `test/attestations/block-qa/`):

- the newest agent or human `proof-narrative-lean-equiv` entry whose `field_hash.md`
  is the live `.md` must be `pass` (a `*heuristic*` reviewer does not count: it never
  read the proof); and
- no current entry of a non-vacuity criterion (`proof-substantive`,
  `proof-no-trivial-true`, `proof-no-trivial-skeleton`, `da-vacuous`,
  `lean-no-definitional-laundering`, `proof-no-bare-sorries`) may be `fail` unless a later agent or human `pass` of the same criterion supersedes it
  (a script or heuristic pass never clears an agent's `fail`).

So a change to a result's statement makes its old verdict stale: rerun the agreement
review ([`proof-narrative-lean-equivalence`](proof-narrative-lean-equivalence.md))
and record it with `bun run --preload ./scripts/preload-registry.ts ./folio/pipeline/qa-agent-entry.ts ...` before the PR goes to merge. Without `--preload ./scripts/preload-registry.ts`, symlinked `node_modules/@litlfred/folio-assistant-sci` leaves `LEAN_PACKAGES` unconfigured and silently writes a 2-key `{ md, ts }` `field_hash` (omitting `lean` and `lean_statement`) that this ratchet rejects; also run `rm -rf test/results/block-qa/folio` before `--paths` verification so gitignored derived reports do not mask missing committed `test/attestations/block-qa/` files.

## The tool

[`scripts/result-completeness-ratchet.py`](../../scripts/result-completeness-ratchet.py),
baseline [`docs/audits/result-completeness-baseline.json`](../../docs/audits/result-completeness-baseline.json)
(keys `structural|<ts path>` and `agreement|<ts path>`; it only shrinks).

| Stage | Command | Effect |
|---|---|---|
| **Authoring**, on the blocks you touch | `python3 scripts/result-completeness-ratchet.py --paths <block files>` | lists what each block lacks |
| **Before a commit** | `scripts/check-sidecars.sh` (runs `lean-qa.py --fast`, which runs this as a strict ratchet) | 🛑 line in the preflight |
| **Commit hook** | `strangler-ratchet-diff.py --base HEAD --warn` | warning, never blocks |
| **PR review / merge queue** | `python3 scripts/strangler-ratchet-diff.py` on the PR head | **blocks** a NEW violation ([`strangler-guard`](strangler-guard.md) Gate status) |
| **Post-publication QA on main** | `python3 scripts/lean-qa.py --all` (gate `result-completeness`) and `--report` | red row → bean; backlog counts |
| **Draining** | fix blocks, then `python3 scripts/result-completeness-ratchet.py --update` | baseline shrinks; never hand-add |

`--json OUT` writes every finding with its case, for the threads draining the
backlog. Growth needs the owner's card and a `Strangler-admit: result-completeness
<n> — <reason>` line in the PR body, then `--update --admit`; a renamed block file is
the usual designed admit.

## Fixing a finding

| Finding | Fix |
|---|---|
| `no-statement` | write the statement in the block's `.md` |
| `no-narrative-proof` | add `prf:<stem>` with an explanatory `.md` (owner 2026-12-07: the human version of the Lean, not a copy) and list it in `proofs[]` |
| `no-lean` / `lean-unresolved` | formalise ([`formalizer`](formalizer.md)) and point `lean.ref` at the declaration; if no proof exists, restate as a conjecture with a bean |
| `cites-but-no-provedIn` | if a cited paper proves it, add `provedIn` and a bean to formalise it in Lean; otherwise as above |
| `conjecture-untracked` | add `tracking: ["<bean id>"]` (create the bean) or cite the paper that poses it |
| `agreement:unreviewed` / `stale` | run the agreement review and record the verdict |
| `agreement:disagree` | narrow the statement or fix the Lean until they say the same thing (owner card 2026-12-07 on statement fixes); never weaken the Lean to pass |
| `agreement:vacuous` | the Lean proof proves too little: restate it substantively |

Never weaken a statement, add `sorry`, an `axiom`, a trivial `True`, or hand-edit
the baseline to get past the ratchet.

## Axiom-clean Lean (companion ratchet)

A resolving `lean.ref` is not yet a proof. [`scripts/proved-result-axiom-audit.py`](../../scripts/proved-result-axiom-audit.py)
(baseline [`docs/audits/proved-result-axiom-baseline.json`](../../docs/audits/proved-result-axiom-baseline.json),
keys `<paper>|<label>`, drain-only) checks every block this ratchet classes
(a) proved here. It runs in the same places: `lean-qa.py --fast` (gate
`proved-result-axiom`, strict), the commit hook and the merge queue through
`strangler-ratchet-diff.py`. Its Lean tier, `--print-axioms` (gate
`proved-result-print-axioms`, warn, needs `LEAN_PATH`), runs `#print axioms` on
each declaration and allows only `propext`, `Classical.choice` and `Quot.sound`.
The one non-constructive axiom, `Coev`, is a hypothesis class (owner
2026-11-27), so it never shows in `#print axioms`; a global Lean `axiom` always
does.

| Finding | Fix |
|---|---|
| `ref-is-module` | point `lean.ref` at the theorem that states the result, not the module |
| `ref-not-proof` | the ref names a `def`/`structure`/`class`: point it at the theorem that proves the statement, or restate the block as a conjecture with a bean when the Lean only states it |
| `ref-is-axiom` | prove it, or make the block a conjecture with a bean |
| `ref-sorry` / `cone-sorry` | close the `sorry`; a cited `sorry` means the block is `provedIn` that paper, not proved here |
| `cone-axiom` / `cone-native-decide` | screen only: confirm with `--print-axioms`; if the declaration really depends on it, remove the dependency |
| `ref-unresolved-decl` | the ref names no declaration (wrong namespace): correct it to the fully qualified name |
| `axioms:<names>` (Lean tier) | the proof depends on `sorryAx`, `Lean.ofReduceBool` or a global axiom: remove the dependency |

