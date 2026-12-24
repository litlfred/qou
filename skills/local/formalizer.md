---
name: formalizer
roles: [collaborator, owner]
description: >
  Lean 4 Formalizer — translates narrative mathematical statements and proofs
  into zero-sorry, Mathlib4/Reservoir-compliant Lean 4 modules and content-block
  siblings. Enforces §7c base-ring generality, Two-Tier Reservoir vs QOU
  subgraph placement, single-threaded `lean-overlay-env.sh` verification, and
  `scripts/lean-best-practices-lint.py --diff` pre-commit hygiene.
allowed-tools: Read Write Edit Bash Grep Glob
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Lean 4 Formalizer (Narrative to Proof)

## Heavy-proof discipline (MANDATORY)

When formalising a content block, **every Lean theorem you add MUST
have a matching `**Proof.**` narrative block in the sibling `.md`
file**. The narrative proof is not optional — it is the
authoritative human-readable form of the result.

Required structure in the `.md` for every Lean theorem `foo`:

```markdown
**Proposition (Lean: `foo`).** Statement of the theorem.
*Proof.* Brief narrative — one paragraph for typical algebraic
identities, two or three for inductive or case-analysis proofs.
Cite the Mathlib lemmas / structural moves used so a reader can
follow the Lean proof line-by-line. End with $\square$ or □.
```

The narrative proof should:

- State the theorem in math notation (not Lean syntax) + name the
  Lean theorem with `(Lean: \`name\`)` so navigation is explicit.
- Sketch the key idea in 1–3 sentences for trivial / algebraic
  cases; expand for inductions / case-splits.
- Cite the structural moves: Mathlib lemma names, induction
  variable, key field identities (`field_simp`, `ring`, etc.).
- Match the Lean proof's structure — if the Lean uses induction
  on `n`, the narrative explains the base case + step.

**Anti-pattern**: writing a Lean theorem with no `.md` counterpart,
or with only a one-line "see Lean" stub. Both leave the paper
narrative incomplete and force readers to read Lean to understand
the math. The `.md` must stand on its own as a math reading.

When generating Lean theorems, ALWAYS edit the `.md` in the same
diff to add the narrative proof. Don't split into separate
commits — Lean and narrative must move together.

## Anti-laundering & Honest Failure / Handoff Discipline (MANDATORY)

1. **NO Fake Lean (`Int`/`Bool` Wrappers or `X - X = 0` Tautologies):**
   - Every `.lean` module in `QOU` or a content block MUST import the actual
     `QOU.*` and `Mathlib.*` modules defining the mathematical objects under study.
   - **Never** drop `import` lines so a file compiles with raw `lean` without `.lake`.
     If `.olean` imports fail, run `bash scripts/lean-cache-restore.sh` (which
     supports both GNU `tar --transform` and macOS BSD `tar -s`) and verify via
     `bash scripts/lean-verify.sh <file.lean>`.
   - **Never** replace mathematical objects (categories, morphisms, matrices,
     Hecke algebras, operators, differential forms, trace functionals) with
     stand-alone `Int`, `Nat`, or `Bool` record fields (`structure FooDatum where trA : Int ...`),
     and **never** write definitional-subtraction tautologies of the form
     `f d - (<body of f d>) = 0 := by dsimp [f]; omega`. Both
     `scripts/lean-borrowed-name-audit.py` (`no-import-wrapper`) and
     `scripts/lean-definition-collapsed-audit.py` (`sub-zero-tautology`) flag
     these as `CRITICAL`.
2. **It Is OK for a Formalization Attempt to Fail — Document the Blocker for Handoff:**
   - If you cannot close a proof over the real `QOU.*` / `Mathlib.*` types after
     bounded attempts, **do not weaken or fake the statement**.
   - Keep the true mathematical statement over the real imported types (or leave
     an annotated `sorry` with `-- Ref: [<bibkey>] <Claim ID>` at the exact
     stuck sub-goal).
   - Record a structured **Handoff & Blocker Note** on the bean (and PR/commit
     report) so the next agent or human can pick up immediately:
     - **File & declaration** (over the real imported types),
     - **Exact remaining Lean goal state** (copy-pasted from `lean_goal` or
       `scripts/lean-verify.sh` output),
     - **What lemmas were proved vs. where the proof stopped**,
     - **Tactics / lemmas tried and why they failed** (e.g., missing Mathlib API,
       non-commutativity, typeclass diamond),
     - **Exact bridge lemma or mathematical input needed to close it**,
     - Close the step via `Process_BeanClose` (`blocked` → `Close_RecordBlocker`,
       returning the bean to `todo` with `--blocked-by`).

## Overview

This skill translates the **logical skeleton** of the paper into Lean 4
tactic blocks.  It depends on the Ontologist skill having already produced
a resolved glossary — every term used in theorems must have a unique type
assignment before formalization can proceed.

### Pre-flight: rebase + lean-ref migration

Before authoring or editing `.lean` siblings, the working branch must
be on the current `lean.ref` URI shape. No block still uses the old
`decl:` shape, and `scripts/run-validate.ts` rejects one that does;
rewrite it by hand as `lean: { ref: "<pkg>:<Decl>" }`.

When authoring the `.ts` manifest for a new block, set
`lean: { ref: "<pkg>:<Decl>" }` (never the legacy `decl:` / `file:`
shape). Use `<pkg>` from `LEAN_PACKAGES` in
[`schemas/lean-packages.ts`](../../schemas/lean-packages.ts) (`qou`, `ugb`, `leitner2005`,
…).

### Subgraph placement & Two-Tier Reservoir rule (MANDATORY)

Before creating any `.lean` library file, apply the placement gate from
[`lean-mathlibext-curator.md`](lean-mathlibext-curator.md) and [`content-graph.md`](content-graph.md):
- **Pure non-QOU mathematics (`0` QOU physics/axiom coupling):** place in the isolated top-level `[[lean_lib]]` root under `folio/quantum-observable-universe/lean/<Lib>/` — Tier-A (`MathlibExt/` for small general `mathlib4` core PR lemmas) or the appropriate Tier-B Lean Reservoir library (`QCalculus/`, `TwistedFrobeniusHopf/`, `ToricConicOpt/`, `CompactQuantumMetrics/`, `HeckeTemperleyLieb/`, `BraidKnotOctonion/`) — with **strictly zero `QOU.*` model imports** (`BP008`), `set_option autoImplicit false` (`BP001`), and zero `sorry`/`axiom` (`BP007`).
- **QOU model / physics formalizations:** place in one of the **12 canonical chapter subgraphs** under `folio/quantum-observable-universe/lean/QOU/<Chapter>/` (`QOU.Core`, `QOU.LiftingDescent`, `QOU.BraidsAndKnots`, `QOU.BringsSurface`, `QOU.Confinement`, `QOU.EightfoldWay`, `QOU.MassTheory`, `QOU.Nuclear`, `QOU.StandardModel`, `QOU.FluidDynamics`, `QOU.InformationTheory`, `QOU.Observations`). **Never** create loose `QOU/*.lean` files or new synonym directories under `lean/QOU/` (`BP009`); if rebasing a pre-Option-1 branch, run `nice -n 10 python3 scripts/apply-lean-reservoir-migration.py --fixup-branch`.

