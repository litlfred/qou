---
name: category-theory
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `category-theory` skill: diagram
  chasing, universal properties, functorial translation and whiskering in
  Lean 4. Holds only the paper's running example, its rule on the parameter
  q, the PawLei basis and the notation checks.
allowed-tools: Read Write Edit Bash Grep Glob
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Category Theory Formalization (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/category-theory.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/category-theory.md)
(`skill_fetch("category-theory")`).
It has the tactics, the glossary requirements, the Lean patterns and the
checklist. This file holds only what is qou's; where the two differ on a qou
rule, this file wins. Read `content/` in the sci skill as `folio/`.

## Deformation parameter

The parameter $q$ must **not** appear before the substrate parameter section.
In pre-substrate material:

- Categorical dimensions are plain integers ($2$, not $[2]_q$)
- The gauge group is $\mathrm{SU}(2)$, not $\mathrm{SU}_q(2)$
- Examples use $\mathcal{O}(\mathrm{SU}(2))$, not $\mathcal{O}_q$

## Running example

Definitions in Ch.1 use a single running example that builds progressively:

1. $\mathbb{C}[z]$ and $\mathcal{O}(\mathrm{SU}(2))$ (rigid monoidal)
2. $(\mathrm{Rep}(\mathrm{SU}(2)),\, \mathcal{O}(\mathrm{SU}(2)),\, \tau)$
   (quantum universe)
3. Same triple with the four observability axioms verified (QOU)

Each example uses "Continuing Example~\ref{...}" to chain them.

## PawLei basis and cross-paper dependencies

The **PawLei basis** (Pawlowski–Leitner, abbreviated PawLei) provides a
canonical basis for intertwiner spaces
$\mathrm{Hom}_{\mathrm{SU}(2)}(V_j,\, V_{1/2}^{\otimes n})$.

This depends on the **PBW theorem over commutative rings** (`cor:pbw` in the
`unital-groebner-bases` paper), which is a cross-paper dependency:

```typescript
uses: ["unital-groebner-bases:cor:pbw"],  // qualified cross-paper ref
```

Lean declarations use the `PawLei` prefix:

- `QOU.PawLeiBasis` — basis structure
- `QOU.PawLeiInnerProduct` — orthogonality
- `QOU.pawLeiDim` — dimension formula

The chain: PBW (Gröbner bases) → $U(\mathfrak{su}(2))$ monomial basis
→ contraction with volume form $\epsilon$ → PawLei basis for intertwiners →
hadron decomposition.

## Checks

- `lean.ref` is `"qou:QOU.<PascalCaseName>"`; verify with `lean_hover_info`.
- Categories use bold notation ($\mathbf{C}$, $\mathbf{Mod}_R$), not
  calligraphic $\mathcal{C}$; the constructor $\mathrm{Rep}$ is roman.
- No $q$ appears before the substrate parameter section.
