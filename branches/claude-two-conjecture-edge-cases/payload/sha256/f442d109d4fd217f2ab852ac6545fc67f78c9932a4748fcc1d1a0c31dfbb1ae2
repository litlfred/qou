---
name: qou-lean-rules
description: "QOU's Lean specifics: the root Lake workspace, package-qualified lean.ref URIs, sorry citations with qou's keys, audit-dodging cases, conjecture propagation with qou's audits and exemplars, remarks, tactics, base ring, universes and file hygiene."
roles: [collaborator]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# QOU Lean rules

> **The general rule is [`lean-discipline`](https://github.com/litlfred/folio-assistant-sci/blob/main/skills/content/authoring-math/lean-discipline.md) in folio-assistant-sci.** This file is qou's instance of it: qou's paths, counts, rulings and worked cases. Where the two differ, the general skill wins unless an owner ruling below says otherwise.

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## Writing `.lean` proofs — rules for agents

These rules apply whenever an agent creates or modifies a `.lean` file.
Agents **must** follow all of them; violations will be caught by the
`content-block-review` skill.

### 0. Standardized root Lake workspace

The repo uses a **single root Lake workspace** (`/lakefile.toml`,
`/lean-toolchain`).  Each paper is a Lake **package** declared by
`[[require]]` with a short-form name:

| Package | Paper directory | Library module |
|---------|-----------------|----------------|
| `qou` | `folio/quantum-observable-universe/lean/` | `QOU` |
| `ugb` | `folio/unital-groebner-bases/lean/` | `UGB` |
| `leitner2005` | `folio/leitner2005-formal-groups/lean/` | `Leitner2005` |

**Preferred build commands** (always run from repo root):

```bash
lake build $(python3 scripts/lean-build-coverage.py --targets)   # every library of every paper package
lake build QOU                # single paper library
lake exe cache get            # fetch Mathlib cache for the workspace
```

**Name the targets.** A bare `lake build` at the root is a **no-op**: it exits 0
with "Build completed successfully (0 jobs)" having examined nothing. The root
package aggregates the three paper packages and declares no library of its own,
so its default target set is empty; `defaultTargets` cannot reference another
package's target, and a root aggregator module would under-build because each
paper's library is glob-declared (`globs = ["QOU", "QOU.+"]`) and a glob library
is built only by naming the library target. The root `lakefile.toml` carries the
same note.

Per-paper `cd content/<paper>/lean && lake build` still works, but
root-workspace commands are the standardized entry point used by CI
(`lean_ci.yml`, `blueprint.yml`) and the MCP server (`lean_build`).

> **🟦 Agents building Lean in a sandbox — RESTORE → build → SEED (don't
> rebuild Mathlib from scratch).** The toolchain is often already installed
> (`export PATH="$HOME/.elan/bin:$PATH"`; `lake build -R <Module>` builds a
> single module's dep cone from source — github clones work; only the
> release server + `lake exe cache get` are network-blocked, both
> sidesteppable). Cross-container preservation lives on orphan branches
> `lake-cache/<pkg>-<toolchain-slug>` (e.g. `lake-cache/qou-v4-24-0`):
> **fetch-and-extract to restore (~2 min) instead of recompiling (~30 min+),
> and SEED the branch after a successful build** so the next agent restores.
> **Caveat — the seed ROUTE depends on how you built.** `lake build` output
> seeds the monolithic branch via `lean-olean-cache-seed.sh`. A `lean`-direct
> build (`lean f.lean -o …`, which the verification guidance below tells you to
> prefer) writes no `.trace`, so that script's guard correctly **refuses** it —
> never force it past, since Lake treats untraced oleans as stale, rebuilds and
> evicts them (bean `02kc`). Preserve lean-direct output as an **addon** orphan
> branch via plain `tar` instead (e.g.
> `lake-cache/qou-v4-24-0-h4-wedderburn-cone`); restored with `tar xzf`, not by
> Lake, it is exactly what a `lean`-direct + `LEAN_PATH` consumer needs. See the
> skill's §"Rule for agents going forward" for the route table.
> Full proven recipe + restore/seed commands:
> [`.claude/skills/local/lean-environment-setup.md` §"PROVEN sandbox build
> recipe" + §"PRESERVE THE BUILD"](lean-environment-setup.md).
> Strategy: [`docs/workplans/2026-05-24-lean-cache-strategy.md`](../../docs/workplans/2026-05-24-lean-cache-strategy.md).

### 0a. Content-block `lean.ref` is a package-qualified URI

Every `lean:` field on a content block uses a package-qualified URI
of the form `"<package>:<Decl.Path>"`:

```ts
// definition in the qou package
lean: { ref: "qou:QOU.Torsion.lifting_exists" }

// cross-paper reference (ugb package)
lean: { ref: "ugb:UGB.GrobnerShirshov.Basis" }
```

- **Package prefix** must be one of `qou`, `ugb`, `leitner2005` — see
  `folio-assistant/schemas/lean-packages.ts` for the registry and
  `parseLeanRef()` helper.
- The legacy `decl:` / `file:` shape is **removed**.  Validation fails
  on blocks that still use it.
- The pipeline resolves a `.lean` source file by: (1) sibling
  `<rootName>.lean`, (2) `<lakeRoot>/<Decl/Path>.lean` under the
  package's Lake root, (3) grep fallback on current branch.

> **🚫 No shadowing stubs (STRICT, 2026-06-14).** Because resolution checks
> the **sibling first**, a trivial `theorem foo : True := trivial`
> content-block sibling **shadows** the real library declaration the
> `lean.ref` would otherwise resolve to (candidate 2). NEVER create or keep
> such a stub when the real formalisation exists in the library tree:
> - If the decl lives at `<lakeRoot>/<Decl/Path>.lean` (candidate 2),
>   **do not** add a sibling `.lean` — let the ref resolve to the library decl.
> - If the decl lives in a **mis-named** library file (decl-name ≠ file-name),
>   **align** it (rename the file / move the decl so candidate 2 resolves) —
>   do not paper over it with a stub.
> - A sibling `.lean` is legitimate ONLY when it carries the **real**
>   formalisation (not `: True`), for a `definition` block (sibling required),
>   or as a genuine placeholder where no library formalisation exists yet — and
>   then it must be honest (state the real proposition with `sorry` + `-- Ref:`,
>   or be a `conjecture`), never `: True := trivial` and never a
>   `: True ∧ True := ⟨…⟩` self-assuming projection.
>
> Audit + drain: [`lean-proof-vacuity-audit`](lean-proof-vacuity-audit.md)
> + [`docs/audits/2026-06-14-lean-vacuous-proof-audit.md`](../../docs/audits/2026-06-14-lean-vacuous-proof-audit.md).

To register a **new paper** as a Lake package: add a `[[require]]`
stanza to the root `lakefile.toml`, append to `LEAN_PACKAGES` in
`lean-packages.ts`, and add the library name to `defaultTargets`.

### 0b. Rebasing across the `lean.ref` migration — instructions for agents

If you are an agent working on an older branch and you **rebase or
merge onto a commit that contains this standardization**, your
content blocks may still use the legacy `lean: { decl: "...", file? }`
shape.  Zod validation will fail with a message pointing at this
procedure.  **Run the migration, do not hand-edit each block** (it runs in
the external `litlfred/folio-assistant` pipeline / CI — see the currency
note below; the qou `bun run` aliases were pruned by miga):

```text
# CONCEPTUAL — runs in the folio-assistant pipeline / CI, NOT inside qou.
# miga pruned the qou aliases; invoke from a litlfred/folio-assistant
# checkout per that repo's docs (exact cwd/alias is defined there):
migrate-lean-refs        # apply (writes content blocks in place)
migrate-lean-refs --dry  # preview only (no writes)
```

The script (`migrate-lean-refs.ts`, relocated to the folio-assistant pipeline by miga)
is **idempotent** — safe to re-run after any rebase, merge, or
cherry-pick.  It rewrites every `lean: { decl: "<Decl>", file? }`
into `lean: { ref: "<pkg>:<Decl>" }` using the paper directory to
choose the Lake package prefix (see `LEAN_PACKAGES` in
`folio-assistant/schemas/lean-packages.ts`).

After the migration, re-run `bun run scripts/run-validate.ts content/<paper>`
to confirm the schema is clean before continuing your task.  **Do not add
`decl` back** to unblock a merge — that field was removed from the schema on
purpose.

> **Currency note (miga, 2026-06-23).** The content pipeline + schemas now live
> in the separate `litlfred/folio-assistant` repo, wired into this checkout by
> [`scripts/setup-folio-assistant.sh`](../../scripts/setup-folio-assistant.sh) (clones
> the platform as a sibling + symlinks `folio-assistant/`). Run it **once** before
> any validate / pipeline command. The former `package.json` shortcuts
> (`bun run validate`, `migrate-lean-refs`, `validate-refs`, `export-bibtex`) were
> dropped in the migration; only `scripts/run-validate.ts` has a standalone
> replacement so far — the others await re-wiring (track under the `miga` epic).
> The lean.ref migration above is corpus-complete (0 legacy `decl:` shapes
> remain), so it is now historical.

If new `.lean` files were added on your branch, their content-block
`lean.ref` URIs must use the correct `<package>:` prefix for the
paper they live under.  Agents authoring new blocks should always
consult `LEAN_PACKAGES` for the list of valid prefixes.

### 1. Every `sorry` requires a bibliographic citation

```lean
-- Ref: [kock2004] https://doi.org/10.1017/CBO9780511615443
sorry
```

- The `[key]` must match a bibliography key exactly (case-sensitive): a
  `folio/references/<key>.json` file, loaded by `folio/schema/references.ts`.
  (`references.bib` is auto-generated from `references.ts` — the `export-bibtex`
  shortcut was dropped in the miga migration, pending re-wiring).
- If no published reference exists, use `[leitner2026]` (the self-citation) and cite chapter/section. The legacy `[manuscript]` key was renamed to `leitner2026` at every site on owner ruling 2026-11-15.
- A `sorry` without `-- Ref:` is always a review failure.

### 1a. No audit-dodging / sorry-workarounds (STRICT, 2026-06-23)

The vacuity / sorry / axiom audits exist to surface unproved or
content-free declarations **honestly**. Agents **must not** disguise
such a declaration to slip it past a checker. Forbidden workarounds
include:

- **`theorem X : True := trivial` → `def X : True := trivial`.** Every
  vacuity detector keyed on the provable kinds
  (`theorem`/`lemma`/`proposition`/`corollary`/`example`); re-declaring
  the same vacuous body as a `def` (or `abbrev`/`instance`) hid it from
  the entire audit. Now caught as `def-disguised-true`
  ([`folio/pipeline/lean-vacuity-axiom-audit.ts`](../../folio/pipeline/lean-vacuity-axiom-audit.ts)).
- **Concluding `: True`** (or `: X = X := rfl`, or any tautology) in
  place of the real proposition.
- **`native_decide`** to mask a goal behind the kernel evaluator.
- Any equivalent move whose *only* effect is to make an audit pass
  without making the proof any less vacuous.

**Honest dispositions** (the only acceptable outcomes) — per the
self-assuming disposition rubric (PR #2477) and §3b:

1. **Prove it** — state the real proposition and discharge it.
2. **Queue it** — state the *real* proposition with `sorry` + a
   `-- Ref:` citation. The derived `has_sorry` status is the honest
   "stated, not yet proved" marker (§4); never an uncited `sorry`.
3. **Demote it** — make it a `conjecture` (kind `conjecture`, or the
   §3b class-axiomatisation `class C : Prop where …`). The vacuity
   audit's **"except conjectures"** carve-out recognises a `def : True`
   inside a `conjecture` content block, and shadow-stubs whose real
   formalisation lives elsewhere.

A `def : True := trivial` that is neither a shadow-stub nor a
conjecture-block placeholder is a **review failure**.

### 3. Block kind determines Lean requirements

The authoritative `kind → Lean requirement + label prefix` mapping
is the **Type system** table in `## Content-object architecture`
(below). Summary: `definition` requires a sibling `.lean` (enforced);
`theorem`/`lemma`/`proposition`/`corollary` are expected and warn if
missing; `conjecture` may carry `sorry` (see §3b for the propagation
rule); other kinds have no Lean requirement.

### 3b. Conjectural propagation and Lean formalization of conjectures

**Propagation runs both ways (owner, 2026-12-01, STRICT).** Owner, verbatim: *"go ahead and flip all th ecojectures according to dependent.  need to be honest.  update process - - if conjecture proved, refview/flip downstream"*.
- **Down (demote):** when a claim is recast as a conjecture (or a premise is found unproved), walk its dependents transitively (`uses[]`, lean.ref imports, prose links). Each dependent becomes a `conjecture`, or a provable kind under the conditional-class exception (§3b-cond) with the hypothesis stated, in the same PR. Values do not change; status does.
- **Up (promote):** when a conjecture is PROVED (Lean sorry-free, or the owner accepts the proof), the same PR (or an immediate follow-up) lists every dependent and reviews each one: flip it to the provable kind if nothing else conjectural remains under it; otherwise keep it and name the remaining premise. Never leave a dependent conjectural only because nobody re-checked it.
- Each flip, either way, records a one-line status authorNote citing the proof or premise. The register (rem:named-choices) and the Classification tables are updated in the same PR.


**Conjectural propagation rule (STRICT, with conditional-class
exception per §3b-cond below):** A statement that depends on (is
downstream of) a conjecture **cannot** be a `theorem`,
`proposition`, `lemma`, or `corollary` *unless* it satisfies the
conditional-class exception (§3b-cond). Only statements proved
from established results (definitions, previously proved theorems,
axioms) — or proved from explicit conditional hypotheses — may
use provable block kinds.

- If `uses[]` contains a `conj:` label (directly or transitively),
  the block **must** be either:
  - kind `conjecture`, or
  - a provable kind satisfying the **conditional-class exception**
    (§3b-cond) — i.e. the conjecture is axiomatised as a Lean
    class and the downstream block's Lean statement carries that
    class as an explicit `[Instance]` hypothesis.
- "Proof" blocks downstream of conjectures (without conditional-
  class) are proof *sketches*, not proofs: a `proof` block with
  `sketch: true` and `of: "conj:..."`, rendered "Proof (sketch)"
  (owner, 2026-12-18, "Convert them back"; these were `remark`
  blocks with `interprets` before).
- `remark` blocks may freely interpret conjectures (they make no
  logical claims).

#### §3b-cond — Conditional-class exception (Option B, 2026-05-02)

A `theorem`/`proposition`/`lemma`/`corollary` block whose `uses[]`
cone transitively touches a `conj:C` may keep its provable kind
**iff all of**:

1. **Class axiomatisation.** `conj:C` has a Lean
   `class C` declaration in its `.lean` file, with class fields
   encoding the conjecture's content. The class instance is
   the only `sorry` in the entire downstream chain.
2. **Explicit hypothesis on Lean side.** The downstream block's
   Lean declaration has the class as an explicit `[Instance]`
   hypothesis. Example:
   ```lean
   theorem downstream_result {M : Type*} [C M] : … := by
     -- proof uses C.field1, C.field2 as hypotheses; otherwise
     -- fully verified by Lean.
   ```
3. **Explicit conditional banner on narrative side.** The `.md`
   block opens with: **Theorem (conditional on
   [`conj:C`](../../path/to/C.md)).** The body cites the conjectural
   hypothesis where used.
4. **`uses[]` includes the conjecture explicitly.** The
   conditional dependency is auditable from the manifest.
5. **Non-degenerate — the class axiomatises *hypotheses*, not the
   conclusion.** The class fields must encode the conjecture's
   *inputs*; the theorem must **derive** its conclusion from them. A
   class that carries the block's own conclusion as a field, with a
   "theorem" that merely projects it (`:= ctx.claim_foo`), is a vacuous
   self-assuming projection — it satisfies the propagation audit (the
   cone *is* class-axiomatised) yet **fails `proof-statement-integrity`**
   (the Lean does not *derive* the `.md` claim). Restructure so the
   class carries the genuine sub-hypotheses / proof-chain steps and the
   theorem composes them (e.g. carry the two directions of an iff as
   hypotheses, derive it by `Iff.intro`). Verified exemplar:
   [`QOU/FluidDynamics/q_bkm_criterion.lean`](../../folio/quantum-observable-universe/lean/QOU/FluidDynamics/q_bkm_criterion.lean).

When all five hold, the block represents a *rigorous conditional
result* — fully verified by Lean modulo a single, named,
class-axiomatised conjectural input. This pattern preserves the
distinction between rigorous-conditional and unproved-conjecture
content.

**Base ring (§7c) for conditional-class fixes.** Keep the class and
theorem over a generic `{R : Type*} [CommRing R]` — never `ℝ` unless an
archimedean construct (ordering `0 < q`, `Real.sqrt`, `Real.log`, …) is
genuinely required, and place that specialisation *after* the
substrate→archimedean wall. In particular do **not** import a chapter
`Shared` module that transitively pulls in `Mathlib.Data.Real.Basic`
(e.g. `QOU.Shared.SobolevHkRegularity`) when `Mathlib.Algebra.Ring.Defs`
suffices. Archimedean setup hypotheses that the statement does not use
(e.g. `0 < T`, `1 < q`) are **dropped** from the generic class, not
coerced into `ℝ`. Verify per-module with `lake build -R <Module>` (the
whole-library `lake build QOU` is red on pre-existing failures and is not
the gate).

**Audit treatment.** The `conjectural-propagation` audit
(`folio-assistant/content/pipeline/conjectural-propagation-audit.ts`) reports such
blocks separately as **conditional-on-class** rather than as
violations. To opt a block into this status, ensure its Lean
declaration contains a class hypothesis matching one of the
conjectures in its transitive `uses[]` cone, and confirm the
narrative banner. The audit script will detect the pattern and
classify the block accordingly.

**Definitions and conjectures (clarification):** The propagation
rule above applies to **provable claims** (`theorem`, `proposition`,
`lemma`, `corollary`). It does **not** force `definition` blocks to
become conjectures even if their `uses[]` includes a `conj:` label.
A definition names a construction; whether the named construction
is "the right one" may itself be a conjecture, but the act of naming
is not a logical claim.

However:

- A `definition` whose well-formedness genuinely depends on a
  conjecture (e.g. defining "the unique X with property P" when P's
  uniqueness is conjectural) **should** carry an explicit narrative
  note in its `.md` flagging the conjectural backing, and should
  cite any computational witnesses available
  (`computations/*.witness.json`) so empirical
  support is discoverable from the manifest.
- Any `theorem`/`proposition`/`lemma`/`corollary` whose `uses[]`
  cites such a definition **does** trigger propagation — it is
  downstream of the conjecture transitively. Track the chain via the
  definition.

Audit note: the `proof-gap-audit` skill must apply §I of its
checklist (conjectural propagation) only to provable kinds. Flagging
a definition as a propagation violation is a false positive (we have
seen this hallucinated by sub-agents). Compute the transitive cone
from any provable block; if it touches a `conj:` via any path
(including through definitions), demote the provable block.

**Lean formalization of conjectures:** Conjectures *can* (and should,
when feasible) have `.lean` files.  The convention is:

1. **The conjecture itself** is axiomatized as a Lean `class` with
   fields encoding its content.  The `sorry` in any instance is
   understood as **conjecture**, not missing proof.

2. **Downstream conjectures** (conditional on the upstream conjecture)
   take the upstream class as a `[instance]` hypothesis and prove
   the conditional result: "if the conjecture holds, then..."
   These downstream proofs are **fully verified** by Lean — the
   only unproved input is the class instance itself.

3. **The dependency chain** is visible in Lean: definitions →
   conjecture (axiom class) → downstream conjectures (conditional
   theorems).

Example pattern:
```lean
-- The conjecture (sorry = conjecture)
class MyConjecture (M : Type*) where
  functor : FooData M → BarData M
  compatibility : ∀ x, ...

-- Downstream conjecture: proved conditional on MyConjecture
theorem downstream_result {M : Type*} [MyConjecture M]
    (x : FooData M) : ... :=
  MyConjecture.compatibility x
```

#### §3b-tax — Primary vs dependent conjectures (taxonomy, derived)

Every conjecture carrier is exactly one of two kinds. **The kind is
*derived* from the Lean type — not hand-tagged** — because the
dependency is already encoded in the signature's binders:

- **Primary conjecture** — an open problem that is *not* downstream of
  another conjecture (a *root*): its signature takes **no** other
  conjecture class as a hypothesis.
- **Dependent conjecture** — a statement that holds *if* a primary (or
  another dependent) conjecture holds. It is stated conditionally — "if
  the primary conjecture is true, then …" — by taking the primary's
  class as an explicit `[Instance]` hypothesis (the §3b-cond pattern).
  That `[Instance]` binder **is** the dependency edge.

Because the edge lives in the type, `lean-vacuity-axiom-audit.ts`
computes the primary/dependent split as a graph over instance binders
(`classifyConjectures`) and records it in the audit witness
(`conjecture_graph`). **You do not annotate primary-vs-dependent** — the
compiler already knows it. (An optional `-- @conjecture: primary`
comment may be added for human readers; it is documentation only and is
not required or enforced.)

A dependent conjecture written as a *flat, unconditional* assertion is
**wrong**: it silently smuggles the primary conjecture in as if it were
established. Always thread the dependency through the type:

```lean
class PrimaryConj (M : Type*) : Prop where
  content : ∀ x : Real, 0 < x → ∃ y : Real, 0 ≤ y ∧ y ≤ x   -- real content, not `True`

-- WRONG — stated unconditionally, hides its dependence on PrimaryConj
-- (the audit classifies it as primary because nothing in the type says
--  otherwise — the dependency is lost):
class DependentBad (M : Type*) : Prop where
  consequence : ...

-- RIGHT — conditional on the primary (`if PrimaryConj then …`); the
-- `[PrimaryConj M]` binder is the derived dependency edge:
class DependentGood (M : Type*) [PrimaryConj M] : Prop where
  consequence : ...
```

**The carrier must assert something.** A conjecture axiomatised as an
**empty** marker `class C : Prop` (no fields) asserts *nothing* — any
`instance : C := ⟨⟩` discharges it, so a downstream `[C]`-conditional
"theorem" proves nothing modulo `C`. Likewise a `structure`/`class`
whose docstring *promises* defining properties (positivity,
archimedean smallness, …) while encoding only a weak `≠`
non-triviality under-delivers on its own prose. Class fields must carry
the conjecture's **content** — a parameter-quantified inequality in the
*shape* of the claim (the Round-11 pattern in
[`ConditionalClasses.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BringsSurface/ConditionalClasses.lean)),
never a bare `True` or an empty body. An unproved primary is honestly
represented by a **content-bearing class with no instance** (the open
state); do not fabricate a trivial instance to "close" it.

**Enforcement.** `folio/pipeline/lean-vacuity-axiom-audit.ts` adds
four conjecture-discipline criteria (high-recall candidates,
agent-confirmed like the other vacuity classes). These close the gap
that the proof-anti-pattern detectors structurally miss — an empty or
under-specified carrier has no proof term, no `sorry`, and no `axiom`
to flag, yet asserts nothing:

| Criterion | Severity | Fires on |
|---|---|---|
| `proof-no-empty-prop-carrier` | critical | a `class`/`structure : Prop` with **zero fields** (and no `extends`); opt out a genuine opaque tag with `@marker` |
| `proof-claims-unencoded` | major | a carrier whose docstring **enumerates ≥2 named properties** that are not encoded as Prop fields; **or** (pattern `true-class-field`) a single field typed literally `: True` carrying no content — opt out a genuinely-open opaque field with `@marker` / `opaque marker` |
| `proof-dependent-conjecture-not-conditional` | critical | a carrier whose doc **explicitly claims conditionality** ("conditional on / assuming / given conj:Y") while its signature binds **no** such class — the prose says conditional, the type does not (derived, intent-vs-type mismatch) |

The high-recall trivial-true detector also annotates a `placeholder-true` /
`def-disguised-true` whose docstring carries **theorem-assertion language**
(`**Theorem**`/`**Lemma**`/`**Proposition**`) and is not a conjecture carrier —
*"docstring asserts a provable claim while the Lean concludes `True`"* — the
`q_gl_obstruction_calc` failure mode (a real claim hidden behind a tautology),
which a heuristic-only triage repeatedly mis-called "legit".

**Agent inspection is mandatory, not optional (the ledger).** These criteria are
high-recall *candidates*; the legit-vs-genuine verdict is an **agent** call.
Standalone library `.lean` files have no `<block>.qa.json` sidecar to hold that
verdict, so it lives in a committed **review ledger**
([`docs/audits/lean-vacuity-review-ledger.json`](../../docs/audits/lean-vacuity-review-ledger.json),
schema `lean-vacuity-review/v1`): `--review-ledger` seeds new / file-changed
candidates as `needs-agent`; `--check-ledger` exits 1 unless every non-exempt
candidate carries a **fresh** agent verdict (`genuine` / `legit` / `advisory`)
whose recorded `.lean` sha still matches. A verdict goes stale the moment the
file changes — the machine can flag, only an agent can clear. Workflow +
discipline: [`lean-proof-vacuity-audit.md` §Agent-inspection ledger](lean-proof-vacuity-audit.md).

The primary/dependent split itself is **not a criterion** — it is the
derived `conjecture_graph` in the witness (primary count, dependent
edges). There is nothing to "drain": classification is recomputed from
the Lean each run.

Worked exemplar (the bug that motivated these checks):
[`ReebEpsilon.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/ReebEpsilon.lean)
— `ArchimedeanInfinitesimal` was an empty marker `: Prop` that passed
every existing check; it is now a content-bearing primary-conjecture
class alongside `ReebPositive`, each classified `@conjecture: primary`.

### 3a. Remark authoring convention — no dangling remarks

Every `remark` block must have **formal backing**. The correct
authoring structure is:

```
definition / proposition / lemma / theorem   (.lean: formal statement)
  └→ proof block                             (.lean: formal proof)
       └→ remark block                       (.md: interpretation)
            └→ example / simulator           (concrete instances)
```

**Rules:**

1. **Interpretive remarks** must set `interprets: "prop:foo"` (or
   `"def:foo"`, `"thm:foo"`, etc.) linking to the provable block
   they interpret. The `.md` content provides physical interpretation,
   motivation, or examples — not new mathematical claims.

2. **Glossary remarks** (Ch 8 only) are exempt — they wrap Mathlib
   types and carry the `"glossary"` tag.

3. **Prose blocks** (`prose`) are for pure exposition with no logical
   content (intros, abstracts, transitions). Use `prose`, not `remark`,
   when there is no provable statement behind the text.

4. A remark that makes a **mathematical claim** without `interprets`
   is a **dangling remark**. Resolve by:
   - **Promoting** the claim to `proposition` / `lemma` (with Lean)
   - **Linking** via `interprets` to an existing provable block
   - **Demoting** to `prose` if there is no logical content

5. **Ambiguous physics terms** (energy, force, particle, degeneration,
   etc.) in remark `.md` files must reference the corresponding
   categorical definition via `uses[]`. Physics terms without
   categorical backing are flagged by the `remark-audit` skill.

**Audit tool:** `cd content && bun run pipeline/find-dangling-remarks.ts`

**Constraint rules:** `remark-interprets` (warns on missing
`interprets`), `interprets-resolve` (errors on broken reference).

### 5. Tactic strategy (try in order)

| Goal pattern | Try first | Then try |
|---|---|---|
| Algebraic identity (`x = y`) | `ring` | `field_simp; ring` |
| Non-negativity (`0 ≤ x`) | `positivity` | `linarith` |
| Numeric (`x < y`) | `norm_num` | `linarith` |
| Definitional equality | `rfl` | `unfold …; rfl` |
| Diagram / naturality | `aesop_cat` | `slice_lhs`, `slice_rhs` |
| Anything else | `simp` | `aesop` |

### 6. Use MCP tools, not shell commands

| Task | Use this | Not this |
|---|---|---|
| Check errors | `lean_diagnostic_messages` | `lake build` + parse |
| Read goal state | `lean_goal` | Python scripts |
| Search Mathlib | `lean_leansearch` / `lean_loogle` | grep Mathlib source |
| Try tactics | `lean_multi_attempt` | edit-build-repeat |
| Axiom audit | `lean_verify` | manual inspection |

### 7c. Base ring convention: generic `R` vs. archimedean `ℝ` (STRICT)

Every Lean declaration that holds in a generic commutative ring must
be stated over a **type variable** — never silently specialised to `ℝ`.
The substrate-to-archimedean wall is the structural cut: a definition
or theorem that uses any of `Real.sqrt`, `Real.rpow`, `Real.log`,
`Real.exp`, `Real.cos`, ordering predicates (`0 < q`, `q < 1`),
`linarith`, or any other archimedean-specific construct **must**
declare its types as `ℝ`. Everything else — categorical content,
algebraic identities, q-deformation combinatorics, Wenzl / Hecke /
Hoefsmit structural data — uses a generic `{R : Type*}` parameter
with the weakest typeclass that admits the construction:

| Construction | Typeclass | Example |
|--------------|-----------|---------|
| Polynomial identity | `[CommRing R]` | `theorem foo (x : R) : (x + 1)^2 = ...` |
| Inverse / `x⁻¹` | `[CommRing R]` with a unit | `(q : Rˣ)`, `IsUnit q`, or `q qi` with `q * qi = 1` |
| Negative-integer powers `x^(n : ℤ)` | `[CommRing R]` with a unit | `(q : Rˣ)`, `((q ^ contentSum λ : Rˣ) : R)` |
| Square root / radical | `ℝ` | `noncomputable def hoefsmitB (q : ℝ) := …` |
| Ordering `0 < q` | `ℝ` (or `[LinearOrderedField R]`) | `theorem bar_inv (q : ℝ) (hq : 0 < q) : …` |
| `Real.cos`, `Real.exp`, … | `ℝ` | `noncomputable def alpha_N1 (q : ℝ) := Real.cos …` |
| CODATA / experimental value | `ℝ` | `noncomputable def codata_proton_MeV : ℝ := 938.272` |

**When in doubt, start generic.** Refactoring `ℝ`-specialised code to
generic `R` later is cheap (parameter sweep); refactoring generic-`R`
code to `ℝ` when an archimedean construct lands is also cheap (drop
the parameter). What is *not* cheap is the downstream code that
inherits the wrong specialisation and accretes archimedean assumptions
silently. Prefer the more general signature at the point of authoring.

**Ring first; a field only where the argument needs one (STRICT, owner 2026-12-07).**
Owner, on the generic-q Schur–Weyl PR: "change over all... this is part of strangulation
milestone" / "should have been done this way in first place, why not? update skills/processes"
/ "QOU preference". The table row "Inverse ⇒ `[Field R]`" is **not** a licence to state a
whole file over a field. Before writing a `[Field K]` binder:

1. State the structural result over `{R : Type*} [CommRing R]`. Write an inverse as a unit
   (`q : Rˣ`, `IsUnit q`, or a pair `q qi` with `q * qi = 1`, as `QuantumGLJantzen` does),
   never `q⁻¹` in a field.
2. Where the proof needs something a ring lacks, turn that thing into a **named hypothesis
   of the ring theorem**: semisimplicity, a Wedderburn split `A ≃ₐ[R] Π λ, Matrix _ _ R`, a
   unit determinant, or a nonzero quantum integer as `IsUnit`. Then discharge that
   hypothesis over a field in a separate, small instantiation lemma.
3. Dimension counting (`finrank`, ranks, "dim A ≤ dim B so equal") is the usual reason a
   proof is a field proof. Keep it in the instantiation layer. Don't let it decide the
   signature of the main theorem.
4. Each `docs/audits/base-ring-exceptions.json` entry must say **why the ring statement
   fails**, with an example over a ring (ℤ[q,q⁻¹], a root of unity, a non-domain). "The
   proof uses dimensions" is not a reason. Strangler crossings with no such reason are
   refactored before merge.

Why this rule exists: the 2026-12-07 double-centraliser work was first written over
fields, following the field-based APIs it built on, and its base-ring crossings went into
exceptions instead of being designed away. Field-first signatures spread downstream and
cost the strangulation milestone a refactor later.

**Proofs already over a field are reproved over a commutative ring (STRICT, owner 2026-12-23).**
Owner: *"If a proof is over a field, reprove COMMRING r"*. The ring-first rule is not only
for new files. When you touch a file with a `[Field K]` binder, restate it by steps 1 to 3
above, and keep the old name when the new statement contains the old one. "It fails when
`[Field K]` is replaced by `[CommRing K]`" describes the old proof, not the theorem, so it
is not a reason for an exception. If the statement is false over a general ring, prove it
under the weakest hypotheses that make it true, and give the counterexample in the exception
entry.

**No fractions in a ring statement; use divided powers (STRICT, owner 2026-12-07).**
Owner, 02:09:57Z: *"Yes ... No fractions.  Lots doing divided powers.   Follow corpus"*.
Integer literals `(2 : R)`, `((3 : ℕ) : R)` are available over any `CommRing R` and
state identities like `[2]_q = q + q⁻¹` (with `q` a unit) cleanly. A rational constant
such as 1/2, 3/8 or 2/3 is **not**: do not bring it in as `⅟2`, `[Invertible 2]`,
`Ring.inverse 2` or `((p / q : ℚ) : R)` (which needs a division ring anyway). Clear the
denominator, or state the quantity as a divided power (`x^[n] = xⁿ/n!` as the corpus's
`MathlibExt/DividedPowerHurwitzRing.lean` and the q-divided-power files do), and follow
the divided-power conventions already in the corpus. The `divided-power` strangler
ratchet ([`strangler-guard`](strangler-guard.md)) holds the line.

**Measured values never enter a formal proof** (`req:content-lifecycle#no-measured-values-in-proofs`;
the owner is a mathematician). The CODATA row of the table above is for a labelled
input definition behind the archimedean wall, read only by compute and witnesses;
no theorem's hypotheses or proof may use it.

**Archimedean specialisation** — when a generic-`R` block needs to
specialise to `ℝ` for a numerical evaluation (e.g. computing the
substrate `q ≈ 1.1097`), the specialisation lives in a *separate*
file under `descartes-universe/` or `observations/` and consumes the
generic result via a `(R := ℝ)` instantiation. The generic block
itself stays in `braids-and-knots/` or `quantum-observable-universes/`
without ever mentioning `ℝ`.

See `notation/notation-collisions.md §Base ring convention` for the
notation-table entry and the §7c row in this rule's table.

### 7e. One archimedean step per transcendental file (STRICT, owner 2026-12-04)

Owner (Carl, 2026-12-04): "i want transcendal results leaned up and their lean proofs
strangled individually"; "each thing in transcendal should reduce to one single
transcendal statement ... restated in surreal/qou/q-tower algebraically/formally until
archimedan functor"; card "Build the tiny-Transcendental layout: one ℝ realisation, named
bridges, everything else on cuts" (chosen 2026-12-04 20:34Z). Keep this in mind **while
drafting**, not as a cleanup:

1. **State on cuts first.** A transcendental quantity is a q-tower (an `AdicCut` over a
   commutative ring: the finite places, located for free) realised in an ordered field with
   one explicit tail rate: `QOU.Core.ArchimedeanStep.AdelicStep`. Its cut is located by a
   theorem (`AdelicStep.located`), not by `[Coev]`. Write the result as "for every located
   cut satisfying the tower relations, P", in Core.
2. **The real place is used once.** `QOU/Transcendental/Realisation/CutRealisation.lean`
   gives every located cut over `ℚ` its unique real point (`realise`, `value`,
   `tendsto_realise`). Do not re-prove completeness elsewhere.
3. **Naming bridges are isolated.** Identifying a Mathlib function with a cut
   (`Real.exp x = value (expStep x)`, likewise log, π, Γ, ζ, Li_s, θ, Φ_b) goes in
   `QOU/Transcendental/Bridges/<Family>/<Function>.lean`, one file per function. The family
   folders are `Periods/` (π, log, ζ(n), MZVs, Li_s, Catalan, volumes, KZ coefficients),
   `Exponential/` (exp at algebraic points, e^π, θ, Bessel, γ), `Gamma/` (Γ at rationals)
   and `Liouville/` (encoding numbers). Factorial (divided-power) denominators in a T2 tower
   give exponential periods; harmonic denominators Σ zⁿ/nᵏ give periods. Bridges are their
   own sub-KG: only another bridge or the root imports them.
4. **Everything else in `QOU/Transcendental/` names its one archimedean statement** in the
   module docstring, `Archimedean step: T1|T2|T3 <decl>`, and keeps nothing algebraic:
   - T1: continuing a divided-power index from ℕ to ℂ (Bohr–Mollerup). At a rational index
     it is a T2 tower (Gauss product), so T1 is only holomorphy in a complex variable;
   - T2: an integer-index divided-power tower summed at a point, with a rate;
   - T3: a cited geometric or measure identification (volume as an integral, Čech ≅
     singular, moment determinacy).
5. **Algebraic lemmas go to Core over a commutative ring** (ordered ring for signs), and the
   old name is kept with `export` (example: `QOU/Core/MatrixPolynomialConj.lean`).
   Do not prove an algebraic statement through ℝ for convenience (`positivity` on a
   polynomial, `Real.sqrt` for a square root of an algebraic number, exp/log inverse
   identities): that is "algebraic statement, analytic proof" debt.

Gate: `scripts/transcendental-per-theorem-audit.py --check` (lean-qa `transcendental-per-theorem`,
strict ratchet, merge-time warning like every strangler; diff-scoped by
`strangler-ratchet-diff.py`). `--triage` lists convenience vs genuine analytic proofs.

### 7d. Universe conventions (STRICT) — pinning universe-carrying structures

A structure/class with a `Type*`-valued **field** (e.g. `fibreAt : M →
Type*`, `carrier : Type*`) is *universe-carrying*: every occurrence in a
signature elaborates with a fresh universe metavariable, and a theorem
header is generalized **before** its body elaborates. Two binders
mentioning the same universe-carrying type therefore get *distinct
rigid* universes, and the body fails with
`QLocalSystem.{u_1,u_4} ≠ QLocalSystem.{u_1,u_2}`-style mismatches.
(Incidents: `Torsion/MassGap` repaired in PR #2094;
`QGeometricLanglands` repaired in PR #2125, where these rules were
surveyed and drafted.)

- **U1 — default stays `Type*`.** Leaf declarations whose types appear
  in only one binder keep `Type*`; no churn.
- **U2 — universe-carrying structures get named universes at authoring
  time.** Any structure/class with a `Type*`-valued field that is
  consumed by another structure, a class field, or a multi-binder
  theorem declares `universe u v …` and pins the field
  (`fibreAt : M → Type v`). Glossary (Ch 8) wrappers exempt.
- **U3 — tie at use sites.** A signature mentioning a universe-carrying
  type in ≥ 2 binders (instance + argument, or two arguments) whose
  body relates them must tie the universes explicitly
  (`[FibreFunctorRigidity.{u, v} M]` +
  `(es es' : QHeckeEigensheaf.{u, v} M)`).
- **U4 — ∃-repackaging as the lighter alternative.** When the relation
  is existential anyway, restate à la `MassGap`
  (`∃ ymg, ymg.q = q ∧ ymg.transferMatrix = tm`) so unification happens
  inside one binder; record which pattern was used in the docstring.
- **U5 — never positional-apply `.{…}` to an unpinned declaration.**
  Auto-bound universe order is an elaboration artifact; pin the
  declaration first, then apply.
- **U6 — naming.** `u` = base/manifold type, then `v, w, x` in order of
  first appearance for fibre/carrier families (matches
  `CategoricalFoundations`' `QuantumUniverse.{u, v} k` idiom and
  `QGeometricLanglands`).

Recorded 2026-06-11 per owner instruction on PR #2125; pending
refinements from the Gemini discussion round there land as edits to
this section.

### 8. File hygiene

- Never commit `.lake/`, `lake-packages/`, or `build/`.
- **Pin external dependencies to commit hashes** in `lakefile.toml` —
  never use branch names (`main`, `master`) or version tags (`v4.16.0`).
  Mathlib version numbers ≠ Lean version numbers; tags can resolve to
  unexpected toolchain versions.
- **All deps must agree on the same `lean-toolchain`**. Before adding or
  updating a dep, check `cat .lake/packages/<dep>/lean-toolchain` for
  every package. If any disagree, find compatible versions first.
  See `formalizer.md § Adding New Dependencies` for the full procedure.
- To recover from broken `.lake/`, use `mv .lake /tmp/...` (not `rm -rf`).
- Keep imports minimal — only import what the file actually uses.
- The `.lean` sibling file must share the same root name as its `.ts`/`.md`
  siblings (e.g., `rigid-monoidal-category.lean`).
