import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bigbang-heatdeath",
  renamedFrom: ["conj:bigbang-heatdeath"],
  interprets: "def:surreal-endpoint-evaluations",
  title:
    "Big Bang and heat death read as evaluations at named surreal endpoints",
  lean: { ref: "qou:QOU.AppendixSurreals.BigBangHeatDeath", validation: "stub" },
  tags: [
    "tier:P",
    "surreal-numbers",
    "big-bang",
    "heat-death",
    "cosmology",
    "functor-limit",
    "named-infinity",
    "reading",
    "speculative",
  ],
  uses: ["def:surreal-endpoint-evaluations", "prop:classical-limit-stpart", "meqou-foundations:def:surreal-named-blowup-calculus"],
  cites: ["conway1976"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Relabelled from `conj:bigbang-heatdeath` to a remark marked as a reading, under the owner's one rule of 2027-01-01 (card tap \"Apply all, one PR per group\", decision cmsg_01CLiYvjTLE97k3bqmy2GDQMTYxy6EDPi1j9JpaMqRgHPy). The named evaluations are now `def:surreal-endpoint-evaluations`. The Lean ref is a hypothesis class with no instance; it records the reading's four items as hypotheses on an observable, and nothing here asserts them. Pre-edit text in fsh-guts `retired-text/claude/surreals-relabels-2027-01-01`." },
    { kind: "note", date: "2027-01-01", body: "Lean field names in `QOU.AppendixSurreals.BigBangHeatDeath` now follow this block: `heatDeath_isFinite`, `heatDeath_st_zero` at $q = 1 + \\varepsilon^\\omega$ and `bigBang_isFinite`, `bigBang_st_one` at $q = \\omega$. Before 2027-01-01 the two names were the other way round. No statement changed; `Conjectures.lean` compiled file by file after the rename (owner card 2027-01-01, \"A Yes, one rule (Recommended)\")." },
    {
      kind: "caveat",
      body: "**Highly speculative** and outside the appendix's main thrust. It is included to record an evident application of named-surreal calculus (Big Bang $\\sim \\omega$; heat death $\\sim 1 + \\varepsilon$, direction per owner ruling 2026-11-28) without claiming any of the physics-of-cosmology details. The QOU paper does not commit to any particular cosmological reading.\n\nThe mathematical content — evaluation of rational structure constants at non-pole elements of $\\mathbf{No}$ and the standard part — is `def:surreal-endpoint-evaluations`. The interpretive content — that these are *the* Big Bang and heat death — is metaphor, pending a separate discussion of cosmological time in QOU.",
    },
  ],
});
