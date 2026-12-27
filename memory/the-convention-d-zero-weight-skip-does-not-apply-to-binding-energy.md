---
$schema: folio-memory/v1
id: the-convention-d-zero-weight-skip-does-not-apply-to-binding-energy
label: trap
summary: "the convention-D zero-weight skip does NOT apply to `binding_energy`"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Its accumulator weights by `lp_shadow_price = w/d − 1/[k]_q!` (Plancherel-based)
and its Frobenius leg by Plancherel `w_λ` — neither vanishes on ≥3-row shapes.
Exactly-zero scale occurs only on the twelve 1-dim trivial/sign blocks (and not
on (7),(8),(9),(11) and their columns: `w/d − 1/[k]!` cancels only to a
rounding residue, scale 5e-74 … 1.3e-73 MeV, measured). ≥3-row shapes
are 96–98.5 % of kernel time (k = 8, 9), so a convention-D re-weighting would
be a ~25–70× speedup (from those shares) — and a PHYSICS change, owner-gated. What did ship is a
byte-identical memo: the accumulator, the SDP leg and the Frobenius
`include_inter=True` leg send the kernel the IDENTICAL request.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
