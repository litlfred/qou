---
name: proof-narrative-lean-equivalence
roles: [collaborator, owner]
description: >
  For each content block with both a narrative proof (.md) and a
  Lean sibling (.lean), verify the two prove the same thing. Detect
  stub-weakening (Lean claims less than the paper), overreach (Lean
  claims more than the paper), hypothesis mismatches, and notation
  drift. Produces a structured equivalence report; no edits.
allowed-tools: Read Grep Glob Bash Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Proof Narrative ↔ Lean Equivalence Audit

## Purpose

A content block with both `.md` (narrative) and `.lean` (formal)
siblings makes two parallel claims. They should be equivalent — the
Lean statement should faithfully capture what the paper asserts, and
the Lean proof should discharge the same obligation as the narrative
proof (or explicitly mark what's deferred via `-- Ref:` sorry).

In practice they drift:

- Lean has `theorem foo : True := trivial` as a placeholder while
  the narrative asserts something substantial
- Lean proves a special case (`n = 2`) while the narrative claims
  the general result
- Lean's hypotheses are stronger than the paper's (provable trivially,
  but not matching the paper's generality)
- Lean's conclusion is weaker (existence only, not uniqueness)
- Notation drift: paper uses $\varrho$, Lean uses `gamma`
- Hypothesis count mismatch: paper says "let X, Y, Z" and Lean's
  statement takes only X

This skill catches each case.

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


## When to Use This Skill

- Pre-merge review of a PR that touches both `.md` and `.lean`
- After a formalization pass, before claiming a block is "proved"
- Periodic audit (monthly) to check drift across the paper
- When `proof-status-tracking` marks a block as `mathlib_ok` but
  the narrative has been substantially revised
- **Not** for tactic-level Lean review — use `lean-proof-review`
  for that

## Relationship to `lean-proof-review`

`lean-proof-review` checks:
- Does the Lean build? (type correctness)
- Is the proof stylistically clean?
- Are axiom dependencies acceptable?

`proof-narrative-lean-equivalence` asks the different question:
- **Does the Lean statement faithfully capture what the paper
  claims?**

Both skills should run on Lean-bearing blocks; they catch different
failure modes.

## Heavy-proof discipline — Class E (NEW)

### Class E — Missing narrative proof (auto-finding)

Lean has a substantive proved theorem, but the sibling `.md` has no
`**Proof.**` narrative block for it. The block describes the claim
(maybe with a title in the `.ts` manifest, or with a math statement
in prose) but does not walk through the proof.

**Detection**: enumerate theorems / instances / definitions in the
`.lean` file. For each, search the `.md` for either:
- A `Proposition (Lean: \`theorem_name\`)` header, OR
- A `*Proof.*` block within 30 lines of the theorem statement.

If neither is present → **Class E finding**.

**Resolution**: write a `**Proof.**` block per `formalizer.md`'s
"Heavy-proof discipline" section. The narrative should cite the
Lean theorem name, give a 1–3 sentence sketch (longer for inductions
or case-splits), and mention the key Mathlib lemmas / tactics used.

This class catches the "Lean is comprehensive, paper narrative
covers the high-level claims but doesn't enumerate Lean theorems"
gap. The bridge must be explicit at the theorem level for every
proved Lean result.

**Audit output**: for each Class E finding, include the Lean
theorem name, file:line of the Lean proof, and the recommended
`.md` location where the proof block should be inserted.

## The four drift classes

### Class A — Stub weakening

Lean statement is trivial while narrative is substantial.

```lean
theorem yekutieli_lifting : True := trivial
```

…when the narrative claims a non-trivial obstruction theorem.
**Always a finding.** The stub exists for CI purposes but the formal
claim is absent.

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

### Class B — Scope mismatch

Lean proves a special case; narrative claims the general one. E.g.
narrative: "for any $n \ge 1$"; Lean: `theorem foo (n : Nat)
(h : n = 3) : ...`.

### Class C — Hypothesis drift

Count or strength of hypotheses differs. E.g. narrative:
"let $(\mathbf{C}, A, \tau)$ be a QOU"; Lean:
`theorem foo (C : Category) : ...` — missing the QOU structure as
a hypothesis, possibly making the claim vacuously stronger or
unsound.

### Class D — Notation drift

The symbols don't match. Paper: $\varrho \colon \mathbf{1} \to A$;
Lean: `(gamma : 1 →  A)`. Mostly cosmetic but confuses readers
cross-referencing the two views.

## Workflow

### Phase 1 — Enumerate blocks with both siblings

```bash
find "folio/<paper>" -name '*.lean' -print0 | \
while IFS= read -r -d '' leanfile; do
    md="${leanfile%.lean}.md"
    ts="${leanfile%.lean}.ts"
    [ -f "$md" ] && [ -f "$ts" ] && echo "$leanfile"
done > /tmp/dual-sibling-blocks.txt
wc -l /tmp/dual-sibling-blocks.txt
```

### Phase 2 — For each target, extract the two statements

From `.lean`:

- Identify the top-level `theorem` / `lemma` / `def` / `structure`
  matching the `lean.ref` URI in the `.ts` manifest (parse with
  `parseLeanRef()` from `schemas/lean-packages.ts`)
- Record: name, type signature, hypotheses, conclusion,
  proof-term-or-tactic-body

From `.md`:

- The statement block (usually separated from the proof block in
  the content-object structure: `<block>.md` is the statement,
  `<block>-proof.md` is the proof)
- Record: stated hypotheses, conclusion, level of generality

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

### Phase 3 — Classify each block

Apply the four drift classes. A block can hit multiple classes at
once (e.g. stub weakening + notation drift).

Optionally use MCP tools for precision:

| Check | MCP tool |
|-------|---------|
| Extract Lean declaration type | `lean_declaration_file` + `lean_hover_info` |
| Confirm statement compiles | `lean_diagnostic_messages` |
| See what the proof actually shows | `lean_goal` at the end of the proof |

### Phase 4 — Produce report

One finding per drifted block. Equivalent pairs produce an implicit
"OK" line in the summary table.

Record each verdict on the block as criterion `proof-narrative-lean-equiv`
with `folio/pipeline/qa-agent-entry.ts` (`pass` for equivalent, `fail` with
evidence for drift). The [`result-completeness`](result-completeness.md)
ratchet reads that verdict: a result proved here needs a current `pass`, and a
change to its statement makes the old one stale.

## Output format

```
## Narrative ↔ Lean Equivalence Audit

### Summary

| Blocks audited | Equivalent | Class A | Class B | Class C | Class D |
|---------------:|-----------:|--------:|--------:|--------:|--------:|
| N | N | N | N | N | N |

### Drift findings

#### <block-label> — [A|B|C|D]

**Narrative statement** (`<block>.md` lines X-Y, verified-exists ✓):
> ...quoted statement...

**Lean statement** (`<block>.lean`, decl `<name>`):
```lean
theorem <name> ... := ...
```

**Drift**:
- [A] Lean body is `trivial` / `True` / `rfl` while narrative claims
  non-trivial obstruction
- [B] Lean takes `h : n = 3`; narrative says "for any $n$"
- [C] Lean hypothesis list misses `QuantumObservableUniverse C A τ`
- [D] `γ` in paper is `gamma` in Lean (should be `ϱ` or `rho` per
  AGENTS.md §7 register conventions)

**Fix options**:
1. Strengthen Lean statement to match narrative; add sorry with -- Ref:
2. Weaken narrative to match Lean (only if narrative was over-claiming)
3. Document the scope split: narrative is the conjectural goal,
   Lean formalizes the special case as `lem:<block>-special`

**Owner skill**: `formalizer` (to upgrade the Lean statement) or
`scientific-accuracy` (if narrative was over-claiming)

---

### Equivalent pairs (no findings)

(table of labels confirmed equivalent — can be compressed)

### Methodology note

- Blocks sampled: <deeply / representatively / exhaustively>
- Notation-drift detection: <manual / tag-based>
- Stub-weakening detection: filter Lean files where proof body is
  one of {`trivial`, `rfl`, `True.intro`, `exact (by sorry)` with
  trivial type}
```

## Heuristics for bulk detection

Most Class-A stubs can be found by:

```bash
# Fast automated check (BP007 vacuity + trivial True) on branch diff:
nice -n 15 python3 scripts/lean-best-practices-lint.py --diff

# Lean files where the only substantive line after ":=" is trivial/rfl/True.intro
grep -rn ':= by \(rfl\|trivial\|True.intro\)' folio/quantum-observable-universe/ --include='*.lean'
grep -rn ': True :=' folio/quantum-observable-universe/ --include='*.lean'
```

Most Class-D notation drift is reported by comparing tags:

```bash
# Blocks tagged "vortex" should use $\varrho$, not $\gamma$ (AGENTS.md §7)
# Blocks tagged "energy" should use $\mathbf{E}_q$, not $E_q$
# etc.
```

A one-shot bulk scan can produce the Class-A count in under 30s.
Class-B/C require reading the statement pairs; use for sampled
blocks and extrapolate.

## Integration

- **Invoked by**: `proof-editor` during comprehensive review;
  `proof-status-tracking` before marking a block as "proved"
- **Feeds**: `formalizer` (to upgrade stubs), `ontologist` (for
  Class-D register violations), `scientific-accuracy` (if narrative
  over-claims)
- **Complements**: `lean-proof-review` (correctness),
  `proof-gap-audit` (missing content), `proof-exposition-review`
  (integrating new content into old proofs)

## Role gating

- **collaborator**: may invoke and may apply fixes via dispatch to
  `formalizer`/`ontologist`
- **reader**: may run in audit-only mode (no dispatch)

## Checklist

- [ ] Dual-sibling blocks enumerated
- [ ] Result blocks with no Lean sibling are a `conj:` with beans or cite an
      external paper; otherwise flagged ([`qou-content-architecture`](qou-content-architecture.md) §3)
- [ ] Class-A stubs identified via bulk grep
- [ ] Class-B/C/D findings produced with quoted statements
- [ ] Each finding has verified file paths + line numbers
- [ ] Class-D findings cross-checked against AGENTS.md §7 register
- [ ] Report includes per-class counts
- [ ] GitHub blob URLs included (default `.md` per AGENTS.md)
- [ ] No edits made; fixes are proposed, not applied
