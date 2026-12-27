---
$schema: folio-memory/v1
id: x-context-prec-is-the-context-s-precision-not-the-value-s
label: trap
summary: "`x.context.prec` is the CONTEXT's precision, not the value's"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`mpf.context.prec` reports the *current global* `mp.prec`, so it reads 53 for
every value while `mp.dps` is 15, including values carrying 167 bits. It looks
like a per-value attribute and is not.

The value's own significand length is `x._mpf_[3]` — the tuple is
`(sign, man, exp, bc)`. **`[2]` is the exponent**, and reading it as the
mantissa gave me "8 significand bits" for a value that has 167.

The cheap, tuple-free discriminator: `x == mpf(float(x))` is False iff the
value carries more than float64 can hold.

**And that discriminator is safe where the subtraction two sections up is
not.** mpmath compares `mpf` values *exactly*, independent of the ambient
precision — verified with `mp.dps = 15` and a 70-dps `mpf(1)/mpf(3)`
(236 bits): the equality returns False, while `abs(x - mpf(float(x)))`
computed at the same ambient dps rounds to 0. Control: `mpf(0.5)`, exactly
representable, returns True. So use the equality to *detect* excess precision
at any working precision; only ever use a subtraction to *quantify* it, and
then only inside a `workdps` opened before the values were built.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
