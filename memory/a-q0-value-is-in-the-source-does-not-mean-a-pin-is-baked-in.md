---
$schema: folio-memory/v1
id: a-q0-value-is-in-the-source-does-not-mean-a-pin-is-baked-in
label: trap
summary: "\"a q0 value is in the source\" does not mean \"a pin is baked in\""
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`computations/audits/producer_baked_pin_audit.py` decides by VALUE (it parses
and evaluates literals and `Rational`/`Fraction`/`mpf`/`Decimal` calls), which
is what closes the import-cone trace's documented blind spot: a pin written as
`sp.Rational(num, den)` is invisible to a `1.1099785` prefix match.

But a `BAKED_PIN` verdict answers only "is a q0-valued literal present". Two
of the 27 proton producers flag, and **neither bakes a pin** —
`alpha_scale_is_outside_the_trace_probe` and
`extensive_carrier_scale_inversion_probe` carry `1.10997858` inside a
`Q_50_DIGIT_STR.startswith("1.10997858")` **guard** asserting the proton
anchor (added by a Copilot review on #6443). Read as a pin, they would have
been mislabelled — when in fact they self-assert the correct anchor, which is
stronger evidence than either audit gives.

Read the line before acting on the verdict.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
