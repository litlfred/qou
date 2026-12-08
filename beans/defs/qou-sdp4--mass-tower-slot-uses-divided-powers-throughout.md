---
# qou-sdp4
$schema: bean/1.0.0
title: Mass-tower slot uses divided powers throughout (f = h ln E)
status: in-progress
type: task
priority: high
tags:
    - strangler
    - constructive
    - mass-tower
created_at: 2026-12-04T18:40:00Z
updated_at: 2026-12-04T18:40:00Z
parent: qou-nt06
---

Owner, 2026-12-04 18:03Z, verbatim: "(if not using divided powers in slot - dispatch agent to fix up, should ne in appropriate strangulation mileston)". Filed under strangler milestone qou-nt00 (epic qou-nt06, mass tower); also serves qou-dk7p (constructive turn).

Before: `slot_f_commring_mpf` summed x^n/(n[n]) for |x| < 1/q and switched to Σ_m log1p(x q^-(2m+1)) for |x| >= 1/q (f(1) and every colour-slot value x_k near 1 took the log route).
After: f(x) = h ln E(x), E(x) = Σ_n x^n q^(-n²)/(q^-2;q^-2)_n (Euler divided powers), one series for all x > -q, one log1p at the end. Production witness unchanged digit for digit; evaluator ~9x faster.

Lean: QOU/MassTheory/MTower/SlotDividedPower.lean — prod_one_sub_mul_coeff_formalExclusionPexp, formalSlotLogSum_logDeriv (slot log = ln Ξ), formalSlotFSeries_logDeriv.
Branch: claude/slot-divided-powers-2026-12-04. Close when its PR merges.
