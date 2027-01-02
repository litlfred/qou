---
name: proof-narrative-lean-equivalence
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `proof-narrative-lean-equivalence`
  skill: check that a narrative proof and its Lean proof say the same thing.
  Holds only the owner's rulings on explanatory proofs, the `Nonempty`
  kernel class and qou's commands and record.
allowed-tools: Read Grep Glob Bash Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Proof Narrative and Lean Equivalence (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/proof-narrative-lean-equivalence.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/proof-narrative-lean-equivalence.md)
(`skill_fetch("proof-narrative-lean-equivalence")`).
It has the drift classes A to E, the phases, the report format and the
checklist. This file holds only what is qou's; where the two differ on a qou
rule, this file wins. Read `content/` in the sci skill as `folio/`.

## The narrative proof is the human version of the Lean (owner, 2026-12-07)

Owner, verbatim: *"Make sure the proofs are explanatory. Not just the simple
statements of facts, but give good explanation as to why these fit together
and how they relate. Don't need to go into a lot of exposition but it
shouldn't just be a list that is copied over from lean statements"*; *"The
goal is to create a human version of the [Lean] statements which needs a bit
more exposition"*. KG requirement: `req-narrative-proof-exposition`
(`skills/requirements/narrative-proof-exposition.ts`).

- Open with one short paragraph naming the mechanism: why the result is true,
  and how the steps connect.
- Each step says how it follows from the last or what it is for. A Lean name
  may be cited as the formal check of a step, never in place of the argument.
- A proof that is a list of Lean facts fails this skill even when every fact
  is right and aligned.
- Keep it brief: one idea paragraph and a sentence of connection per step.

### How much to unfold a compact Lean proof (owner, 2026-12-07)

Owner, verbatim: *"if a lean proof is very compact, it may need to be unfolded
for human consumption ... only using the structure [that] is already there to
try to figure out what would be the scope needed within the human narrative"*.
No new tags. Read the scope off what the Lean already contains:

1. **Invoked declarations (the scope).** List the declarations the proof
   actually uses: the elaborated formal edges (`lean-formal-edges` skill), or
   by hand the names in `unfold`, `simp only [...]`, `rw [...]`, `exact`,
   `apply` and term-mode applications. Each QOU-local declaration with its own
   content block gets a link and one clause; each QOU-local declaration
   *without* a block gets unfolded into a sentence or two of the narrative;
   each Mathlib lemma is cited by its standard mathematical name.
2. **Closers set the register.** `decide` / `fin_cases` / `interval_cases`:
   say it is a finite check and over what set. `ring` / `field_simp` /
   `linear_combination`: say which identity and show its key cancellation.
   `norm_num` / `omega` / `positivity` / `linarith`: one line of the
   arithmetic or inequality. `rfl` / `Iff.rfl`: say "by definition" and name
   the definition that makes it so.
3. **Depth check.** A short proof of a statement that quantifies over a
   structure (ring, category, module) or names more than one QOU definition is
   hiding its work in those definitions: unfold the definitions it relies on
   (item 1), not the tactics.

Hypotheses of the Lean statement that are classes without instances, and any
`sorry` in the cone, are stated in the narrative as what the proof rests on.

## Class A in qou

#### A2 — `Nonempty X` kernels (named sub-signature)

The same defect in a form **no syntactic detector sees**: there is no
`sorry`, no `True`, no unsound quantifier, and *the statement is true*.

```lean
theorem CategoricalProton.exists : Nonempty CategoricalProton :=
  ⟨{ skein_uu := 0, skein_ud := 0 }⟩
```

A `theorem`/`lemma`, or a `class`/`structure` **field**, whose *entire*
content is `Nonempty X`. It is a finding exactly when `X` is inhabited
by construction — a placeholder, or a structure with no constraining
fields. Then the headline name (`…​.exists`) reads as the narrative
claim while the kernel proves only that a degenerate term exists.

**Triage rules. Without the last two the signal is unusable** — an
untuned scan of this corpus returned 376 raw hits for 14 real ones:

1. **Strip comments before scanning.** Otherwise a docstring *quoting*
   a declaration is read as source. This trap bit three separate scans
   in one session, including one that re-reported a fix write-up as the
   live defect.
2. **Exclude `.lake/packages`** — Mathlib dominates the count.
3. **Exclude `have`/`haveI`/`letI`** — ordinary proof plumbing, and the
   bulk of the raw hits.
4. **Flag only where `X` is a placeholder or property-free structure.**
5. **A `Nonempty` field inside a content-bearing structure is fine** —
   `fibre_nonempty`, `nonempty : Nonempty Λ` are non-degeneracy
   side-conditions, exactly what such a field is for.

