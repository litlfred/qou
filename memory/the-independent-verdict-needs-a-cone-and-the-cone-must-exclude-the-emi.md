---
$schema: folio-memory/v1
id: the-independent-verdict-needs-a-cone-and-the-cone-must-exclude-the-emi
label: stable
summary: "the `independent` verdict needs a cone, and the cone must exclude the emitter"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
A file-local grep answers "does this source mention q0", which is not the
question. A transitive import cone answers it — but a naive one marks **every
witness-writing producer** as reading q0, because `qou_substrate/witness.py` is
imported by all of them and legitimately mentions `q_parameter`, `q_at`,
`q_muon_at`, `_q0_value_for_anchor`: it is the module that STAMPS the anchor.
Exclude `witness`, `witness_base`, `_precision` from the cone.

Measured on 10 producers a grep called clean: **3 of the 10 do read q0** —
`gs_filtration_jet_shape_magic_probe` (depth 2 via `hecke_core_symbolic`),
`shell_shadow_price_magic_contrast_probe` (depth 2 via `mass_endomorphism`,
plus `markov_peel`, `mass_at_3A_proper`, `_li_2_q_util`, ...), and
`milnor_a4_deficit_h_form`, which hardcodes the proton pin as
`sp.Rational(2584370278640139188197914756009, 2328306436538696289062500000000)`
= `1.1099785827513805166...` — 16 significant digits of agreement with the
canonical `1.1099785827513808075...`, rel dev `2.62e-16`, denominator
`2^8 * 5^40` (decimal-exact from a ~17-digit string, so not `Fraction(float64)`
but carrying its precision, under a field named `q0_pin_exact_rational`).
Declaring any of those three `independent` would have written a silent claim —
exactly what `build()`'s `require_declared` rule exists to prevent.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
