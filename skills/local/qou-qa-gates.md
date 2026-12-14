---
name: qou-qa-gates
description: "QA in qou is agent-owned and CI is a backup: the preflight scripts (check-sidecars, precision-gates, lint ratchet), the no-float64 rules for probes, the render-QA gate, recognising CI billing failures, and the LP/SDP dual witness fields."
roles: [collaborator]
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# QOU QA gates

> **The general rule is [`exact-arithmetic`](https://github.com/litlfred/folio-assistant-sci/blob/main/skills/content/authoring-math/exact-arithmetic.md) in folio-assistant-sci.** This file is qou's instance of it: qou's paths, counts, rulings and worked cases. Where the two differ, the general skill wins unless an owner ruling below says otherwise.

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## QA is agent-owned; CI is a backup (STRICT, 2026-06-25)

Every agent runs the QA checks relevant to its **own** PR **by hand,
before committing** — CI is a safety-net that catches what the agent
missed, **not** the primary gate. Do **not** block on CI or wait for it
to go green to proceed: verify locally and move (a PR with local
`lean`-direct exit 0 + a clean `qa-sweep` on the touched blocks is
merge-ready on the agent's own verification). This matters because the
reactive post-commit `qa-sweep` does **not** cover everything — a
**standalone library Lean file** (`content/**/lean/QOU/**/*.lean` with no
`.ts`/`.md` sibling) has no `<block>.qa.json` sidecar and escapes every
per-block checker (`q-usage-*`, `wall-side-correct`, one-voice, …) — and
CI billing flakiness (below) makes CI unreliable as a gate anyway.

**Preflight helper — run before every commit:**
[`scripts/check-sidecars.sh`](../../scripts/check-sidecars.sh) maps the files
you changed → the QA sidecar criteria that apply, and runs the §7c
base-ring check on un-sidecar'd library Lean. Act on its ⚠ lines (refresh
stale sidecars via `qa-sweep`; resolve gratuitous `ℝ` per §7c). The Lean
authoring gate is [`local/formalizer.md` §Pre-commit base-ring
GATE](formalizer.md). History: added 2026-06-25 after
a gratuitous `(q : ℝ)` / `SL₂(ℝ)` landed on a purely-algebraic τ-kernel
lemma in a library file (no sidecar ⇒ unswept); the owner caught it by eye.

**Recycle Bin, literature-first and intro-highlight checks (owner, 2026-12-03).**
`scripts/check-sidecars.sh` also runs
[`fsh-guts-deletion-guard.py`](../../scripts/fsh-guts-deletion-guard.py)
(⚠ warn only, on a deletion with no fsh-guts copy and no recorded owner consent;
[`fsh-guts-recycle-bin`](fsh-guts-recycle-bin.md)),
[`chapter-intro-highlight-check.py`](../../scripts/chapter-intro-highlight-check.py)
(🛑 on a `key-result` / `classical-recovery` block its chapter intro does not
link) and
[`literature-first-check.py`](../../scripts/literature-first-check.py)
(⚠ on a new audit doc with no literature section). Each has `--selftest`.

**Result trichotomy at every stage (owner, 2026-12-07).** Each result block is
proved (explanatory narrative proof plus a consistent, non-vacuous Lean proof),
a `conj:` with tracking beans, or cited to an external paper. Authors check it
before commit, reviewers on the PR, and the post-publication QA run on `main`
reports every block that is none of the three. The existing backlog is never gated, and the commit hook only warns. A NEW
structural gap, or a new missing, stale or disagreeing narrative–Lean agreement
verdict, blocks in the merge queue through `strangler-ratchet-diff.py` (owner card
18:47:39Z, *"Three-way check plus agreement ratchet"*). Rule,
stages and checker (`scripts/result-completeness-ratchet.py`, PR #13040):
[`qou-content-architecture`](qou-content-architecture.md) §3.

**Probes are preregistered; measured values stay out of proofs.** A probe of an
open gap commits its `PREREGISTRATION.md` (expected outcome, what refutes it,
fixed inputs, literature section) before it first runs
([`swarm-sibling-launch`](swarm-sibling-launch.md),
[`evidence-gathering-and-provenance`](evidence-gathering-and-provenance.md)).
No measured value enters a statement, a narrative proof or a Lean proof
(`req:content-lifecycle#no-measured-values-in-proofs`).

**Lean audits — the fast ratchets before every commit, the full table on publish
(owner, 2026-12-03).** Verbatim: *"three should be LOTS of lean audits...
vacuity, axioms, etc."* and *"add QA checks these to skills/process tools for
authoring and QA on publish"*. [`scripts/lean-qa.py`](../../scripts/lean-qa.py)
runs every source-level Lean audit and writes one record per gate to
`test/results/lean-qa/<gate>.json`, in the shared `counts` vocabulary.

- **Before a commit that touches `.lean`:** `python3 scripts/lean-qa.py --fast`
  (also run by `scripts/check-sidecars.sh`). It runs every `strict`
  drain-only ratchet (`--list` names them), among them transcendental boundary,
  Coev routing, divided powers, base ring (§7c, ring first), local classical
  use, named choices, non-exact compute and MathlibExt namespace, and the other
  strict rows of `lean-qa.py`, among them [`result-completeness`](result-completeness.md)
  (every result is proved here with agreeing narrative and Lean, a tracked
  conjecture, or `provedIn` an external paper; owner 2026-12-07). Red means this tree added something across a line that only drains.
  Fix at the source; never rebaseline to grow a baseline.
- **Diff-scoped, on every Lean commit and every PR:**
  `python3 scripts/strangler-ratchet-diff.py` runs the same strict ratchets on
  the tree and on the merge base and reports only what this change adds, plus
  any baseline growth. The commit hook runs it warn-only; the merging agent runs
  it per PR. Skill: [`strangler-guard`](strangler-guard.md).
- **On publish:** `qa-writer.sh lean-audits` runs `--all` (32 gates: ratchets,
  vacuity and self-assumption, axioms and claims, conventions and names, and two
  that need a built library). It is declared in `qou.json` `qa.writers`, so the
  integrated QA page counts it on the `lean` axis.
- **Verdicts:** a ratchet that exits non-zero is FAIL; a detector is WARN; a
  census is WARN unless its output is clean. A gate that cannot start, or needs
  `LEAN_PATH` this checkout lacks, is UNKNOWN, never PASS.
- `python3 scripts/lean-qa.py --list` names every gate; `--gate <id>` runs one.
- **Coev routing (owner, 2026-11-27 and 2026-11-30).** One non-constructive
  axiom, Lawvere `coev = 0` (`Coev` in `QOU/Core/LawvereCut.lean`), and no
  theorem takes `[Coev E]`. [`scripts/coev-routing-audit.py`](../../scripts/coev-routing-audit.py)
  counts the transcendental quantities (`def`s) in `QOU/Transcendental/` built
  by classical choice (`Classical.choose`, `open Classical`, …) or as a limit or
  supremum (`tsum`, `limUnder`, `sSup`, …) that no cut statement routes: a
  declaration naming the quantity with `Located`, `WithinResolution`,
  `ConvergesTo`, `seqCut`, `AdicCut` or `Coev`, in its module or a direct
  importer (`Cut.ofPoint` does not count). Drain one by (a) an explicit rate,
  so locatedness is a theorem (`convergesTo_of_rate`; example
  `QOU/Transcendental/Core/InvSquareSeriesLocatedCut.lean`), (b) a `WithinResolution ε`
  statement, or (c) `[Coev E]` on a named conjecture; then `--shrink`. A
  module the transcendental-boundary strangler moves in brings its entries
  with `--admit-moved <module>` (refused unless git shows the rename). Any
  `[Coev]` binder outside a named conjecture fails with no baseline. Changing
  the `Coev` class, or what counts as the axiom, is an axiom change: owner's card.

**Per-block QA is published too.** `qa-writer.sh block-qa` runs
[`scripts/block-qa-export.py`](../../scripts/block-qa-export.py) over every
`<block>.qa.json`, so the agent reviews (narrative proof ↔ Lean, statement
integrity, one voice, Milnor exposition, devil's advocate) reach the QA page and
the paper site's per-block panel. A stale verdict counts as `unknown`, never as
its old result. Format: [`docs/qa/block-qa-format.md`](../../docs/qa/block-qa-format.md).

**Precision preflight — run before every commit that touches a witness or a
`computations/` script (STRICT, 2026-08-09).**
[`scripts/precision-gates.sh`](../../scripts/precision-gates.sh) runs the whole
NO-FLOAT64 family in one pass — the two ratchets (raw-float64, float64-padding),
the three source-level gates (`mpf(<float>)`, `mp.dps` no-op, module-const), the
q₀ anchor-flip and drift gates, plus the no-free-parameter certificate as
advisory. Use `--changed` to make it a no-op when nothing precision-relevant was
touched. It exits 1 on any blocking red and does **not** stop at the first
failure.

Why it is a hand-run preflight and not "CI will catch it": these gates *were*
already strict in `.github/workflows/witness-staleness.yml`, and three dirty
witnesses reached `main` anyway (bean `qou-mnrd`). That workflow is
`workflow_dispatch:` only under the 2026-06-30 Actions-billing directive, so on
a push it never runs. **Asked and answered (owner, 2026-08-09): leave it
dispatch-only** — the directive was reaffirmed with that failure cost on the
table, against a path-filtered trigger and against full push+PR triggers. So
this script is not a stopgap until CI returns; it *is* the gate. Treat a skipped
run the way you would treat a skipped CI check, and do not re-propose enabling
the trigger without a new reason.

**Lint ratchet — every language, report-only (2026-11-28, bean `qou-p52r`).**
Owner, 2026-11-28: linting is part of the development process for every
language we use. [`scripts/lint-gates.sh`](../../scripts/lint-gates.sh) runs ruff
(the must-pass set in [`ruff.toml`](../../ruff.toml)), `cargo clippy` and `cargo fmt
--check`, `shellcheck -S error`, actionlint ≥ 1.7.12, eslint with the platform
config, Batteries `runLinter` per community Lean library (warm `.lake` only),
the critical count of `lean-best-practices-lint.py`, and the sorry / axiom
counts. It prints one table and exits 1 only when a count **rises** above
[`scripts/lint-baseline.json`](../../scripts/lint-baseline.json); a missing tool is
skipped with a note. It is part of the post-merge sweep, not a pre-merge gate
(ruling 2026-11-27), and `lint-report.yml` is its dispatch-only Actions route.
Before committing, run it on the tools your change touches
(`--only ruff,clippy`), and lint only the files you changed: never reformat a
file you did not touch. `--write-baseline` only lowers an entry. When a row
reaches 0, promote that rule to an error in the tool's own config.

**A warn-only commit hook now surfaces the blocking gate (2026-08-25).** The
paragraph above was true and nothing acted on it: `core.hooksPath` was unset,
there was no `.githooks/`, and every reference to `precision-gates.sh` in the
tree was prose. A gate nobody invokes is documentation, and the cost is on the
record — beans `qou-mnrd` and `qou-82ur` reached the same finding from opposite
directions, that dirty witnesses land, get drained, and are replaced by
different dirty witnesses, each one arriving the way the last did.
[`scripts/precommit-precision-warn.sh`](../../scripts/precommit-precision-warn.sh) is
a `PreToolUse` hook on `Bash` that runs the **raw-float64 ratchet** when a
commit touches a witness or a `computations/` script, and prints the NEW-dirty
list. Three properties are deliberate and should not be "improved" away:

- **It warns; it never blocks.** It always exits 0. A `PreToolUse` hook exiting
  non-zero stops the tool call, and a bare container is the *default* here —
  `mpmath`/`numpy`/`scipy` are routinely absent on a fresh clone, exactly when a
  blocking hook would brick every commit in the session. Warn-on-commit was the
  owner's choice on 2026-08-25; the push-side block was offered and **declined**.
  Do not upgrade it to blocking without asking again.
- **It runs the ratchet only, not the family.** Measured on this corpus:
  the ratchet is **1.8 s**, the full `precision-gates.sh` is **3 m 12 s**. A
  hook runs *before* the tool call, so wiring the family in would add three
  minutes to every witness-touching commit — which buys avoidance, not safety.
  The advisory gates are deliberately not run here; `precision-gates.sh` remains
  the full preflight and is still yours to run by hand.
- **It is not a substitute for the preflight.** It covers one gate on the commit
  path. Everything the QA-is-agent-owned rule asks of you is unchanged.

**Never make a red run green by widening a baseline.** Fix at the producer —
carry the value as `mpmath.mpf` from its source and serialize with
`_precision.fmt`. Adding a file to `raw-float64-baseline.json`, `--rebaseline`,
or hand-editing a number defeats the mechanism. Baselines drain, never grow.

**PROBES ARE NOT EXEMPT. "It emits no witness" is not an exemption (STRICT,
owner directive 2026-08-18).** A probe is a `computations/` script and is
covered by every gate above. The reasoning *"no witness by design, so precision
does not matter"* is **wrong and is banned** — it inverts the actual risk. A
witness is a number that gets re-derived; a probe conclusion is an **argument**
that gets written into a bean, an audit doc, a PR body and a content block,
where nothing re-derives it. Float64 in a probe corrupts *analysis*, which is
the expensive kind of wrong.

Concretely, in any `computations/` script including probes:

1. **Never compute in `float`.** Carry `mpmath.mpf` end to end. `float(x)` is
   permitted **only** inside an f-string for display, and even then prefer
   `mp.nstr`. `hf = float(G.h)` followed by arithmetic against it is a
   computation, not a display, and is a defect.
2. **Never aggregate with `statistics` / `math` over floats.** `st.mean`,
   `st.pstdev`, `math.sqrt`, `sum()` over a list of `float` all accumulate
   error across a large sample. Use `mpmath` equivalents, or `Fraction` when
   the quantity is exact.
3. **A float64 input poisons the whole result.** If a probe reads a float64
   table (e.g. `pyhecke.trace.TR_M`), the output resolves to ~1e-16 **no matter
   what is true**. Do not "note it as a limitation" and ship — either find the
   exact-arithmetic route (symbolic `ℚ(q)`, `Fraction`, the NF/GS basis over an
   exact ring) or state that the question is **unanswered**, not answered with a
   caveat.
4. **Never report a float64 agreement as "exact", "identical", or "to N
   digits".** Agreement at 1e-16 in float64 is the *floor* of the arithmetic,
   not evidence about the mathematics. The honest phrasing is "agrees to the
   limit of the arithmetic used, which cannot distinguish X from Y".
5. **Run [`scripts/precision-gates.sh`](../../scripts/precision-gates.sh) before
   committing a probe**, exactly as for a producer. `--changed` makes it cheap.

History: added 2026-08-18 after an agent shipped eight probes on the L2 binding
axis with `float(G.h)` in the Coulomb-charge arithmetic and `statistics.mean`
over 3519 float64 rows, and — the case that prompted the directive — ran a
Markov-trace multiplicativity test against the **float64** `TR_M` table, wrote
"the product formula is exact ... interleaved − product = 7.4e-17", and recorded
the float64 resolution as a scope caveat rather than as a reason the test could
not answer the question. The owner had asked for no-float multiple times before
this.

**Render-QA gate for math-bearing `.md` (STRICT, 2026-06-30).** Any commit
that creates or edits a `.md` content block containing math (`$…$`,
`$$…$$`, or fenced ` ```tex ` blocks) **must** be render-QA'd before commit
— do **not** rely on CI or the author's eyes to catch a broken equation.
Run the full markdown render check
([`local/markdown-render-check`](markdown-render-check.md)):
the pipeline render where available
(`bun run folio-assistant/content/pipeline/render-latex.ts …` after
[`scripts/setup-folio-assistant.sh`](../../scripts/setup-folio-assistant.sh)),
**and always** the preflight grep battery — balanced `$`/`$$`/`{}`/
`\bigl`-`\bigr`/`\begin`-`\end`; no line starting with `+`/`-`/`*` inside `$$…$$`
(markdown list-parser hijack); align-family environments (`aligned`, `align`)
fenced as ` ```tex `, not inline `$$`.

> **`\operatorname{}` is NOT a violation — the old rule was stale (corrected
> 2026-09-03, bean `qou-iars`).** This battery read *"no `\operatorname{}`
> (KaTeX rejects → use `\mathrm{}`)"*. Measured: the viewer loads **KaTeX
> 0.16.11** (`folio-assistant/{viewer,ui}/index.html`, CDN), and KaTeX has
> supported `\operatorname` since **v0.10.0 (2019)** — so the deployed renderer
> does not reject it, and pdflatex (amsmath) never did. `\operatorname{Re}`,
> `\operatorname{Im}`, `\operatorname{ord}`, `\operatorname{Area}`,
> `\operatorname{Vol}` are the *semantically correct* markup for operators
> (correct spacing), and blanket-rewriting them to `\mathrm{}` is a downgrade.
> Do **not** flag or sweep `\operatorname`. (If a KaTeX downgrade below 0.10
> ever happened it would resurface, but that is a version regression to fix at
> the CDN pin, not a content rule.)

> **Fencing an align-family env is only HALF the rule — the other half
> is build-fatal (2026-08-16).** `aligned`/`gathered`/`split`/`cases`/
> the matrix family/`array` are **inner** environments: legal only
> *inside* math mode. A ` ```tex ` fence is raw passthrough, so a fence
> that opens directly with `\begin{aligned}` lands in horizontal mode
> and aborts pdflatex — `! Package amsmath Error: \begin{aligned}
> allowed only in math mode` plus two `! Missing $ inserted`, three
> errors from one slip. Wrap it in `\[ … \]`, or use the **outer**
> `align`/`gather` form. This is now the mechanical criterion
> **`render-math-mode-envelope`** (severity critical) — run
> `qa-sweep … --only render-math-mode-envelope` rather than grepping by
> hand: `\begin{align` is a *prefix* of `\begin{aligned}`, so the
> obvious guard matches the very thing it should catch (a scan written
> that way reported 0 hits against a true 2). Recurring class — fixed in
> `afdf60d667`, returned in two further blocks.
>
> **Companion rule — unicode.** *"Unmapped" ≠ "crashes"*: LaTeX's own
> `utf8.def` declares a large set, so `↑` is fine while `∇`/`ˣ` abort.
> Inline **and** fenced code are transliterated as of
> folio-assistant#129, so the residual risk is a crash-class char in
> plain **prose** or a `.ts` **`title:`**, where nothing transliterates.
>
> **A char can be safe in prose and still break in math — the two
> questions are separate.** "Crash-class" above is about chars `utf8.def`
> never declares at all. A char it *does* declare can still fail, because
> what it declares may be **text-mode only**: every accented Latin letter
> maps to a text accent (`ï` → `\"i`), and `\"` is invalid in math. So
> `naïve` in prose is fine while `$y^{\mathrm{naïve}}$` emits *"Command
> `\"` invalid in math mode"* and then **drops the glyph** — a hole in the
> typeset page, from markdown that looks correct. Fixed at the preamble as
> of folio-assistant#129 (`\unitextsafe`, U+00C0–U+017F, all 161 verified
> in text *and* math), so no authoring rule is needed for accented names —
> recorded because the fix is easy to undo by "tidying" the block away.

Then run the **expository pass**: every symbol
and term is introduced before first use, and no symbol is silently reused for
two meanings (e.g. `λ = ln q` vs the partition `λ ⊢ n`; rename one). When the
pipeline render cannot run (e.g. the `folio-assistant` clone is firewalled in
a sandbox), run the grep battery + expository pass by hand and **state
explicitly in the commit/PR that the change was not machine-validated** — never
report a math edit as render-checked when only CI (which may be billing-flaky)
would have caught it. History: added 2026-06-30 after a mass-derivation survey
rewrite shipped with `\operatorname` (believed KaTeX-breaking at the time; that
belief was itself stale — KaTeX has supported it since v0.10, see the correction
above), a `B`-vs-`𝔪` mislabel, a wrong `dim_q = [n]_q`, and a `λ` notation
collision — the latter three none machine-caught because the pipeline was
unavailable and the agent skipped the manual battery.

## CI billing failures — distinguish from real failures (STRICT)

GitHub Actions workflows may fail in **2-3 seconds across multiple
jobs simultaneously** with no logs reaching the validate / build /
test step. When this happens the cause is almost always a GitHub
Actions billing issue, NOT a problem with the code:

> *"The job was not started because recent account payments have
>  failed or your spending limit needs to be increased. Please check
>  the 'Billing & plans' section in your settings."*

### How to recognize it

- **Setup-phase failure timing.** All failing jobs complete in
  ≤ 5 seconds (setup-phase only — checkout / pip install alone
  take longer). Real validate/build failures take ≥ 30 seconds.
- **Multiple jobs fail together.** Same `started_at` timestamp
  across `validate`, `Content pipeline`, `Build all papers + commit
  sidecar`, etc.
- **Local reproduction passes.** `bun run scripts/run-validate.ts content/<paper>` exits 0,
  witness-pipeline Python scripts exit 0, no `.lean` changes.
- **Webhook payload says `conclusion: failure`** but no error log
  exists because the job never actually started.

### What to do

1. **Do NOT diagnose as a code issue.** The MCP API does not expose
   job-startup-phase error reasons; treat the unexplained 2-3s
   failure as billing UNLESS the user shares a different error.
2. **Do NOT push retrigger commits** — billing doesn't clear on retry.
3. **Notify the user briefly** and ask whether to (a) skip CI and
   proceed (`/prepare-merge` step 6+, request reviews on the green
   local validate), or (b) wait for billing to clear.
4. **Document the skip in the PR** when proceeding — e.g.
   `[skip-ci: GitHub Actions billing; local validate exit 0]` in
   the comment requesting reviews.

History note (2026-05-29): this rule added after PR #1435 hit
3 consecutive failures with this exact pattern; the user confirmed
"job was not started because recent account payments have failed"
and instructed "skip CI". Local validate had been exit 0 throughout.

### LP / SDP duals — first-class infra (do not skip)

Per `prop:operator-selection-lp` § *dual program*, every operator-
selection / shadow-price / knot-operator-selection compute MUST
emit BOTH primal and dual variables in its witness JSON:

| field | meaning |
|-------|---------|
| `y0_star` | shadow price of the net constraint |
| `y_star` | shadow prices of Frobenius positivity constraints (≥ 0) |
| `active_set` (or `active_constraints` / `active_channels`) | indices `i` with `y_star[i] > 0` |
| `primal_obj` | $\sum_i t_i x_i^*$ |
| `dual_obj` | $n_{\text{target}} \cdot y_0^*$ (= primal_obj by strong duality) |
| `duality_gap` | $|\text{primal\_obj} - \text{dual\_obj}|$ |

**Canonical entry point**:
[`computations/lp_dual_solver.py`](../../computations/lp_dual_solver.py)
exposes `solve_operator_selection_lp(t, G, n_target)` and
`solve_psd_operator_selection_sdp(t, G, n_target)`. Both return
a result whose `.to_dict()` contains all required fields.

**CI enforcement**:
[`computations/lp_dual_witness_validator.py`](../../computations/lp_dual_witness_validator.py)
runs in `witness-pipeline.yml` (warn-only by default; `--strict`
fails CI). Scans every `*.witness.json` whose name or
`description`/`computation` field signals an LP/SDP/operator-
selection compute and verifies the dual fields are present.

**Why this matters**: the dual variables ARE the binding-energy
shadow prices. The active demand channels (`y_star[i] > 0`) are
the "most receptive sub-braids" — they identify which Wedderburn
blocks the bound state actually saturates. Solving only the
primal loses this structural information, which has been the
historical pattern (58 of 58 LP/SDP witnesses on `main` lacked
the dual at the time this rule was added). Do not repeat this
pattern.

**Current baseline.** Run
[`lp_dual_witness_validator.py`](../../computations/lp_dual_witness_validator.py)
for the live count of missing-dual witnesses — do not cite a dated
baseline from AGENTS.md, as new LP/SDP witnesses land regularly.
The validator's narrowed hint list (`lp-dual` /
`operator-selection-lp` / `shadow-price` / `primal-dual` /
`lp-duality`) skips symbolic feasibility certificates and
knot-particle probes that do not compute LP duals.

**Fix per offender**: route the LP/SDP solve through
`solve_operator_selection_lp()` or
`solve_psd_operator_selection_sdp()`; the result's `.to_dict()`
carries every required field.
