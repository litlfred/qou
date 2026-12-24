---
name: latex-validation
roles: [reader, collaborator, owner]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# LaTeX Validation (qou overlay)

**Read the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/latex-validation.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/latex-validation.md)
(`skill_fetch("latex-validation")`). It has every check, the preflight
linter and its classes. This file holds only qou's values for the parts the
sci skill leaves to the project. Where the two differ, the sci skill wins
(bean qou-feso Q3, 2026-12-07). The registry entry is
[`latex-validation.ts`](latex-validation.ts).

## qou's values

| sci placeholder | qou value |
|---|---|
| project contributor instructions | `AGENTS.md` and the skills it links ([`qou-notation`](qou-notation.md), [`qou-lean-rules`](qou-lean-rules.md)) |
| `content/schema/references.ts` | `folio/schema/references.ts` (every `\cite{key}`, every Lean `-- Ref: [key]`, and the source of `references.bib`) |
| `\lean{<Paper>.Namespace.decl}`, `lean/<Paper>/` | `\lean{QOU.Namespace.decl}`, the `lean/QOU/` source tree (e.g. `\lean{QOU.Chapter.my_result}`) |
| the always-run `content-pipeline` CI job | `publish.yml`'s always-run `content-pipeline` job |

## §7 Deformation Parameter Convention (qou)

- The parameter $q$ must **not** appear in definitions, examples,
  lemmas, or theorems before the substrate parameter section
  (Section~\ref{sec:aether-parameter}).
- Categorical dimensions are written as plain integers (e.g.\ `$2$`)
  in the pre-substrate definitions; the $q$-deformed form `$[2]_q$`
  appears only after the substrate parameter is introduced.
- The gauge group is $\mathrm{SU}(2)$ (not $\mathrm{SU}_q(2)$) in
  the pre-substrate material.

## Why the preflight exists here

Three whole classes of fatal-pdflatex bug used to pass `validateLatexAst`
silently and land on `main` needing a manual `fix(latex)` commit each time:
[`docs/audits/2026-06-07-latex-compile-bug-prevention.md`](../../docs/audits/2026-06-07-latex-compile-bug-prevention.md).
