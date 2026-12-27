---
$schema: folio-memory/v1
id: a-container-reset-can-move-you-to-a-different-branch-silently
label: trap
summary: "a container reset can move you to a DIFFERENT BRANCH silently"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
**Worked case, and this one nearly produced two fabricated defect reports.** A
mid-session container reset dropped me from
`claude/mt7r-archimedean-eval-2026-08-24` onto
`claude/omegaorder-exponent-group-2026-08-16`. Same probe, same inputs, different
`pyhecke`: a transition I had measured at `0.477184636796` came back
`0.679319435`, and `atom_gen_chains` open-coded `-h/2` where my branch has
`D_PN`. I was one step from filing both as bugs.

**Rule.** After any reset — and the tell is `ModuleNotFoundError` on `mpmath`,
since the reset also wipes `pip install` — run `git branch --show-current` before
running anything else. If a previously-measured number changes, suspect the
checkout before suspecting the code.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
