---
name: lean-substantive-pass
roles: [collaborator, owner]
user_invocable: true
description: >
  qou overlay of the folio-assistant-sci `lean-substantive-pass` skill:
  convert abstract `holds : Prop` placeholder stubs into typed sub-claim
  contexts. Holds only the anti-laundering guard, qou's field vocabulary and
  the rule on generic types.
allowed-tools: Read Edit Write Bash Grep Glob Skill
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Lean Substantive Pass (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/lean-substantive-pass.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/lean-substantive-pass.md)
(`skill_fetch("lean-substantive-pass")`).
It has the three escalation levels, the split patterns, the scripts and the
checks. This file holds only what is qou's; where the two differ on a qou
rule, this file wins. Read `content/` in the sci skill as `folio/`.

> **STRICT Anti-Laundering Guard ([`lean-proof-vacuity-audit.md`](lean-proof-vacuity-audit.md) §1, §10, §11 & `BP007b`):**
> Context classes (`class FooContext`) are **ONLY** valid for genuine **§3b-cond conditional theorems** where the class encodes *hypotheses* (with an explicit conditional banner in `.md` and a `def trivialModel` consistency witness) and the theorem **derives** its conclusion by composing ≥2 steps. **NEVER** wrap a theorem's conclusion into `claim_i` and project it verbatim (`:= ctx.claim_i`) to claim an unconditional proof, and **NEVER** place `*Context` wrappers inside Tier-A (`MathlibExt`) or the 6 Tier-B Lean Reservoir community libraries! Verify all edits single-threaded via `LEAN_NUM_THREADS=1 nice -n 15 bash scripts/lean-overlay-env.sh` and `nice -n 15 python3 scripts/lean-best-practices-lint.py --diff`.

## qou's field vocabulary

When a block uses standard QOU vocabulary, declare these fields:

| Manuscript word | Lean field |
|-----------------|-----------|
| substrate parameter `q` | `q : ℝ` (+ `q_gt_one : 1 < q` when needed) |
| Hecke parameter `h = q − q⁻¹` | `h : ℝ` + `h_eq : h = q - q⁻¹` |
| proton count `Z` | `Z : ℕ` |
| neutron count `N` | `N : ℕ` |
| mass number `A = Z + N` | `A : ℕ` + `A_eq : A = Z + N` |
| electron mass `m_e` | `m_e : ℝ` (CODATA input) |
| categorical object `A` | `CategoricalObj : Type` |
| Hecke algebra `H_n(q)` | `HeckeAlgebra : Type` or `HeckeAlgebra : ℕ → Type` |
| partition `λ ⊢ n` | `PartitionIdx : Type` |
| braid representative | `Braid : Type` |
| LP shadow price | `shadow_price : ℝ` or named per channel |
| classical Plancherel | `w_λ : PartitionIdx → ℝ` |
| q-deformed Wedderburn | `w_tilde : PartitionIdx → ℝ` |

Also: a table of moves (R1/R2/R3/Markov-I/II) becomes one `claim_<move_name>`
Prop per row; a numerical formula `Q = ... × m_e × ...` becomes a typed
`claim_formula : Q = ... * m_e * ...`; and `h = q - q⁻¹` is a named field with
its equation, not a repeated expression.

## Keep types generic

Per AGENTS.md §7c (archimedean wall), keep types generic unless the
specific construction requires `ℝ`. `Matrix R d₁ d₂`,
`Polynomial R`, `Finset.sum` are all generic-typeclass-friendly.

## Examples

Hand-crafted patterns: Descartes batch 1 commit `014132c8d` and BraidKnot
batch 2 commit `f13953512`.