**Disposition is usually "blocked", not "fix".** Check whether the
narrative's claims are *statable* against the type at all. If the
structure has no field for the asserted property, a better witness is
not the repair — the type has to grow first, and that is a
formalisation project. Do **not** delete the theorem either: for what
the statement says the proof is correct, and deleting it would
misrepresent a trivial statement as an open conjecture.

## Read the `.md`, not the docstring

> **The `.md` is the narrative — the Lean docstring is not.** Quoting
> the `/-- … -/` above the declaration and comparing it to the proof
> term audits Lean against itself and silently drops this skill's whole
> subject. The two differ in practice: a docstring is written by the
> formaliser alongside the proof, so it tends to describe the *intended*
> witness, while the `.md` carries the paper's actual assertion —
> quantifiers, named stability conditions, and the ambient object the
> term is claimed to live in. Those are precisely where Class B and
> Class C hide. **Open the `.md` for every block you report on**, and
> quote it in the finding.

## Record and gate

Record each verdict on the block as criterion `proof-narrative-lean-equiv`
with `folio/pipeline/qa-agent-entry.ts` (`pass` for equivalent, `fail` with
evidence for drift). The [`result-completeness`](result-completeness.md)
ratchet reads that verdict: a result proved here needs a current `pass`, and a
change to its statement makes the old one stale.

> **🟥 Always pass `--preload ./scripts/preload-registry.ts` when running `qa-agent-entry.ts` (`2026-12-30`).**
> Workspace packages under `node_modules/@litlfred/*` symlink into the mounted
> `cat-harness-tools` and `folio-assistant-sci` layers, whose `LEAN_PACKAGES`
> registry is configured only when `scripts/preload-registry.ts` runs
> `configureLeanPackages(LEAN_PACKAGES)`. Invoking `qa-agent-entry.ts` (via
> `./folio/pipeline/qa-agent-entry.ts` or
> `./node_modules/@litlfred/cat-harness-tools/pipeline/qa-agent-entry.ts`)
> **without** `--preload ./scripts/preload-registry.ts` silently omits the `lean`
> and `lean_statement` hashes, writing a 2-key `field_hash: { md, ts }`
> attestation that `scripts/result-completeness-ratchet.py` rejects as missing
> `lean_statement` (`agreement` stale/unreviewed):
>
> ```bash
> nice -n 15 bun run --preload ./scripts/preload-registry.ts \
>   ./folio/pipeline/qa-agent-entry.ts \
>   --block folio/meqou-<vol>/<chapter>/<stem>.ts \
>   --criterion proof-narrative-lean-equiv \
>   --verdict pass \
>   --reviewer agent:cold-reviewer-<id> \
>   --rationale "<evidence>"
> ```
>
> *(Note: `#check`-only block-sibling `.lean` files with zero declarations
> legitimately emit 3 keys `{ lean, md, ts }`.)*
>
> **Two companion attestation-store traps (`2026-12-30`):**
> 1. **Clear derived `test/results/block-qa/` before testing the ratchet:**
>    `qa-agent-entry.ts` writes both the committed attestation
>    (`test/attestations/block-qa/folio/.../<stem>.attestations.json`) and a
>    gitignored derived report (`test/results/block-qa/folio/.../<stem>.qa.json`),
>    and `result-completeness-ratchet.py` reads both. Run
>    `rm -rf test/results/block-qa/folio` before
>    `python3 scripts/result-completeness-ratchet.py --paths ...` so local caches
>    never mask missing committed `test/attestations/block-qa/` files.
> 2. **`bun run cat qa:attestations:migrate` is corpus-wide:** `qa-agent-entry.ts`
>    exits `4` (`attestation store conflict`) if a legacy `<stem>.qa.json` exists
>    beside the block, and `qa:attestations:migrate` migrates **every** legacy
>    `.qa.json` repo-wide (ignoring path arguments). Revert unowned
>    `test/attestations/` files immediately and `git rm` only the legacy
>    `<stem>.qa.json` files belonging to your branch.

A result block with no Lean sibling is a `conj:` with beans or cites an
external paper; otherwise flag it
([`qou-content-architecture`](qou-content-architecture.md) §3).

## qou's names and commands

- The ambient structure of a Class C finding is usually
  `QuantumObservableUniverse C A τ`: the paper says "let
  $(\mathbf{C}, A, \tau)$ be a QOU" and the Lean hypotheses miss it.
- Class D is checked against [`qou-notation`](qou-notation.md). Blocks tagged
  "vortex" use $\varrho$, not $\gamma$; blocks tagged "energy" use
  $\mathbf{E}_q$, not $E_q$.

```bash
# Vacuity and trivial True on the branch diff
nice -n 15 python3 scripts/lean-best-practices-lint.py --diff

grep -rn ':= by \(rfl\|trivial\|True.intro\)' folio/quantum-observable-universe/ --include='*.lean'
grep -rn ': True :=' folio/quantum-observable-universe/ --include='*.lean'
```
