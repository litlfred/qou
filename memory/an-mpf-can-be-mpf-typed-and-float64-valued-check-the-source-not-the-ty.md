---
$schema: folio-memory/v1
id: an-mpf-can-be-mpf-typed-and-float64-valued-check-the-source-not-the-ty
label: trap
summary: "an `mpf` can be mpf-TYPED and float64-VALUED; check the SOURCE, not the type"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`pyhecke.wedderburn.q_hook_product` / `q_factorial` / `wedderburn_weight` accumulate
`mp.mpf(1) * q_int(k)` over **`q_parameter.q_int`, which is float64** (`Q` is a
Python float). They return `mpf`, print 40 digits, and carry ~16. So `isinstance(x,
mpf)` is **not** evidence of precision and neither is the digit count of its repr —
resolve the value to its arithmetic source. The exact route already exists:
`qou_substrate.constants.q_int_at`, or `(Q_MP**n - Q_INV_MP**n)/HA_MP`.

Measured 2026-09-12 on `C_λ = m_e·H_q·y_λ·ρ_λ`: excising the float64 from `μ_λ`/`s_*`
removes **2.4946976e-16** and the `q_int` route still **leaves 1.0212424e-15** —
4× more than was removed. Root fix is 124 py files / 243 witnesses (`qou-oiz3`), so it
is an owner call, not a sweep. **`_Q_FRAC` from `pyhecke.gram` is NOT the exact q**:
it is the engine's rational `1.11`, 1.93e-5 from the anchor. `_Q_MP` carries 50
digits (9.91e-52 from `q_at(90)`) — **below `OUTPUT_DPS = 60`**.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