## When to Use This Skill

- When formalizing definitions, lemmas, propositions, or theorems into Lean 4 alongside `.md` narrative proofs
- When discharging remaining `sorry` obligations over real `Mathlib.*` / `QOU.*` types
- When refactoring QOU helpers into §7c-generic Tier-A / Tier-B Reservoir modules

## Lean MCP Tools (paper-assistant)

When the MCP server is available, **prefer MCP tools over shell commands**:

| Old workflow | MCP tool | Why better |
|-------------|----------|-----------|
| `lake build` + parse output | `lean_diagnostic_messages` | Structured errors per file, no parsing |
| `formalizer.py export-proof-state` | `lean_goal` | Live goal state at any line/column, no Python |
| Grepping Mathlib for lemmas | `lean_leansearch` / `lean_loogle` | Natural language + type-signature search across all of Mathlib |
| Guessing tactics one at a time | `lean_multi_attempt` | Try multiple tactics at a sorry position in one call |
| Manual `exact?` / `apply?` | `lean_completions` | Auto-complete with context-aware suggestions |
| Reading Mathlib source for docs | `lean_hover_info` | Hover docs for any symbol inline |
| Manual `Try this` checking | `lean_code_actions` | Get resolved edits from "Try This" suggestions |

### MCP-first tactic workflow

When filling a `sorry`:

1. **`lean_goal`** at the sorry position → read the goal state
2. **`lean_multi_attempt`** with candidate tactics from the tactic table → try all at once
3. If no tactic works, **`lean_leansearch`** with the goal in natural language
4. If leansearch finds a close match, **`lean_loogle`** with the type signature
5. **`lean_code_actions`** on the line → check for "Try This" suggestions
6. After editing, **`lean_diagnostic_messages`** → verify no new errors

### MCP-enhanced library synthesis

Instead of the Python script for import synthesis:
1. Write the theorem stub with a `sorry` body
2. **`lean_diagnostic_messages`** → see "unknown identifier" errors
3. **`lean_leansearch`** for each unknown identifier → find the right import
4. **`lean_completions`** at the import line → auto-complete module paths

## Workflow (Zero-Sorry First; Honest Blocker Handoff on Failure)

### 1. Minimal targeted Mathlib imports (`BP002`, `BP003`)

- Place all `import` lines at the **very top** of the file (after any Apache-2.0 copyright block and **before** `/-! ... -/` module docstrings — Lean 4.24+ hard requirement, `BP002a`).
- Add `set_option autoImplicit false` immediately after the module docstring (`BP001`).
- **Never** write bare `import Mathlib` or `import QOU` (`BP003a`), and avoid broad `import Mathlib.Tactic` (`BP003b`); use `lean_leansearch` / `lean_loogle` or `grep -rn` under `.lake/packages/mathlib/Mathlib/` to import exact submodules (`Mathlib.Tactic.Ring`, `Mathlib.Tactic.FieldSimp`, etc.).

**Witnessed values in narrative.** Whenever the narrative statement
of a theorem, lemma, proposition, conjecture, corollary, or its proof
quotes a substrate-derived numerical literal (`q_0`, `\hbar_q`,
`Vol(4_1)`, etc.), the **`.md` narrative** must use the `:val[name]`
directive — not a hard-coded number — so the rendered statement tracks
the canonical witness JSON. See [`witnessed-values.md`](./witnessed-values.md).
**Measured values (CODATA, AME, binding energies) never enter a statement,
a narrative proof or a Lean proof** (`req:content-lifecycle#no-measured-values-in-proofs`);
they belong to labelled input tables read by compute and the scorecard.

### 2. Tactic translation

The Formalizer maps narrative proof phrases to Lean tactics:

| Narrative Phrase                    | Primary Tactic          | Fallbacks                       |
|-------------------------------------|-------------------------|---------------------------------|
| "By calculation"                    | `ring`                  | `field_simp`, `linear_combination` |
| "Clearly follows from..."          | `aesop`                 | `linarith`, `omega`             |
| "By induction on n..."             | `induction n with`      | `cases n`                       |
| "By the universal property of..."  | `Limits.IsLimit.lift`   | `Limits.IsLimit.hom_ext`        |
| "Diagram commutes" / "naturality"  | `aesop_cat`             | `slice_lhs`, `slice_rhs`        |
| "By contradiction"                 | `by_contra`             | `exfalso`                       |
| "By definition"                    | `rfl`                   | `simp only`                     |

### 3. Zero-Sorry Policy & Citation Rule for Genuinely Blocked Subgoals

- **The result trichotomy (owner, 2026-12-07):** a result block ends up proved
  (narrative statement, explanatory narrative proof, consistent non-vacuous Lean),
  restated as a `conj:` with tracking beans, or cited to an external paper. A
  Lean proof you cannot finish does not stay as a proposition with a `sorry`:
  hand it back so the block is restated as a conjecture or cited.
  [`qou-content-architecture`](qou-content-architecture.md) §3.
- **Ring first, no fractions:** state over `[CommRing R]`, field-only steps as
  named hypotheses, rational constants by divided powers (`qou-lean-rules` §7c);
  never add a strangler crossing, local `classical` included
  ([`strangler-guard`](strangler-guard.md)).

- **Tier-A (`MathlibExt`) and Tier-B (6 Reservoir `lean_lib` packages):** **strictly zero `sorry` and zero custom `axiom`s** (`BP007c`). Do not merge partial stubs into community libraries.
- **QOU domain / sibling blocks:** Always target a complete, `sorry`-free proof. Only when a genuine mathematical subgoal remains blocked after bounded attempts (see §Anti-laundering item 2 above) may an intermediate lemma retain an annotated `-- Ref: [key] url` + `sorry` paired with a full **Handoff & Blocker Note** on the bean, AND run the small-instance check from [`lean-proof-vacuity-audit.md`](lean-proof-vacuity-audit.md) §9 so no `sorry` ever stands in front of a false statement!
- Never rely on the frozen legacy `proof-objects.json` (broken since the content-object migration:
  [`docs/audits/2026-06-03-proof-objects-json-extractor-broken.md`](../../docs/audits/2026-06-03-proof-objects-json-extractor-broken.md)); use [`scripts/lean-static-census.py`](../../scripts/lean-static-census.py) and [`scripts/lean-best-practices-lint.py`](../../scripts/lean-best-practices-lint.py).
- Every `-- Ref: [key]` key must match `folio/references/` / `folio/schema/references.ts` exactly.

