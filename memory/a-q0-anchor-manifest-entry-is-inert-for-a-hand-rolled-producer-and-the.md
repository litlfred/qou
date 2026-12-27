---
$schema: folio-memory/v1
id: a-q0-anchor-manifest-entry-is-inert-for-a-hand-rolled-producer-and-the
label: trap
summary: "a q0-anchor manifest entry is INERT for a hand-rolled producer, and the count is not small"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Measured 2026-09-03 on the anchor ratchet's 35-witness refill (`qou-y98b`):
**22 of the 27 proton producers were already declared `physical_proton` in
`computations/q0_anchor_manifest.json`, and their witnesses were unstamped
anyway.** 18 of those 22 hand-roll their witness — `json.dumps` +
`write_text` — and so never enter `WitnessBuilder.build()`, which is where the
manifest is read.

So: **"the stem is in the manifest" is not evidence the witness is stamped**,
and a triage pass that treats a manifest entry as done will skip the producers
that most need fixing. Check how the producer WRITES before believing a
declaration:

    grep -l 'WitnessBuilder' <producer>     # manifest route works
    grep -l 'write_text\|json.dump' <producer>   # manifest is inert

The fix for a hand-rolled producer is a producer-side `"q0Anchor"` key in the
witness dict. Leave the manifest entry in place — it states the pin correctly,
it is just not what stamps the file.

The ratchet's own header documents this mechanism; what was missing was the
measurement of how much of the live refill it accounts for. Two-thirds of it.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
