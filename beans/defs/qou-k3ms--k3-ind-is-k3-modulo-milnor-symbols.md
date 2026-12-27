---
# qou-k3ms
$schema: bean/1.0.0
title: "Lean: K_3^ind(R) as defined through homology is K_3(R) modulo the Milnor symbols"
status: completed
type: task
priority: normal
created_at: 2026-12-27T05:56:45Z
updated_at: 2026-12-27T05:56:45Z
parent: qou-c6tz
---

Issue #20478. Branch `claude/project-thread-9aspad`, commit e146e8a201. The Lean is written and compiles with the standard axioms only: `MilnorSymbol.ker_toRationalKInd`, `MilnorSymbol.rationalKIndEquiv`, `MilnorSymbol.suslinEquivSymbols` (files PrimitiveDecomposable, AbelianHomologyGenerators, TensorGL, RationalKProduct, MilnorSymbolQuotient in MathlibExt).

Not formalised: that `KProduct.kProd` is the product of homotopy groups of BGL(R)^+ under `KTheory.rationalKEquiv`. The reason is in the docstring of RationalKProduct.

Next: the owner's decision to open the pull request.

Owner chose "Open it, merge when green" on 2026-12-27. Pull request #20510, handed to the merge queue.

Merged 2026-12-27 as 2ef75148d0 (#20510).
