# External Lean checking tools: review for qou (2026-12-03)

Owner, 2026-12-03: *"review these tools for incorporation and QA sidecars/usage
as MCP skills/tools"*. qou is on Lean **v4.24.0** (`lean-toolchain`). Each tool
below was checked for a v4.24-compatible release; the ones marked "piloted" were
run in this container.

| Tool | What it checks | v4.24 | Status | Recommendation |
|---|---|---|---|---|
| lean4checker | replays a module's declarations through the kernel | tag `v4.24.0` | **piloted**: `QOU.Information.IdealGasSiteCounting` and `QOU.Transcendental.Information.IdealGasFreeEnergy` replay clean, 2 s each, against the restored oleans | **Adopt** as a lean-qa gate that needs `LEAN_PATH` (unknown without a built library), run on changed modules |
| Mathlib `#lint` (unusedArguments, checkType, defLemma, simpNF, unusedInstancesInType) | unused hypotheses (vacuity), bad simp lemmas | in Mathlib | **piloted**: `#lint only unusedArguments defLemma checkType in <ns>` runs through lean-direct | **Adopt**: unused hypotheses are the cheapest vacuity signal; gate per changed namespace |
| Plausible (`plausible`, formerly slim_check) | random counterexamples to decidable statements | already a Lake package | not piloted | **Pilot** on statements over ℕ/ℤ/ℚ only; it cannot test generic-ring statements, which is most of qou |
| Hypothesis ablation (replace a hypothesis by `True`, re-check) | hypotheses the proof never needs | n/a (a script) | not piloted | **Pilot** after `#lint unusedArguments`, which catches the same thing more cheaply for top-level binders |
| `Nonempty` witness for carriers | a conjecture class whose fields are contradictory | n/a (a pattern) | not piloted | **Adopt as an authoring rule** for §3b-cond classes; complements `proof-no-empty-prop-carrier` |
| lean4export | exports the environment for external kernels | tag `v4.24.0` | not piloted | Needed only for the kernels below |
| lean4lean, nanoda | independent kernels | no v4.24 tag | not piloted | **Skip for now**; revisit when the toolchain moves |
| Comparator | checks a proof against a trusted statement file | `v4.25.0-rc2` only | not piloted | **Skip until the toolchain moves to v4.25**; then it is the strongest statement-integrity check |
| SafeVerify | same as Comparator, older | no v4.24 tag | not piloted | **Skip** |

As MCP tools: lean4checker and `#lint` fit behind the lazy `lean-lsp` server
(`scripts/mcp-lazy.json`) as on-demand checks; the rest should stay scripts.
Their verdicts belong in `test/results/lean-qa/` like the other gates, not in
block sidecars, because they judge library modules that have no sidecar.
