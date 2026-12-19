---
# qou-p88a
$schema: bean/1.0.0
title: 'GAP: metallic_q_symbolic_galois_proofs recommends Lean-formalising two identities its own check says are FALSE (0/5, 0/15), while reporting allPassed true'
status: completed
type: bug
priority: normal
tags:
    - reorg-2026-10-04
    - needs-owner
created_at: 2026-08-30T14:27:45Z
updated_at: 2026-12-19T02:20:16Z
parent: b9cj
---


Surfaced while draining `qou-srvu` slice `srvu-d` (the vacuous-green witness
population). This is NOT a `qou-srvu` drain and was deliberately not drained --
see "Why I did not just add the assertion" below.

## Measured on the committed witness

`computations/metallic-q-symbolic-galois-proofs.witness.json`:

    identities.I1_galois_pair_character_sum.all_verified  : false   0 of 5
    identities.I2_metallic_integer.all_verified           : false   0 of 15
    identities.I3_algebraic_integer_landing.all_verified  : false   6 of 24
    identities.I5_silver_cost_coincidence.verified        : true
    identities.I6_pisot_property.all_verified             : true

    allPassed : true          (there are no `assertions`, so all([]) is True)

## The contradiction

The same witness carries, as a durable recommendation:

    "what_we_can_now_lean_formalize": [
      "(I.1) Galois-pair character sum identity — pure algebraic",
      "(I.2) Metallic-q integer specialisation of (I.1)",
      "(I.5) Silver LP cost-coincidence as algebraic identity",
      "All three are sorry-free in Lean once the character formula is in place"
    ]

I.1 and I.2 are on that list. Its own symbolic check says both are FALSE at
**every** tested point -- 0 of 5 and 0 of 15, not a marginal failure. So the
producer is recommending Lean-formalisation of two identities it has just
symbolically refuted, and the file's summary print is
`'verified' if all(...) else '✗ check'`, i.e. the failure is visible on stdout
and nowhere a consumer looks.

The claims themselves:

    I.1   chi^lam(sigma) + chi^{lam'}(sigma)  ?=  dim(lam) * (q - 1/q)
    I.2   the same at q = delta_n              ?=  dim(lam) * n

## Why this is not the same as `qou-ad4t`

`qou-ad4t` is 111 witnesses carrying `allPassed: false` that nothing reads --
the detector fired and was ignored. This is the inverse and is invisible to
that scan: the failing verdicts are ordinary *data* keys, not `assertions`, so
`allPassed` never sees them and the witness reads GREEN. Neither
`qou-ad4t`'s scan nor `vacuous_green_witness_audit.py` can distinguish it from
a witness with nothing to say.

## Why I did not just add the assertion

Adding `I1_verified_count computed=0 expected=5` would be honest and would turn
the witness red -- and per AGENTS.md item 10 an honest negative is a valuable
result. I did not, because **I have not established whether `all_verified:
false` is a genuine mathematical negative or a defect in the checker.** The
plausible third reading is that I.1 holds only on a sub-family (e.g. only for
self-conjugate lambda, which `verify_I1_galois_sum` records as
`self_conjugate` but does not condition on). Asserting `expected = 5` would be
asserting a form of the identity I have not verified is the intended one --
the mirror of the invented-assertion move this drain exists to forbid.

## Next honest step

Decide which of these three it is, in this order:

1. Read `chi_sigma` / `dim_specht` against the intended character convention;
   a 0-of-5 rate on a "pure algebraic" identity is far more consistent with a
   convention or normalisation mismatch than with the identity being false.
2. If the checker is right, the `what_we_can_now_lean_formalize` list must lose
   I.1 and I.2 -- it is currently a durable artifact recommending the
   formalisation of a refuted claim, which is what AGENTS.md
   "Axiomatization is NOT a Proof" is about.
3. Only then add the assertion, with `expected` set to whatever the corrected
   claim actually is.

Scope note per AGENTS.md: this records a **scope-(a)** observation -- these
identities as currently written and checked do not hold at the tested points.
It is NOT a claim that the Galois-pair character sum is false as mathematics;
no invariant has been cited that would justify that.

## 2026-12-07 claim (thread "Close open formal conjectures", session https://claude.ai/code/session_01Qmmkt5578rmTPRfWrgoQPV)

Claimed by the b9cj milestone sibling. Finding: the checker is wrong, not the identities. `hook_lengths` adds 1 twice (arm+leg+2), so `dim_specht` returns 0 for every λ and I.1/I.2 compare against 0. I.3's ℤ[δ_n] test is also mis-coded (half-integer coefficients of √(n²+4)). Fix + regenerated witness + assertions on a PR.

2026-12-07: PR https://github.com/litlfred/qou/pull/12871 (issue #12870). The same off-by-one hook and a nonstandard q_dim are in `metallic_q_n4_character_sweep.py` and `metallic_q_wenzl_sign_sweep.py`; not changed, noted on #12870.

## 2026-12-19 — completed (thread "Drain work items on epics")
PR #12871 (merged 2026-12-07, closes issue #12870) fixes the off-by-one hook lengths, regenerates the witness and adds assertions. The same defect in two sweep scripts is noted on #12870 for follow-up.
