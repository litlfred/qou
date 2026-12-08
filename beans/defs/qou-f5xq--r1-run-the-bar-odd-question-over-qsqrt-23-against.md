---
# qou-f5xq
$schema: bean/1.0.0
title: 'R1: run the bar-odd question over Q(sqrt-23) against the A6 sigma-pair tower (SHAPE only — value is q0-gated)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-19T13:37:31Z
updated_at: 2026-10-10T08:30:00Z
parent: qou-avtq
---


## Answered: NEGATIVE (scope-(a))

Ran the bar-odd question over Q(sqrt-23) against the A6 tower, scoped to SHAPE
(no value; q0 gate respected).

**Question.** The corpus shows the odd projection lands ON the sqrt(-23) line.
Does it also land LOWER -- i.e. is the odd channel 23-adically shallower than
the element it came from? A shallower odd part would be a real lever: a bar-odd
closed form with smaller denominators is easier to identify.

**Measured, exact rational arithmetic, 24 orders.** Depth of the odd part
min(v23(u),v23(v)) vs depth of the full element min(v23(a),v23(b),v23(c)):
EQUAL at 24 of 24. Never shallower. Max deviation 0.

**Verdict.** The sqrt(-23) line is special in DIRECTION, not in SIZE. Rules out
the "restricting to the line simplifies the arithmetic" hope. Does NOT claim no
bar-odd closed form exists (that would need a proved invariant, scope-(b)), and
computes no value.

## Method note -- I got this wrong on the first pass

My exploratory read called k=14 and k=24 exceptions. Wrong: it compared
valuations COMPONENTWISE, where a_k and c_k do sit one power of 23 apart at
those orders. Depth is the MINIMUM over components, and under the minimum they
agree everywhere. Caught by writing the probe properly rather than trusting the
eyeball pass; the docstring and audit both record the correction.

Generalises: a quantity defined as an extremum over components is not tested by
comparing the components. Reading it the other way turned a clean 24/24 into a
spurious pair of exceptions and would have invited a hunt for a pattern that is
not there.


## 2026-10-10 — evidence re-check (verification sweep of `qou-avtq`)

**Verdict: CLOSED-REFUTED.** Exact rational check over the 24 available orders: the bar-odd part is never 23-adically shallower than the full element, and the result reproduces. Scope-(a), limited to those 24 orders. It computes no value, and the task is complete.

Evidence: Re-ran `computations/probes/fivetwo_bar_odd_23adic_depth_probe.py`: exit 0, 3/3, python-fractions exact, `q0Anchor: independent`, payload unchanged (provenance-only diff).

Status: `todo` → `completed`.
Checked against qou `main` at `77695711d2`. Probes were re-run only where cheap and decisive. A numeric result counts as evidence only where it reproduces and its precision exceeds the gap it decides; convention-C numbers are not evidence about convention-D claims.
