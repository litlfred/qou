---
$schema: folio-memory/v1
id: the-name-the-docstring-and-the-body-can-all-three-disagree
label: trap
summary: "the name, the docstring and the body can all three disagree"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
references:
  - kind: agent
    id: convention-auditor
---
`qou-961o` (`ae8098c3`) made bare `markovZ` mean convention D uniformly. But
the rename left a case-only twin, and under it a worse defect:

`markovZc`'s docstring read *"z = 1 / (√q + 1/√q)"* — C, `0.4993203342` —
above a body computing `q³/(q²+1)`, D, `0.6126880371`. The **name** said C
(lowercase twin of `markovZC`, which really is C); the **docstring** said C;
only the **body** said D. A reader checking name against docstring gets
agreement and is still wrong by 0.113.

Fixed 2026-08-29 (#6015): renamed to bare `markovZ`, docstring corrected to
the body. `markovZC` now has no case twin.

**The generalisable rule: agreement between two labels is not evidence about
the third thing.** Only the body is evidence — the `Λ`/`Cl₂` failure below,
one level deeper, because here the prose agreed with the wrong name.

_Converted 2026-12-27 from `.claude/agent-memory/convention-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
