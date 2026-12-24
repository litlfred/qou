---
name: language-trap-agent-audit
description: >
  qou overlay of the folio-assistant-sci `language-trap-agent-audit` skill: an
  agent reads each prose block in full and judges the ten language-trap
  categories. Holds only the owner's directive, qou's standing traps in
  numbers and notation, and the cases its rules come from.
roles:
  - collaborator
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Language-trap audit (qou overlay)

**Follow the science skill first:**
[`folio-assistant-sci/skills/content/authoring-math/language-trap-agent-audit.md`](../../folio-assistant-sci/skills/content/authoring-math/language-trap-agent-audit.md)
(`skill_fetch("language-trap-agent-audit")`).
It has the ten categories, the false-positive classes, the per-block
procedure, the ten criterion ids, and the rules for batches and merges. This
file holds only what is qou's; where the two differ on a qou rule, this file
wins.

## In qou

- **Every prose-bearing block gets the reading** (owner directive
  2026-08-15); the script alone is not the audit.
- **Record once per criterion, after the fixes** (bean `qou-supr`). Measured
  across the corpus: 215 criterion slots carried two entries from one batch,
  and 28 of them held contradictory verdicts on the same text.
- **Use the ten ids as written.** 419 blocks of the first campaign had
  verdicts under other spellings, which joined to nothing until `a89de3169`.
- **Take the union of agent entries on a conflict** (bean `qou-tqr9`): 7381
  entries were lost and recovered once.

## qou's standing traps, to report while you read

Never fix mathematics inline.

- **q₀ pins.** Proton `1.1099785827513808` is the compute default
  (owner directive 2026-08-07); muon `1.10997859555733471` is the ideal
  CAL-2 pin. The string `1.109978595554181` is the **old muon value**:
  arithmetically correct (it solves the CAL-2 identity and back-implies
  CODATA m_μ/m_e to 12 digits), so report it as an out-of-date pin, not a
  corrupt number; its usual presentation labels 16 digits "(50 dps)". The
  rounding `1.1097` **is** a genuine producer-input error. Say which of the
  three a table's values actually reproduce. The current pins are in
  [`precision-goals`](precision-goals.md), which wins where it differs.
- **Conventions** ([`qou-notation`](qou-notation.md)). Skein
  `L₊ − L₋ = (q−q⁻¹)L₀`; generator `σᵢ`, never `T`; Jones `J_K(q)`, never
  `V_K(t)`.
- **Vol(4₁) = 2·Cl₂(π/3) ≈ 2.0299.** Most survivors compute the right
  value under the wrong name, so check the arithmetic beside the name
  before calling it an error.
- **Absolute-mass excision** (2026-08-11): `m_p ≈ 938.27 MeV` is never
  a framework prediction. Ratios, bindings, Q-values and splittings are.
- **Sweep damage** seen here: "non-by definition" garble; floods of
  intensifiers where a hedge was removed; `the canonical formalism` or
  `the formal derivation` standing in for a script name; and `canonical`
  put for `numerical(ly)` ("is canonical hostile").
- **Braid words.** Where a table gives one, compute the closure's component
  count. The label can be wrong at the **witness**:
  `confinement-operator-selection.witness.json` calls `σ₀σ₁` the Hopf link
  (it closes to 1 component) and `σ₀σ₁σ₀` the trefoil (2 components). Say
  which findings a block inherits.
- **Range test, worked case.** `J_{4₁} = q⁻²−q⁻¹+1−q+q²` is `u²−u−1` in
  `u = q+q⁻¹ ≥ 2`, hence `≥ 1` for every real `q > 0`, so a printed `0.7854`
  is no pin defect. In the same table `−q⁴+q³+q` has global maximum 1 and
  was printed as 3.5832.
- **`J(1) = 1` is a weak check.** Seven torus rows in one table carry a
  spurious `q^{1−g²}` factor, which moves neither `J(1)` nor the span.

## Claims about the past, worked cases

In the first campaign every numeric finding held up when recomputed, and three
claims out of three about a file's past or existence were wrong:

- "These `lean.ref`s resolve to nothing": both resolve, through the Lean file
  beside the block, which is looked at first
  ([`qou-lean-rules`](qou-lean-rules.md) §0a) and which a search of the
  library tree misses.
- "The sweep destroyed these tables": the accused commit has 1 insertion and
  0 deletions.
- "Two divergent copies of the canonical solver": one is a 31-line re-export
  of the other.

Sessions here often run on a shallow clone, where every file looks added at
the boundary; a `--deepen=200` timed out at two minutes. Ask the remote
(`gh api`) instead.
