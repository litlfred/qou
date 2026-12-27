---
$schema: folio-memory/v1
id: fmt-is-not-the-universal-answer-see-draining-raw-float64-md
label: trap
summary: "`fmt()` is not the universal answer (see `draining-raw-float64.md`)"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Right for a **computed** value, **wrong for a READ one**: `fmt(mpf("2.2245662"))` prints
a 9-sig-fig measurement to 60 digits — emit the source's decimal **text verbatim**
(`ame_2020_binding_energies.py`). **Read `draining-raw-float64.md` first**: float→string
is not automatically a drain (`mp.dps` defaults to **15**); raising dps *manufactures*
digits against a ±1e-12 divisor; a 2⁻⁵⁴/2⁻⁵⁵ residue is the arithmetic floor.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