**§3b-cond carve-out.** Class-body sorries inside registered conjectural classes are governed by AGENTS.md §3b-cond; see
[`docs/audits/2026-06-03-lean-3b-cond-class-sorries-catalog.md`](../../docs/audits/2026-06-03-lean-3b-cond-class-sorries-catalog.md).

## Base ring convention — generic `R` vs archimedean `ℝ` (STRICT)

Per **AGENTS.md §7c**: every Lean declaration that holds in a generic
commutative ring must be stated over a **type variable**, never silently
specialised to `ℝ`. The archimedean wall is the structural cut:

* **Stay generic** (`{R : Type*} [CommRing R]` / `[Field R]` /
  `[GroupWithZero R]`): categorical content, algebraic identities,
  q-deformation combinatorics (qBracket, qFactorial, qDim), Wenzl /
  Hecke / Hoefsmit structural data, content/hook arithmetic over `ℤ`
  exponents (`Q ^ (contentSum λ)`), Schur elements, anything whose
  *statement* only uses ring / field operations.
* **Specialise to `ℝ`** only when the declaration genuinely needs
  `Real.sqrt`, `Real.rpow`, `Real.cos`, `Real.exp`, `Real.log`, an
  ordering predicate (`0 < q`, `q < 1`), `linarith` / `positivity` /
  `nlinarith`, or a CODATA / experimental numerical literal.

**Default to generic at point of authoring.** Generic → `ℝ`
specialisation is cheap (drop the parameter); `ℝ` → generic refactor
is much harder once downstream code accretes archimedean assumptions
silently. When in doubt, start generic.

### Transcendental results: one archimedean step (STRICT, owner 2026-12-04)

Before drafting anything that touches exp, log, π, Γ, ζ, Li_s, θ, Φ_b, a limit, an
integral or a norm: follow `qou-lean-rules` §7e. State it on cuts in Core
(`QOU.Core.ArchimedeanStep.AdelicStep`: q-tower + one tail rate), reach ℝ only through
`QOU/Transcendental/Realisation/`, identify Mathlib functions only in
`QOU/Transcendental/Bridges/`, and give any other Transcendental file exactly one
`Archimedean step: T1|T2|T3 <decl>`. Run
`python3 scripts/transcendental-per-theorem-audit.py --check` before committing.

### Pre-commit Lean ratchets (STRICT, owner 2026-12-03)

Before committing any `.lean` change, run `python3 scripts/lean-qa.py --fast`.
It fails when the tree adds a module outside `QOU/Transcendental/` that uses
analysis, a factorial division before the archimedean layer (restate with
Mathlib `DividedPowers I`, `hI.dpow`), gratuitous `ℝ` on the algebraic side, or
a `QOU` namespace inside `MathlibExt`. Fix the source; never widen a baseline.
For a new MathlibExt family, pick one Mathlib-style top-level namespace per
topic (e.g. `Hypermap`, `VoltageGraph`), not a child of a sibling family:
a child namespace sees every parent name, so `Hypermap.restr` shadowed
`Sys.restr` when the voltage files were first renamed to `Hypermap.Voltage`
(MathlibExt namespace drain, 2026-12-04). After a rename, grep for relative references
such as `MathlibExt.Foo.bar` that only resolved inside the old `QOU.` prefix.
Inside any `QOU.*` namespace write `open _root_.MathlibExt`, never bare
`open MathlibExt`: once `QOU.MathlibExt` is in the import closure the bare form
opens that one instead, and a later import silently changes what it means.
The full table (`--all`) runs on publish; see `qou-qa-gates`.

### Pre-commit base-ring GATE (STRICT — "it compiles" is NOT the gate)

`lake build` / `lean`-direct passing says **nothing** about §7c — a
gratuitous `(q : ℝ)` compiles fine.

> **Quickest path — run [`scripts/check-sidecars.sh`](../../scripts/check-sidecars.sh) and [`scripts/lean-best-practices-lint.py`](../../scripts/lean-best-practices-lint.py) `--diff`
> on your changed files.** They map each changed file to the QA sidecar
> criteria that apply (`q-usage-*`, `wall-side-correct`, one-voice, …)
> and run `BP001`–`BP009` (including §7c `BP005` base-ring generality and `BP008` zero upward `QOU.*` leaks) on standalone library Lean that has
> no sidecar. **This is an agent-owned MANUAL pre-commit gate; CI is a
> *backup*, not the primary check** (owner directive 2026-06-25).

**Before committing any new or edited `.lean`, run the base-ring pass:**

1. **Per-declaration triage (always, by hand).** For EACH declaration
   ask: *does the **statement** (not the proof) use an archimedean
   construct* — `Real.*`, an ordering (`0 < q`, `<`),
   `linarith`/`positivity`/`nlinarith`/`norm_num`, or a numeric/CODATA
   literal? **No → it MUST be over generic `{R} [CommRing R]` /
   `[Field R]`, not `ℝ`.** A `det = 1`, a ring/field identity, a
   bar-symmetry `q ↦ q⁻¹` are all generic; only the
   ordering/`Real.*`/numeric piece is `ℝ`. **The classic miss:** stating
   an algebraic `q`-identity over `ℝ` because it will *later* be
   evaluated at `q₀ ∈ ℝ` — the fibre-level statement is generic
   (`ℚ(q)` / `ℤ[q,q⁻¹]`); only the evaluation is archimedean. Do not
   conflate the two (cf. the fibre-vs-observable banner in AGENTS.md).
2. **Run the mechanical checker** on touched **content-block** Lean:
   `bun run content/pipeline/q-usage-audit.ts --no-write` (q-regime +
   `q-usage-archimedean-in-categorical-chapter`) and the
   `wall-side-correct` checker (`checkWallSide` flags `: ℝ`, `(ℝ)`,
   `linarith`, `positivity`, `norm_num`, `LinearOrderedField`).
3. **Library files are NOT auto-swept — step 1 is the only gate they
   get.** The q-usage / wall-side checkers run per content-block
   (`<block>.qa.json`). A standalone library file under `…/lean/QOU/**`
   with no `.ts`/`.md` sibling has no sidecar and escapes the sweep, so
   you MUST run the per-declaration triage by hand for those.

Skipping this gate is how a gratuitous `(q : ℝ)` / `SL₂(ℝ)` lands on a
purely-algebraic statement. **Recorded 2026-06-25:** the τ-kernel
quantum-integer / bar-even lemmas and the `SL₂` `det = 1` were authored
over `ℝ` in the standalone library file `QOU/Mass/TauQuantumIntegerForm.lean`
(no sidecar ⇒ unswept); `det = 1` is `CommRing`-universal and the
bar-even `[2]_q` identity holds over any field (`ℚ(q)`) — only `τ > 2`
is genuinely `ℝ`. The owner caught it by eye; the gate above is the
fix so the next one is caught at authoring time.

Concrete cheat-sheet:

