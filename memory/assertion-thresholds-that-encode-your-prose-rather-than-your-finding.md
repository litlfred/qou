---
$schema: folio-memory/v1
id: assertion-thresholds-that-encode-your-prose-rather-than-your-finding
label: trap
summary: "assertion thresholds that encode your PROSE rather than your finding"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Three separate probes failed on my own thresholds while the underlying
measurement was correct:

* asserted the saturation spread was `< 5e-4`; it is `5.9e-4`;
* asserted all-pairs is `4x` less ordering-sensitive; it is `3.4x` and `3.7x`;
* asserted `b_2` dominates by `> 3x` at both nucleons; it is `8.1x` at the proton
  and `1.9x` at the neutron.

Each time the sentence had been written before the number was read back.

**Rule.** Write the assertion from the printed value, not from the sentence you
intend to write about it. And when a threshold fails, check which of the two is
wrong before touching either — twice it was the prose, once (the monotonicity
check) it was a sort whose tie-break silently inverted the comparison.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
