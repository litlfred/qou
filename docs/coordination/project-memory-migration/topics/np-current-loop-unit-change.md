---
name: np-current-loop-unit-change
description: 2026-12-05 weak-current loop J doubles n−p cell to 1.912 MeV but is a unit change; PR 11758 scope (a)
---
Thread "Derive n–p flavour ranks and EM term", PR #11758, issue #11757, branch claude/project-thread-1c80wq.
- Loop J = Δ(E)Δ(F) is not a function of V³ (outside #11717 sector no-go). Unnormalised per-state reading 1.912 MeV at q₀ (near strong targets 1.66–1.87), but = (tr J/3)·unital state, state inside no-go window [0.9474,0.9502]. Non-unital (value 2 on 1_W at q=1), so excluded by per-state ruling (#11699); axial (g_A), while strong shift is scalar g_S≈1.
- Lean QOU/Nuclear/NPCurrentLoopUnit.lean (sorry-free). Do not re-propose the loop as the strong unit; gap stays in U(q₀).
- Trap: `linear_combination` needs `import Mathlib.Tactic.LinearCombination`.
Related: [[np-em-total-density]], [[np-em-unit-magnetic]]
