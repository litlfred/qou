---
$schema: folio-memory/v1
id: has-n-points-is-not-a-completeness-guard-and-a-resumable-producer-is-w
label: trap
summary: "\"has ≥ N points\" is not a completeness guard, and a resumable producer is what exposes that"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
**Same PR, and this is the one that could have published a wrong number.**

`chain_binding_closed_form_probe` aggregates a two-species bank and guarded only
with `if len(As) < 3: continue`. That admits a state which is not merely
incomplete but *misleading*:

- **one species banked** — the `continue` skips it silently, and the probe then
  `KeyError`s at `params["nn"]`. Loud, but for the wrong reason, and only by
  luck: a probe that happened not to dereference the absent species would have
  written a witness.
- **both species banked at DIFFERENT A-sets** — both clear `len(As) >= 3`, the
  closed form is fitted on unequal ranges, and every pp-vs-nn comparison runs
  across A-sets that do not correspond. Nothing raises. The witness records a
  comparison that was never made.

**The point is that resumability turns the second case from a corner into the
default.** Before `--budget-seconds`, a bank was written by runs that either
finished a species or contributed nothing; afterwards, a bank mid-drain
routinely holds pp at `{2,3,4,5}` and nn at `[]` or `{2,3}`. Measured, while
fixing this: exactly that state.

So when you make a producer resumable, re-read every **consumer's** assumption
about the states its input can be in. The guard that was adequate against
"finished or absent" is not adequate against "partial", and the failure is
silent in exactly the case that matters.

The sibling `logratio_exactly_extensive_probe` had the species half of this from
a Copilot review; neither had the A-set-agreement half.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
