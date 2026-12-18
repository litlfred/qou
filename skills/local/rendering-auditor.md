---
name: rendering-auditor
roles: [reader, collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `rendering-auditor` skill
  (multi-pass rendering auditor for content blocks). Holds only qou's
  notation-register rows for Pass 2; read the sci skill first.
allowed-tools: Read Grep Glob Bash Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Rendering Auditor (qou overlay)

**Read the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/rendering-auditor.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/rendering-auditor.md)
(`skill_fetch("rendering-auditor")`). It has every pass, the commands, the
viewer checks and the report format. This file holds only qou's notation
rules for **Pass 2** (where the sci skill says "the project's notation
register"). Where the two differ, the sci skill wins (bean qou-feso Q3,
2026-12-07). The register itself is [`qou-notation`](qou-notation.md)
(§7aa register, §7a Hecke-skein); fixes are in
[`rendering-fixes`](rendering-fixes.md) (F11).

## Pass 2 rows for qou (replace the sci skill's generic register rows)

| Check | Severity | How |
|-------|----------|-----|
| Notation register compliance (qou-notation §7aa) | **error** | Verify font register: fraktur for particles/energy/mass, bold for categories, calligraphic for bundles, etc. |
| No notation collisions | **error** | Check for `$c$` used as charm (should be `$\mathfrak{c}$`), `$E$` standalone (forbidden), `$\gamma$` for vortex (should be `$\varrho$`), `$m$` for categorical mass (should be `$\mathfrak{m}$`) |
| Hecke-Skein convention (qou-notation §7a) | **error** | Hecke generator is `$\sigma_i$` (not `$T$`); same symbol serves braid generator in $B_n$ and its image in $H_n(q)$. Jones polynomial is `$J_K(q)$` not `$V_K(t)$` |
| Category notation uses bold `$\mathbf{C}$` | **error** | Flag calligraphic `$\mathcal{C}$` for categories (reserved for sheaves/bundles) |
| Fibre functor is `$\tau$` | **warning** | Flag `$\omega$` or `$U$` used as fibre functor |
| QOU tuple is `$(\mathbf{C}, \theta, G, \mathcal{S})$` | **warning** | Flag deprecated 5-tuple `$(M, \theta, G, P, E)$` |
| Numerical `$q = 1.1097...$` only in intro/Ch7/Ch9 | **warning** | Flag specific numerical values of `$q$` outside allowed chapters |

In qou, a Lean identifier in a table cell is written `` `QOU.Foo.bar_baz` ``
→ `\texttt{QOU.Foo.bar\_baz}`.

### Common notation violations

```
# Wrong register
$m$ for categorical mass      → should be $\mathfrak{m}$
$E$ standalone                → forbidden; use $\mathcal{S}_p$, $\mathbf{E}$, or $\mathcal{E}_q$
$\gamma$ for vortex           → should be $\varrho$
$\mathcal{C}$ for a category  → should be $\mathbf{C}$
$T$ or $T_i$ for a braid generator → should be $\sigma_i$ (qou-notation §7a)
$V_K(t)$ for Jones polynomial → should be $J_K(q)$

# Ambiguous physics terms without categorical backing
"energy" without referencing $\mathbf{E}_q$
"mass" without referencing $\mathfrak{m}$
"force" without categorical definition in uses[]
```