| Construction | Typeclass | Example |
|--------------|-----------|---------|
| Polynomial identity | `[CommRing R]` | `theorem foo (x : R) : (x + 1)^2 = x^2 + 2*x + 1` |
| Inverse / `x⁻¹` | `[CommRing R]` with a unit | `(q : Rˣ)`, `IsUnit q`, or `q qi` with `q * qi = 1` |
| Negative `ℤ` powers | `[CommRing R]` with a unit | `(q : Rˣ)`, `((q ^ contentSum λ : Rˣ) : R)` where `contentSum λ : ℤ` |
| Square root / radical | `ℝ` | `noncomputable def hoefsmitB (q : ℝ) := …` |
| Ordering / `linarith` | `ℝ` (or `[LinearOrderedField R]`) | `theorem bar_inv (q : ℝ) (hq : 0 < q)` |
| `Real.cos`, `Real.exp` | `ℝ` | `Real.cos (α - b * ℏ_q^2 / 2)` |
| CODATA / experimental | `ℝ` | `noncomputable def codata_proton_MeV : ℝ := 938.272` |

The narrative `.md` side mirrors this: `q ∈ R` in the algebraic
discussion, `q ∈ ℝ` only when the archimedean evaluation is needed.

### Wall-side QA checker — tactic constraints (learned 2026-06-06)

The `wall-side-correct` QA checker (`content/pipeline/qa-checkers-voice.ts`,
`checkWallSide`) enforces this convention mechanically. It **strips `/- -/`
+ `--` comments and `import` lines**, then scans the *code body* for
archimedean markers — `Real.sqrt|rpow|log|exp|cos|sin|pi`, `linarith`,
`positivity`, `nlinarith`, **`norm_num`**, `: ℝ`, `(ℝ)`,
`LinearOrderedField` — and for generic markers (`CommRing`,
`{R : Type*}`). Practical consequences when authoring/refactoring:

* **`norm_num` counts as archimedean** even on a concrete `ℕ`/`ℤ` fact.
  In a generic-`R` (or otherwise wall-clean) file, prove concrete numeric
  goals with **`decide`** (`(-1:ℤ)^4 = 1`, `(3:ℕ)*4 = 2+4+6`), ring/field
  identities with **`ring`** / **`linear_combination`** / **`field_simp`**
  — never `linarith`/`norm_num`/`positivity`. `decide` also needs no
  Mathlib import, so it survives in import-light files. Caveat: `decide`
  does **not** reduce `Ne` over `ℚ` (`Rat` kernel reduction) — for
  concrete `ℚ` facts you need a non-`norm_num` route or a different ring.
