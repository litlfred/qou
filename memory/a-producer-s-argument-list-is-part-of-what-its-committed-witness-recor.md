---
$schema: folio-memory/v1
id: a-producer-s-argument-list-is-part-of-what-its-committed-witness-recor
label: trap
summary: "a producer's ARGUMENT LIST is part of what its committed witness records"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Hit **twice in one session** (2026-09-03/04), on two unrelated producers, in
both cases while re-running only to add a `q0Anchor` stamp. Re-running a
producer with different arguments than its committed witness was made with does
not produce a stamped witness — it produces a **different, smaller** witness,
and the diff reads as a stamp plus "some values moved".

**Case 1 — caught by an assertion.**
`wlambda_covariance_epic_M1_edge_ratio_decomposition` takes `nmax` and
**defaults to 40**; its committed witness records **46**. The default run
failed one assertion (*"needs nmax >= 46, got 40"*) and rewrote the witness
with a shorter table. The failing assertion is what saved it.

**Case 2 — nothing would have caught it.**
`bpp_higher_a_resumable_driver` reads
`A_LIST = [int(x) for x in args] or [5]`. Invoked as `driver.py 5` it computes
**A=5 only**, while both committed witnesses (`bpp-`/`bnn-higher-a-resumable`)
record `by_A = {2,3,4,5}`. It would have exited 0, written a valid witness, and
silently dropped three A values. It sat in my runner across **four launches**
before I read the arg handling. A downstream consumer would then have failed
for an unrelated-looking reason: `chain_binding_closed_form_probe` skips a
species on `if len(As) < 3: continue`.

**The check, before re-running anything:**

```python

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
