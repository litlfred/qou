---
# qou-btqh
$schema: bean/1.0.0
title: 'GAP: drain upstream float64 feeding braid-encoding-audit cross-check (option_b_proton_mass_full_chain + markov-trace-assembly)'
status: completed
type: task
priority: normal
created_at: 2026-09-03T11:07:00Z
updated_at: 2026-09-04T06:37:37Z
---

Split off from qou-6sts (raw-float64 ratchet drain, 2026-09-03). The
braid-encoding-audit witness cannot reach 0 dirty float64 fields by a
producer-side fix, because 6 of its fields ECHO float64 stored upstream:

- `tr_M_cross_check.proton.phase_1_6_closed_form` and
  `.electron.phase_1_6_closed_form` read `tr_M_at_q0` from
  `option-b-proton-mass-full-chain.witness.json` — **float64 in that upstream
  witness** (producer `computations/option_b_proton_mass_full_chain.py`).
- `.markov_trace_assembly_chain` reads `target_value` from
  `markov-trace-assembly-proton.derivation.json` — likewise float64.
- `.axiomatic_content_block` (1.88432) is a hardcoded 6-sig-fig content-block
  quote consumed by an assertion.
- the two assertion metrics comparing those float64 quantities.

Fix at the SOURCE: make `option_b_proton_mass_full_chain.py` and the
markov-trace-assembly producer carry `mpmath.mpf` end-to-end and serialize with
`_precision.fmt`, then re-run braid_encoding_audit.py; the 6 residual fields
should clear to full precision. Do NOT stringify the upstream floats downstream
to fake a ratchet pass (that is the 'float64 input poisons the result' anti-pattern).
Run scripts/precision-gates.sh --changed at each producer. This is a cross-producer
change (2 upstream producers + 1 content-block quote), out of scope for the 6sts
producer-side drain.

DRAINED (2026-09-04). 4 commits pushed on claude/cool-johnson-t1wveh (PR #6569): option_b + proton-assembly derivation + braid-encoding-audit all carry tr_M(q_0) as mpf/full-precision strings, not float64. braid-encoding-audit 6->0, option-b 8->0; both baseline entries removed (stricter than 0). Verified: raw-float64 --strict NEW=2/REGRESSED=0, the 2 NEW inherited from main (toroidal-legendre-weinberg-gate, c2-diagonal probe), not my files. axiomatic_content_block carried verbatim as '1.88432' (6-sig-fig approx quote; NOT padded). Assertion 2 still FAILS by design (0.392 two-route tr_M disagreement, bean qou-soj6) - untouched. Tree clean. Awaiting merge permission.

MERGED 2026-09-04 (PR #6569, rebase-and-merge, main HEAD 100f218a7c). prepare-merge: rebased through main's ~70 commits of churn (2 passes), producers re-run clean post-rebase, drain held (0 known-dirty). Isolation verified: my 3 files cited in ZERO red precision gates; raw-float64 --strict REGRESSED=0, all NEW dirty inherited from main (toroidal-legendre, c2-diagonal +3, other arcs). Copilot review requested.
