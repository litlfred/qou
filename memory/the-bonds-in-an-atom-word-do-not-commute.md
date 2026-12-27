---
$schema: folio-memory/v1
id: the-bonds-in-an-atom-word-do-not-commute
label: trap
summary: "the bonds in an atom word DO NOT COMMUTE"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Inserting the same set of bonds in a different order gives a different trace:
**`11.12 %` spread over the six orderings of one `A = 3` triangle, `38-40 %`
over `4He`'s six bonds** (`B` ranging `8.04 .. 12.43 MeV`). That is far larger
than the framed-vs-writhe-normalised question two probes were spent on.

Four of the six triangle orderings agree exactly; the two outliers are precisely
those with the band-routed bond sandwiched between the two adjacent ones — the
only pair that fails to commute. `atom_gen_chains` fixes an **interleaved**
order, `N0 . N1 . b01 . N2 . b02 . b12 . N3 . b03 . b13 . b23`, which had never
been lifted to the strand picture; a probe that appends all bonds after all
nucleon words is computing a different quantity (mine was, and it needed a
correction).

**Rule.** Quote a bond order with any atom trace, and take it from
`atom_gen_chains` rather than inventing one.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