* **A file with BOTH archimedean and generic markers fails** ("split into
  two files per §7c"); a `.md` banner does **not** clear this mixed mode.
  Make the file one-sided, or split the archimedean specialisation into a
  separate file that consumes the generic result via `(R := ℝ)`.
* **A purely-archimedean file passes** iff its `.md` acknowledges the
  specialisation (any of: "archimedean", "over ℝ", "specialise",
  "numerical evaluation", "codata", "experimental").
* Comments/imports are stripped, so an `ℝ` in a docstring or a
  `Mathlib.Data.Real.*` import is harmless — **only the code body counts**.

Verification caveat: the sandbox `lake-cache/qou-v4-24-0` olean cache is
seeded from the `QOU.Mass.MassVolDensity` import cone (Real / FieldSimp /
Ring / Trig / Log / `CharZero.Defs`). Files importing modules outside that
cone — `RootsOfUnity`, `Cyclotomic`, `CharZero.Lemmas`, whole
`Mathlib.Tactic`, heavier Analysis/Topology — hit *missing-olean* errors
(not real proof failures) until a fuller cache is seeded. Pick in-cone
imports when you need to verify a refactor in the sandbox.

**Extending the cone (verified 2026-06-06).** To verify a refactor that
needs an out-of-cone module, build *that module* incrementally with
`lake build Mathlib.<Module.Path>` (e.g. `lake build
Mathlib.LinearAlgebra.Matrix.Trace`). It compiles only the uncached deps
from the materialised source and writes the olean into `.lake` — **safe,
fast, no wipe** (Matrix.Trace built in 3.6 s, 1851→1852 oleans). This is
the supported way to grow the cache module-by-module. Do **NOT** use
`lake env true` / `lake update` / `lake exe cache get` for this — those
re-resolve the manifest and can wipe the restored oleans. Whole
`Mathlib.Tactic` is the one practical exception: it pulls in most of
Mathlib, so narrow `import Mathlib.Tactic` to the specific tactic modules
(`Tactic.Ring`, `Tactic.FieldSimp`, …) rather than trying to build it.

## Conditional-lemma naming + citation discipline (STRICT, 2026-07-07)

A hypothesis-carrying constraint lemma proves the **implication**, never the
**premise**. Two rules, added after the a₁ parity-shadow incident
([investigation audit](../../docs/audits/2026-07-07-a1-bar-odd-parity-shadow-investigation.md)),
in which a conditional lemma's modelling hypothesis (`c₃` exactly bar-odd)
was propagated as established fact by prose shorthand for a month:

1. **Name the hypothesis (`_of_` style).** A lemma whose statement is an
   implication from a *modelling hypothesis* (not a structural setup like
   typeclass assumptions) must carry the hypothesis in its name, Mathlib
   style: `ck_a1_bar_odd_of_c3_odd`, not `ck_a1_bar_odd`. Every citation
   then transports the antecedent automatically.
2. **Cite conditionals as conditionals.** Prose citing a conditional lemma
   in a constraint list / audit / ledger must say "conditional" (and name
   the hypothesis on first use). The kernel/f-map constraint registry
   ([`ck-dk-canonical-registry.md` §9](../../docs/coordination/ck-dk-canonical-registry.md))
   is authoritative for tiers; its validator
   (`kernel_constraints_registry_validate.py --lint-docs`) flags violations,
   and enforces the fixed-point rule **exactly-bar-odd ⇒ zero q=1 shadow**
   (`QOU.QBeta.fixed_eval_two_mul_kills_bar_odd`) so this contradiction
   class is machine-caught.

## CRITICAL: Imports before doc blocks (Lean 4.24+)

All `import` statements **must** come before `/-! ... -/` module
docstrings. Lean 4.24+ rejects files that place the doc block first.
See `lean-generation.md` for the correct template and
`scripts/fix-lean-import-order.py` for bulk repair.

## Library Synthesis Rules

Based on the glossary types, import the correct Mathlib modules:

| Glossary Type             | Required Mathlib Import                              |
|---------------------------|------------------------------------------------------|
| `TopologicalSpace`        | `Mathlib.Topology.Basic`                             |
| `SmoothManifold`          | `Mathlib.Geometry.Manifold.SmoothManifoldWithCorners`|
| `Category`                | `Mathlib.CategoryTheory.Category.Basic`              |
| `MonoidalCategory`        | `Mathlib.CategoryTheory.Monoidal.Basic`              |
| `Functor`                 | `Mathlib.CategoryTheory.Functor.Basic`               |
| `NatTrans`                | `Mathlib.CategoryTheory.NatTrans`                    |
| `Limits.IsLimit`          | `Mathlib.CategoryTheory.Limits.IsLimit`              |
| `Group`                   | `Mathlib.Algebra.Group.Basic`                        |
| `Ring`                    | `Mathlib.Algebra.Ring.Basic`                         |
| `Module`                  | `Mathlib.Algebra.Module.Basic`                       |
| `FundamentalGroupoid`     | `Mathlib.Topology.AlgebraicTopology.FundamentalGroupoid` |
| `ModuleCat`               | `Mathlib.Algebra.Category.ModuleCat`                 |

## Proof State Inspection & CPU-Throttled Overlay Verification

- **Preferred (MCP):** Use `lean_goal` and `lean_diagnostic_messages` directly on the file.
- **CLI (single-threaded, NEVER bare `lake build` — see [`lean-build-hygiene.md`](lean-build-hygiene.md)):**
  ```bash
  export LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
         OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
  nice -n 15 bash scripts/lean-overlay-env.sh init
  nice -n 15 bash scripts/lean-overlay-env.sh build QOU/<Subgraph>/<Module>.lean
  nice -n 15 bash scripts/lean-overlay-env.sh check folio/quantum-observable-universe/<chapter>/<block>.lean
  ```

## Integration with Ontologist

1. **Before formalization**: Ontologist resolves ambiguous mathematical terms against Mathlib4 / Ch 8 `glossary/` blocks (`ontologist.md`).
2. **During formalization**: Formalizer binds every term to its real `Mathlib.*` or `QOU.*` type (never `Int`/`Bool` proxy wrappers).
3. **On type mismatch**: Formalizer checks `lean_hover_info` / `lean_declaration_file` and updates the glossary mapping if needed.

## Lean Output Structure

The Lean source tree lives **per paper** under `folio/<paper>/lean/` (e.g. `folio/quantum-observable-universe/lean/`),
with the repo's root [`/lakefile.toml`](../../lakefile.toml) aggregating every package (`qou`, `ugb`, `leitner2005`). Do **not**
create a top-level `lean/` directory.

## Proven Patterns

### Existence Constructors for Structure Definitions

Every `structure` definition must have at least one **existence constructor**
— a `def` or `noncomputable def` that builds an instance of the structure
from its prerequisites. Without this, downstream theorems depend on
structures that may be vacuously satisfiable.

**Pattern**: The constructor takes upstream structures as parameters and
returns the target structure. The type signature makes the dependency
chain explicit — the type checker enforces it.

```lean
-- Definition: declares WHAT the structure looks like
structure WeightDecomposition (C : Type u) [Category.{v} C]
    [MonoidalCategory C] [Preadditive C] where
  forms : C
  proj_H : forms ⟶ forms
  proj_V : forms ⟶ forms
  complementary : proj_H + proj_V = 𝟙 forms
  ...

-- Existence constructor: proves THAT it can be built
noncomputable def WeightDecomposition.ofMaximalTorus
    {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]
    (mt : MaximalTorus C) (forms : C) : WeightDecomposition C :=
  { forms := forms
    proj_H := sorry  -- Ref: [lusztig1993] ...
    proj_V := sorry  -- Ref: [lusztig1993] ...
    complementary := sorry  -- Ref: [lusztig1993] ...
    ... }
```

**Naming convention**: `StructureName.ofPrerequisite` (e.g.,
`CategoricalReeb.ofWeightDecomposition`,
`SubstrateParameter.ofReebDecomposition`).

**When to use each variant**:

| Situation | Pattern | Example |
|-----------|---------|---------|
| Concrete construction (no sorry) | Direct `def` | `SubstrateParameter.ofConstant q₀ hq_pos hq_ge hq_root` |
| Construction from upstream structures | `noncomputable def` with sorry | `CategoricalReeb.ofWeightDecomposition mt wd` |
| Canonical/unique choice | `instance : Inhabited T` | `instance : Inhabited (SubstrateParameter ℝ)` |
| Auto-resolved by typeclass | `class` + `instance` | `class HasSubstrateParameter M` |

**Content object requirements**: Each existence constructor gets its own
content block triple (`.ts` + `.md` + `.lean`):
- Block kind: `theorem` (label: `thm:<name>-exists`)
- `uses[]`: must list the definition it constructs AND its immediate prerequisite (the structure it's built from) — not the full transitive chain
- `.lean`: the constructor function, with sorry-annotated fields citing references

**Dependency graph rule**: If definition B's `.lean` `structure` takes a
parameter of type A (another project structure), there MUST exist a
`thm:<b>-exists` block whose `uses[]` includes `def:b` (and `def:a`
only if A is an **immediate** prerequisite of the existence theorem,
not already reachable via `def:b`'s own `uses[]`). The `uses[]` field
lists only direct neighbors — transitive deps are walked by the graph.

**Checklist for every `structure` definition**:
- [ ] At least one `.ofFoo` constructor exists in a sibling `.lean` file
- [ ] A `thm:*-exists` content block triple references it
- [ ] The constructor's parameters include all upstream structures
- [ ] Each `sorry` in the constructor has a `-- Ref:` annotation
- [ ] The chapter manifest places the existence theorem after the definition

### Subsingleton as Categorical Vanishing

Use `Subsingleton` to model vanishing conditions (e.g., `H⁰(M, Ad(P)) = 0`)
without requiring `Preadditive` or `AddCommGroup` structure:

```lean
/-- All morphisms 𝟙 → Ad(A) are equal ⟺ Hom(𝟙, Ad(A)) = 0. -/
adjoint_vanishing : Subsingleton ((𝟙_ C) ⟶ adjointObj)

/-- All global adjoint sections are equal ⟺ H⁰(M, Ad(P)) = 0. -/
adjoint_cohomology_vanishes : Subsingleton adjointSections
```

**Why**: In a `k`-linear category, the zero morphism always exists, so
`Subsingleton` implies the only morphism is zero — equivalent to the hom-space
vanishing.  This avoids importing `Preadditive` just for a vanishing axiom.

### Irreducibility via Subsingleton Propagation

Prove irreducibility by propagating `Subsingleton` through an injective map:

```lean
theorem irreducible_connection (cqou : CQuantumObservableUniverse)
    (inst : InstantonConnection cqou.toCRManifoldData)
    (embed : inst.parallelAdjointSections → cqou.adjointSections)
    (h_inj : Function.Injective embed) :
    inst.IsIrreducible :=
  ⟨fun a b => h_inj (cqou.adjoint_cohomology_vanishes.allEq _ _)⟩
```

**Pattern**: Given `Subsingleton Y` and `f : X → Y` injective, conclude
`Subsingleton X` by `⟨fun a b => h_inj (inst.allEq _ _)⟩`.

### Coevaluation + Snake Identities for Exact Self-Pairing

Model non-degeneracy of a Frobenius form as a categorical self-duality
(exact pairing) using coevaluation and snake identities:

```lean
coevaluation : (𝟙_ C) ⟶ (obj ⊗ obj)
pairing_snake_left :
  (ρ_ obj).inv ≫ (obj ◁ coevaluation) ≫ (α_ obj obj obj).inv ≫
    ((mul ≫ frobeniusForm) ▷ obj) ≫ (λ_ obj).hom = 𝟙 obj
pairing_snake_right :
  (λ_ obj).inv ≫ (coevaluation ▷ obj) ≫ (α_ obj obj obj).hom ≫
    (obj ◁ (mul ≫ frobeniusForm)) ≫ (ρ_ obj).hom = 𝟙 obj
```

**Why**: Non-degeneracy of a bilinear form is hard to state categorically
without linear algebra.  The snake identities (`zig-zag`) are equivalent and
work in any monoidal category.

### Abstract Hodge Involution

Model the Hodge star as an involutive endomorphism — works at both the
categorical level and the concrete level:

```lean
-- Categorical level (any category with identity):
structure CatHodgeInvolution {C : Type u} [Category.{v} C] (X : C) where
  star : X ⟶ X
  star_sq : star ≫ star = 𝟙 X

-- Concrete level (Type):
structure HodgeInvolution (V : Type*) where
  star : V → V
  star_sq : ∀ v, star (star v) = v
```

Self-duality predicates follow as `f ≫ star = f` (categorical) or
`star v = v` (concrete).

## Adding New Dependencies

When a proof requires a library not in `lakefile.toml`:

1. Add the `[[require]]` entry to the relevant `lakefile.toml`
2. Run `lake update` — this fetches the dep into `.lake/packages/`
3. Run `lake exe cache get` if the dep has prebuilt oleans
4. Run `lake build` to verify everything compiles
5. **Only commit**: `lakefile.toml` and `lake-manifest.json`
6. **Never commit**: `.lake/`, `lake-packages/`, `build/` (all gitignored)

The MCP server will pick up new dependencies automatically after `lake build`.

### Toolchain compatibility (critical)

All `[[require]]` deps in a Lean project **must agree on the same
`lean-toolchain` version**. A mismatch causes build failures — often
cryptic Lake API errors in transitive deps like proofwidgets.

**Before adding or changing a dependency:**

1. Check the new dep's `lean-toolchain`:
   ```bash
   git ls-remote --refs <repo-url> HEAD
   # then check lean-toolchain at that commit, or:
   cat .lake/packages/<dep>/lean-toolchain
   ```
2. Compare against every other dep's toolchain:
   ```bash
   for pkg in .lake/packages/*/; do
     echo "$(basename $pkg): $(cat $pkg/lean-toolchain 2>/dev/null)"
   done
   ```
3. If they disagree, **do not proceed**. Find a compatible version.

**How to find a compatible version:**

- Check the new dep's `lake-manifest.json` for the Mathlib commit it
  was tested against:
  ```bash
  cat .lake/packages/<dep>/lake-manifest.json | grep -A3 mathlib
  ```
- Use **that same Mathlib commit hash** as `rev` in your `lakefile.toml`.
  This ensures all transitive deps (proofwidgets, batteries, aesop, etc.)
  resolve to versions tested together.

**Pin to commit hashes, not tags or branch names:**

- `rev = "master"` or `rev = "main"` — breaks when upstream updates.
- `rev = "v4.16.0"` — tag may target a different Lean version than
  you expect (Mathlib version numbers ≠ Lean version numbers).
- `rev = "f897ebcf72cd..."` — **preferred**. Reproducible and stable.

**When `lake update` changes `lean-toolchain` automatically:**

Lake overwrites `lean-toolchain` if a dep requires a different version.
This makes the file dirty and blocks `git pull`. Fix with
`git checkout lean-toolchain` before pulling, then let `lake update`
set it again.

### Recovery from broken `.lake/`

When dependency resolution is broken, **move** (don't delete) the
`.lake/` directory and re-resolve:

```bash
mv .lake /tmp/lake-backup-$(date +%s)
lake update
```

Using `mv` to `/tmp` is safer than `rm -rf` — you can recover if
the new resolution also fails.

### Root Lake workspace & CPU-throttled `lean`-direct verification

The repo is a **single Lake workspace** rooted at [`/lakefile.toml`](../../lakefile.toml)
with one [`/lean-toolchain`](../../lean-toolchain) at the root. Every paper is a Lake
**package** (`qou`, `ugb`, `leitner2005`) mapped in [`schemas/lean-packages.ts`](../../schemas/lean-packages.ts).

> **CRITICAL (`lean-build-hygiene.md`):** Bare `lake build` at the root builds **0 targets**, and running `lake build` against a restored `.olean` tree can evict cached Mathlib `.olean`s! Always verify single-threaded via `scripts/lean-overlay-env.sh`, `scripts/lean-direct-cone.sh -j 1`, or `scripts/lean-verify.sh` with `LEAN_NUM_THREADS=1 nice -n 15`.

## Content Object Integration

The authoritative source of truth is the **content object** triple under `folio/`, not raw
LaTeX:

```
folio/<paper>/<chapter>/
  <block-name>.ts       ← Manifest: kind, label, lean.ref, uses[]
  <block-name>.md       ← Narrative (markdown + TeX snippets)
  <block-name>.lean     ← Lean formalization (when required by kind)
  <block-name>.qa.json  ← QA sidecar verdicts
```

### Block kind determines Lean requirements

| Block kind | Lean required? | Completeness criteria |
|-----------|---------------|----------------------|
| `definition` | **Yes** (enforced) | `.ts` has `lean.ref` (URI form `pkg:Decl`), target declaration compiles |
| `theorem`, `lemma`, `proposition`, `corollary` | **Expected** (warning) | Same as definition + matching `**Proof.**` in `.md` |
| `example`, `remark`, `conjecture` | Optional | `.lean` only if author requests or §3b-cond class |
| `prose`, `equation`, `diagram`, `table` | N/A | No Lean needed |

### Workflow with content objects

1. **Read the `.ts` manifest** to get `lean.ref` (parse with
   `parseLeanRef()` from [`schemas/lean-packages.ts`](../../schemas/lean-packages.ts)
   to extract `{ package, decl, module, name }`) and `uses[]`
2. **Check `uses[]`** to understand upstream dependencies — ensure they're
   formalized first (dependency DAG ordering)
3. **Write/update the `.lean` file** in the appropriate library subgraph or `folio/<paper>/<chapter>/` sibling
4. **Update the `.ts` manifest**: set `lean.ref` to the package-qualified
   URI `"<pkg>:<Decl.Path>"` (per AGENTS.md §0a)
5. **Run validation & hygiene gates**:
   ```bash
   export LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
          OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
   nice -n 15 python3 scripts/lean-best-practices-lint.py --diff
   nice -n 15 bun run scripts/run-validate.ts
   ```

### Glossary terms in narrative `.md`

If you author or update the `.md` sibling alongside a Lean file, defined
terms (any slug in any block's `defines: [...]`) **must** be wrapped in
`:defterm[…]{#slug}` (canonical site) or `:refterm[…]{#slug}` (every
other mention). Do **not** add `\emph{}` or plain-text mentions of
defined terms. The Lean side is unaffected by this contract — Lean
declarations are linked via `lean.ref`, not glossary slugs — but the
validator will flag stray plain-text mentions in the narrative
companion. See `local/glossary-build`.

### The `uses[]` dependency graph

The `uses` field in `.ts` manifests forms a narrative dependency DAG.
**List only immediate neighbors** — if A depends on B and B depends on C,
A lists only B (not C). Transitive deps are derived by walking the graph.
Run `bun run pipeline/prune-transitive-deps.ts` to enforce this.

- When formalizing a theorem, walk the `uses[]` graph to check that all
  upstream blocks are already formalized (or have `sorry`-bridged stubs)
- The Lean import graph should mirror the `uses[]` graph
- Use `uses[]` to prioritize: formalize blocks with the most dependents first

## Post-proof simplification pass

After completing a proof (or batch of proofs), run a simplification pass
before committing. This catches verbose patterns that accumulate during
iterative proof development.

### Checklist (apply in order)

1. **`by exact X` → `X`** — drop the tactic mode wrapper when a single
   term suffices. Similarly `by rfl` → `rfl`.

2. **`unfold f; simp [...]` → `simp [f, ...]`** — `simp` can unfold
   definitions directly; the separate `unfold` is redundant.

3. **`unfold f; rw [...]` → `simp [f, ...]`** — when the rewrite chain
   is just normalization, `simp` with the definition is cleaner.

4. **Intermediate `have` → inline in `linarith`/`simp`** — if a `have`
   exists only to feed the next tactic, pass it inline:
   ```lean
   -- Before:
   have h := foo; linarith
   -- After:
   linarith [foo]
   ```

5. **Multi-line `apply; apply` → single `exact`** — chain applications:
   ```lean
   -- Before:
   apply div_pos; apply sq_pos_of_ne_zero _ h
   -- After:
   exact div_pos ... (sq_pos_of_ne_zero _ h)
   ```

6. **Tautological theorems** — never create theorems that just restate a
   structure field (`theorem foo (s : S) : ... := s.field`). Callers
   should use `s.field` directly.

7. **`@Zero.zero T inst.toZero` → `(0 : T)`** — let Lean infer instances.

8. **Retraction pattern** — when proving `(f ∘ₗ g) x = x` from
   `f ∘ₗ g = LinearMap.id`, prefer:
   ```lean
   congr_fun (congr_arg DFunLike.coe h_retraction) x
   ```
   over `rw [h]; rfl`.

9. **Dead code** — remove duplicate docstrings, stale comments, and
   unreferenced helper lemmas.

## Checklist

- [ ] All theorem statements match the `.md` narrative originals + carry `**Proof.**` blocks
- [ ] `import` blocks precede `/-! ... -/` docstrings, are minimal/targeted (`BP002`, `BP003`), and `set_option autoImplicit false` is set (`BP001`)
- [ ] Pure non-QOU math is placed in Tier-A (`MathlibExt`) or one of the 6 Tier-B Reservoir subgraphs with **zero** `QOU.*` upward imports (`BP008`); zero new synonym dirs (`BP009`)
- [ ] §7c base-ring generality verified (`[CommRing R]` / `[Field R]` / `[LinearOrderedField R]` vs justified `ℝ`, `BP005`)
- [ ] Single-threaded verification (`LEAN_NUM_THREADS=1 nice -n 15`) passed via `scripts/lean-overlay-env.sh` or `scripts/lean-verify.sh` (never bare `lake build`)
- [ ] `nice -n 15 python3 scripts/lean-best-practices-lint.py --diff` exits 0 (`critical=0`)
- [ ] Zero `sorry` / custom `axiom` in community libraries; any genuinely blocked QOU subgoal carries `-- Ref: [key]`, small-instance check, and structured bean blocker handoff note

---

## QOU tactic ladder (QS18)

When filling a `sorry` in `QOU/` (or `UGB/`, `Leitner2005/`), attempt
these tactics in order via `lean_multi_attempt` before reaching
for hand-written proof structure.  Empirically derived from ~30
sorry-closing commits on `main`; reorders the generic Lean
ladder around QOU's actual goal distribution.

| Rank | Tactic / recipe | Best for |
|------|-----------------|----------|
|  1 | `rfl` | `comp_id`, `nodeOf _ := PUnit.unit` style |
|  2 | `unfold <decl>; rfl` | registry lookup, table tabulation lemmas |
|  3 | `omega` after `rw [sel.field_eq]` | `Nat`-valued conjecture-class consequences |
|  4 | `decide` | `_ ∉ Finset _`, decidable enum equality |
|  5 | `simp` / `simpa using h` / `unfold; simp` | tabulation lemmas (`Phi_signal_at_*`) |
|  6 | `ring` | pure polynomial identity |
|  7 | `field_simp; ring` | rational identity (e.g. `(q+q⁻¹)/2 - 1 = (q-1)²/(2q)`) |
|  8 | `linear_combination <multiplier> * q_mul_q_inv` | Hecke / Skein normal forms |
|  9 | `linarith` / `gcongr` | additive bound after factorisation |
| 10 | `positivity` after AM-GM rewrite `(q-1)²/q` | `q + q⁻¹ ≥ 2` family |
| 11 | `nlinarith [sq_nonneg …, mul_nonneg …, hq_pos]` with the QS1 substrate hint set | substrate-window polynomial bound |
| 12 | `induction <list> with \| nil … \| cons … ih => …` | Markov-trace recursion, foldl/foldr identities |
| 13 | `interval_cases n <;> omega` | finite `n` case split (`minimal_z5_branch_size` etc.) |
| 14 | `fin_cases i <;> fin_cases j <;> simp […] <;> ring` | 2×2 / Fin-indexed matrix equality |
| 15 | 2-monomial `Finset` witness against `no_relation` | `Irrational`/`Transcendental` of an algebraic constant |

Steps 7–11 are the **`lean-q-substitution`** skill; step 11 also
needs the **`lean-substrate-numerics`** brackets when the goal
involves `Real.sqrt substrate_q`.

### Hecke / Skein normal-form recipe (rank 8)

Whenever two normal forms of a Hecke / Skein word are to be shown
equal, the difference is always a Laurent-polynomial multiple of
`q · q⁻¹ = 1`.  Name that hypothesis `q_mul_q_inv` and invoke
`linear_combination`:

```lean
have q_mul_q_inv : q * q_inv = 1 := …  -- usually already in scope
simp only [b3_nf_coefficients, HA]
linear_combination (q^4 - 5*q^2 + q_inv^4 - 5*q_inv^2 + 20) * q_mul_q_inv
```

Authority: `7113099d` (six sorries in `TrefoilVanishing.lean`
closed in one pass with this pattern).

### 2×2 transfer-matrix equality (rank 14)

```lean
ext i j
fin_cases i <;> fin_cases j <;>
  simp only [transferMatrix, Matrix.mul_apply, Fin.sum_univ_two,
             Matrix.cons_val_zero, Matrix.cons_val_one,
             Matrix.head_cons, Matrix.head_fin_const] <;>
  ring
```

Authority: `7113099d` (`transferMatrix_comm`).

### Two-Tier Community Promotion (`MathlibExt` + 6 Reservoir `lean_lib`s)

When a proof body inlines a general-purpose mathematical helper or theorem (zero QOU types,
zero `substrate_q`), promote it via [`lean-mathlibext-curator.md`](lean-mathlibext-curator.md)
into either Tier-A (`MathlibExt` with `-- TODO upstream: Mathlib.<Module>`) or the matching
Tier-B Lean Reservoir community subgraph (`HeckeTemperleyLieb`, `TwistedFrobeniusHopf`,
`ToricConicOpt`, `CompactQuantumMetrics`, `QCalculus`, `BraidKnotOctonion`), enforcing zero
`QOU.*` upward imports (`BP008`).

## Proof-authoring patterns — step-9 binding session (2026-06-05)

Lessons from formalising the SW-residue / jet-filtration attack
(L1, L2, L3, the (C) lemma, the P1 conjecture-class). Reuse these.

### 1. Structure-hypothesis + projection-theorem (encode cited content sorry-free)

When a result is **true modulo a manuscript/realisation input** you
cannot yet formalise (residue theorem realisation, jet-tower
exhaustiveness, the q-difference kernel's existence), do **not** write
`sorry`. Package the realisation as a `structure` *field* and prove the
downstream identity by **projecting that field**:

```lean
structure SWPeriodResidue (k : ℕ) where
  period : ℂ
  twoPiI : ℂ
  residues : Fin k → ℂ
  period_eq : period = twoPiI * ∑ p, residues p   -- the realisation, as hypothesis

theorem sw_period_eq_residue_sum (S : SWPeriodResidue k) :
    S.period = S.twoPiI * ∑ p, S.residues p := S.period_eq
```

The file is genuinely `sorry`-free; the cited input is visible as the
structure's hypothesis (honest), and downstream blocks consume it via an
instance. For **conjectures**, use the §3b class form (`class C … ; theorem
downstream [C] : …` proved from the class) — same idea, instance = the open
input. Mark the `.ts` `lean.validation: "validated"` only after a real
compile (below).

### 2. Mathlib v4.24.0 import map (these bit every new file this session)

| You want | DEAD (pre-split) | USE in v4.24.0 |
|---|---|---|
| `∑` notation + `Finset.sum_congr` | `Mathlib.Algebra.BigOperators.Basic` | `Mathlib.Algebra.BigOperators.Group.Finset.Basic` |
| `Finset.mul_sum` | `…BigOperators.Basic` | `Mathlib.Algebra.BigOperators.Ring.Finset` |
| `Fintype (Fin k)` for `∑ p : Fin k` | (implicit) | add `Mathlib.Data.Fintype.Card` |

`Mathlib.Algebra.BigOperators.Basic` **does not exist** in v4.24.0 — a
file importing it fails before any tactic runs. Symptom: "unknown
module" then cascade "Function expected" / "failed to synthesize Fintype".

### 3. Verify content-block `.lean` with `lake env lean <file>` (not lake build)

Content-block `.lean` files are **siblings** outside the `lean/` lib root,
so `lake build QOU` does not compile them. Typecheck each standalone:
`export PATH="$HOME/.elan/bin:$PATH" && lake env lean <path>` (exit 0 + no
output = sorry-free). This is a **from-source** typecheck, so it is immune
to the stale-olean false-green trap (see `lean-environment-setup.md`).
Restore `.lake` first (lake-cache orphan branch); only elan/`cache get`
are firewalled, `lake env lean` works.

### 4. Decompose a conjecture into obligations; find the keystone

Before "proving" a bundled conjecture, **enumerate its distinct claims**
as separate obligations (P1 split into 5: series identity / term identity /
grading coincidence / residue form / scale rule). Tag each
proved / partial / open. Then identify the **keystone** — the one
derivation that, once done, collapses the rest to a finite check (P1's was
the prolongation kernel `R`, which via L3 fixes all terms). Prove the
keystone, then **upgrade the conjecture to a §3b-cond conditional-class
theorem** (rigorous modulo one named class instance) rather than leaving a
`validated conditional theorem`.

## Axiomatization is NOT a Proof (Anti-Laundering Rule)

Agents frequently conflate "Lean code that compiles with 0 errors" with "a mathematically proved theorem." 

1. **Axioms and Conditional Classes do not satisfy "Proved".** 
   If a user says "only do X if Y is proved," creating an `axiom`, `sorry`, or a conditional `class` (e.g., `[ZToCkMappingClass]`) to define the structure does **NOT** count as proving it. You must stop and state the math is open.
2. **Never launder empirical fits through Lean axioms.** 
   Do not use conditional classes as an excuse to wire un-derived constants into downstream dashboards or production scripts. If the closed-form math isn't proven from the 13 categorical drivers, the compute remains blocked.
3. **Formalize-First means PROVING the invariant.**
   Writing the structural scaffolding is good, but it does not unlock downstream physics code. Only a true closed-form derivation does.
4. **Never hide an unproved claim as a class field filled by `axiom` (`proof-no-axiom-class-laundering`).**
   A class field that encodes a mathematical claim (e.g., `almost_everywhere_nontrivial : ∃ S, …`) looks innocent — the theorem that extracts it is sorry-free. But if the `instance` fills that field via a bare `axiom`, `sorry`, or `by exact someAxiom`, the claim is unproved and the sorry-free appearance is a lie. This is **worse** than a visible `sorry` because: (a) grep-based audits miss it (the axiom lives in the instance file, not the theorem file), (b) the instance file may not even compile, and (c) downstream blocks cite the theorem as proved. **The honest dispositions are:** prove it (supply a constructive witness), separate it (move the claim to a standalone theorem with explicit `sorry` + `-- Ref:`), or demote it (`conjecture(...)` in `.ts`). **Detection:** for every `class` with a `Prop`-valued field, verify that every `instance` fills it with a proof term — not `sorry`/`axiom`/`by exact <axiom>`. See `lean-proof-vacuity-audit.md` §11 for the full anti-pattern documentation.
