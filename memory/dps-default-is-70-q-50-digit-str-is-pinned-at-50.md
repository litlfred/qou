---
$schema: folio-memory/v1
id: dps-default-is-70-q-50-digit-str-is-pinned-at-50
label: stable
summary: "`_DPS_DEFAULT` is 70; `Q_50_DIGIT_STR` is pinned at 50"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`qou_substrate/constants.py`, since 2026-09-19. It was a survivor of the old serialization
floor (`precision.py:80-82` records the 2026-05-31 move to 60/70 and did not carry it), so
the whole `_MP` family ran 20 digits below what `COMPUTE_DPS` entitles a caller to assume.
`Q_50_DIGIT_STR` is deliberately NOT on `_DPS_DEFAULT` — its name is its specification, and
leaving it at 50 is what holds the blast radius at **116** committed witnesses rather than
**525**. That second 50-dps channel (`mpf(Q_50_DIGIT_STR)`, e.g.
`pyhecke.constants.alpha_em_inv_mp`) is **still open**.

Not an anchor change, and verify it the same way if you touch it:
`q_pinning_50_digit.py` passes the dps EXPLICITLY (`q_at(mp.dps)` at `:108`), so the
anchor-defining witness is a function of `COMPUTE_DPS`, never of `_DPS_DEFAULT` —
re-running it across the bump leaves `q0Value` byte-identical.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-stable.md` (owner card "Traps and stable facts only")._
