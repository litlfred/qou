---
# qou-elwg
$schema: bean/1.0.0
title: "One Lean theorem for every item: variational equations, parameter uniqueness, heat kernel on Hecke blocks, figure-eight row"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T13:20:09Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21289

Pages: variational-equations; substrate-parameter-unique; q-heat-kernel-spectral-decomposition; b1-figure-8-row-theorem.

## Done when
- [ ] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at cf79d2d2b0, on 2 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at cf79d2d2b0: the five page texts with their proofs, the five theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here without errors (oleans reused only for byte-identical files, all sources equal the commit). Each theorem depends only on propext, Classical.choice and Quot.sound.

Signed as they stand: the uniqueness of the substrate parameter, the content-Casimir formula, and the heat equation on the Hecke blocks. In the content-Casimir formula the signs, the shift from `k` to the entry `k + 1`, and the case `q = 1` are right.

Signed on two clauses:

1. **Figure-eight row, the trace.** The page defines `tr_q(x) = tr(K^{⊗4} x)`. In `figure_eight_row_every_item` the trace is `qTr`, which is defined as `δ⁴` times the normalised trace `tau`, and the theorem does not say that the two agree, although its docstring does (item 3). `qTr_eq` proves it, and `cell_two_two_every_item` has it as an item. Take it into the named theorem, and also the statement over a commutative ring (last sentence of the page), or name `cell_two_two_every_item` for that sentence in the author note.
2. **Variational equations, the header of the Lean file.** The theorem and the page are right. But the header still says that three equations "emerge from δS_q = 0", the first of them the gravity equation, and `UnifiedAction` is described as "All three equations emerge from a single variational principle". The structures only store the equations, and nothing derives the gravity equation; `frobenius-form-variation` shows that the variation of the integral does not fix its coefficient. Correct the header and the two docstrings to what `variational_equations` proves.

**Two clauses settled, read at c648136afd.** (1) `figure_eight_row_every_item` states the trace as `q⁻⁴` times the trace with `W q 4`, and the author note names `cell_two_two_every_item` for commutative rings. (2) The header and the docstrings of `variational-equations.lean` say that the gravity equation is not derived. All five pages are signed. Compiled here; axioms propext, Classical.choice, Quot.sound.
