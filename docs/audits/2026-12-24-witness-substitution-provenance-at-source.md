# Witness substitution: provenance at the source (bean `qou-a28x`)

Date: 2026-12-24. Corpus `fb8bc576c6` (origin/main). Platform pin `3c4d9a7cc`.

## 1. The question

`folio/pipeline/witness-substitution-audit.ts` finds blocks whose prose quotes
high-precision numbers that no declared witness carries. On main today:

    5042 blocks scanned, 453 quoting high-precision literals, 357 failing
      unsourced-literal      79 blocks
      no-witness-declared   278 blocks
      externally-attributed  42 blocks (reported, not failing)

The bean's 2026-08-16 and 2026-12-23 notes conclude that matching numbers
cannot close this, and that the fix is provenance at the source: a quoted value
rendered from a named witness field. This note sets out that design.

## 2. The mechanism already exists

The audit's docstring and the bean both say there is no substitution mechanism.
That was true on 2026-08-10. It stopped being true on 2026-09-30:

- Platform #1591 added the Liquid value resolver
  (`cat-harness-tools/pipeline/liquid-values.ts`). It reads
  `{{ qou.computations.<witness>.<json path> | precision: N }}` and prints the
  same number in the PDF, the blueprint and the site. `precision: N` rounds
  half-even to N significant digits in string arithmetic, so a 70-digit witness
  survives. A reference that fails to resolve prints a visible
  `⟦unresolved: …⟧` marker instead of an empty string.
- Platform #1620 validates every reference by the `:val` rules:
  `val-resolves`, `val-precision-bounded`, `val-filter`, and
  `val-block-computation` (the block cites a witness that its `computation`
  does not declare).
- The 2026-11-20 subdirectory and markdown fixes
  (`docs/audits/2026-11-20-vs-witness-substitution-measurements.md`) are on
  the pinned platform: `render-markdown.ts` calls
  `substituteValuesInMarkdown(resolveLiquidValues(…))`.

On main, 516 such references are in use across 55 `.md` files, all in
`quantum-observable-universe`. No other folio uses one yet.

So **no new rendering mechanism is needed.** What is missing is adoption, and
a source table for the values many blocks share.

## 3. Prototype: five blocks

Five failing blocks quote one number only, `q_0 \approx 1.10998`, and declare
no witness:

| block | file |
|---|---|
| `rem:quantum-dilog-convergence-scope` | `quantum-observable-universe/mass-archimedean-realisation/` |
| `rem:q-deformed-nuclear-models-comparison` (2 places) | `quantum-observable-universe/observations/` |
| `rem:qou-obstruction-millennium-specializations` | `speculative-open-problems/cross-problem-unification/` |
| `rem:six-rung-obstruction-hierarchy` | `speculative-open-problems/cross-problem-unification/` |
| `rem:ym-coamenability-and-continuum-walls` | `speculative-open-problems/yang-mills-framing/` |

Each now writes
`{{ qou.computations.q-pinning-50-digit.derived_50_digit.q | precision: 6 }}`
and declares `computations/q-pinning-50-digit.witness.json` (script
`computations/q_pinning_50_digit.py`) in `computation`, as
`rem:skein-mass-relation` already does. That witness is the anchor-defining one
(`q0Anchor: "muon"`, the CODATA 2022 muon pin of the 2026 owner ruling in
`skills/local/precision-goals.md`).

Measured:

- Rendered by `resolveLiquidValues` with the qou scope: all six places print
  `1.10998`, the same characters as before. No reader-visible change.
- `witness-substitution-audit.ts`: **357 → 352 failing**,
  `no-witness-declared` 278 → 273.
- `scripts/kg-update-check.sh --check`: PASS.
- The two `speculative-open-problems` blocks are the first references outside
  the main folio; they resolve, because `computations/` is declared by the qou
  instance, not by one folio.

No mathematical statement, proof, Lean file or scored value changed.

## 4. What the remaining 352 need

`--suggest` sorts them by the evidence a match gives:

| kind | blocks | what closes it |
|---|---|---|
| COMMON: every literal is a shared constant (`q_0`, `Vol(4_1)`, `1/α`, …) carried by more than 3 witnesses | 137 | a reference to that constant's **one source field** (section 5); mechanical once the source table exists |
| AMBIGUOUS / WEAK / UNIQUE coverable by declaration | 52 | per-block judgement; the 2026-08-16 notes show matches alone attach false sources |
| PARTIAL | 30 | the same, plus a producer for the uncovered literals |
| ORPHAN: a literal in no witness | 9 | a producer, or a `literal-source` marker naming the external source |
| unsourced-literal against a declared witness | 79 | stale value or arithmetic done by hand: re-read each |

The 137 shared-constant blocks are the large, safe class, and the prototype is
one of them.

## 5. The one design decision: which field is the source

A shared constant appears in many witnesses, and they do not all agree. Measured
for `q_0`:

- `computations/q-pinning-50-digit.witness.json` carries
  `1.109978595642739046681795129…`, the CODATA 2022 muon pin.
- **2927** witness files carry `1.10997858275138…`, the frozen pin that the
  owner ruling retired. Only 194 carry the live value.

  > **Correction (2026-12-27, bean `qou-a28x`).** `1.10997858275138…` is not a
  > retired pin. It is the **proton** pin, the compute default (owner rulings
  > 2026-08-07, 2026-08-15 R2); the retired frozen muon pin is
  > `1.1099785955573347`. The owner then ruled (card 2026-12-27 15:07Z) that a
  > bare $q_0$ means the proton pin and the muon pin is written $q_0^{(\mu)}$.
  > `folio/values/constant-sources.json` now has two rows: `q_0` reads
  > `computations/q0-proton-pin-50-digit.witness.json`, `q_0_mu` reads
  > `q-pinning-50-digit.derived_50_digit.q`.

Both round to `1.10998` at six digits, so the prototype is unaffected. But a
ten-digit quote taken from a downstream witness would publish the retired value
through a reference that validates. **The source of a shared constant must be
the witness that defines it, never a downstream copy.** That is the meaning of
"provenance at the source" for this class.

So the design is:

1. **A source table.** For each shared constant, one row:
   `symbol → witness field`, for example
   `q_0 → computations.q-pinning-50-digit.derived_50_digit.q`. Everything
   else that carries the number is a consumer.
2. **Migration.** A literal is rewritten to a reference only when it rounds to
   the source field at its own precision. The rewrite also declares the source
   witness in the block's `computation`. Renders stay identical, which the
   migration checks per file, as it was checked here.
3. **The audit learns references.** `witness-substitution-audit.ts` reports
   how many quoted values are references, and its docstring stops saying no
   mechanism exists.

## 6. Where the source table lives: the platform question

Two homes are possible:

- **A. In qou, with no platform change.** The table is a small JSON file in
  qou, read by the qou migration script and the audit. Authors write the full
  Liquid path, as the 516 existing references do.
- **B. In the platform, as a named alias.** The instance declaration gains a
  `liquid.aliases` map, so authors write `{{ qou.q0 | precision: 6 }}`, and the
  resolver and validator expand it to the source field. The table and the
  short name are then one thing, checked by `val-resolves`.

B is shorter to write and keeps one table for every target. It is a change to
the platform's Liquid grammar, which other instances also read. A needs nothing
outside qou and can move to B later without changing any rendered output.

The 2927 stale witnesses are a separate finding about producers, not about
rendering. They are recorded here and not touched.

## 7. Decision

The owner chose A on 2026-12-24 (DR-2573). The source list is
[`folio/values/constant-sources.json`](../../folio/values/constant-sources.json),
starting with `q_0`.
