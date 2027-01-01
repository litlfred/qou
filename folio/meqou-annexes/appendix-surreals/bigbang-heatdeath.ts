import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:bigbang-heatdeath",
  title:
    "Big Bang and heat-death functors as evaluations at named surreal endpoints",
  lean: { ref: "qou:QOU.AppendixSurreals.BigBangHeatDeath", validation: "stub" },
  tags: [
    "tier:P",
    "surreal-numbers",
    "big-bang",
    "heat-death",
    "cosmology",
    "functor-limit",
    "named-infinity",
    "open-problem",
    "speculative",
  ],
  uses: ["prop:classical-limit-stpart", "def:surreal-blowup-calculus"],
  cites: ["conway1976"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Lean field names in `QOU.AppendixSurreals.BigBangHeatDeath` now follow this block: `heatDeath_isFinite`, `heatDeath_st_zero` at $q = 1 + \\varepsilon^\\omega$ and `bigBang_isFinite`, `bigBang_st_one` at $q = \\omega$. Before 2027-01-01 the two names were the other way round. No statement changed; `Conjectures.lean` compiled file by file after the rename (owner card 2027-01-01, \"A Yes, one rule (Recommended)\")." },
    {
      kind: "caveat",
      body: "**Highly speculative** and outside the appendix's main thrust. It is included to record an evident application of named-surreal calculus (Big Bang $\\sim \\omega$; heat death $\\sim 1 + \\varepsilon^\\omega$, direction per owner ruling 2026-11-28) without claiming any of the physics-of-cosmology details. The QOU paper does not commit to any particular cosmological reading, and this conjecture should not be read as such.\n\nThe mathematical content — that the QOU functors evaluate at named infinite/infinitesimal surreals — is correct (rational expressions in $q$ make sense at any non-pole element of $\\mathbf{No}$). The interpretive content — that these are *the* Big Bang and heat death — is metaphor, pending a separate discussion of cosmological time in QOU.",
    },
  ],
});
