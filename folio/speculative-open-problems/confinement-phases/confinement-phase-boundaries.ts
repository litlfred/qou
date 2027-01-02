import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:confinement-phase-boundaries",
  renamedFrom: ["meqou-standard-model:conj:confinement-phase-boundaries"],
  title: "Phase boundaries of the confinement locus",
  tracking: ["qou-cpb4"],
  uses: [
    "meqou-foundations:prop:rational-wedderburn-sdp-semialgebraic-loci",
    "meqou-standard-model:prop:confinement-sdp",
    "prop:confinement-phase-stratification",
    "meqou-standard-model:thm:parity-regime-selection",
    "meqou-standard-model:rem:deconfinement-golden-threshold",
  ],
  cites: ["alizadeh-haeberly-overton-1997"],
  tags: [
    "phase",
    "phase-boundary",
    "stratification",
    "regime-switch",
    "deconfinement",
    "strict-complementarity",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Old item 4 (scope) removed, owner card 2027-01-02, option \"Yes, remove point 4 (Recommended)\"; old item 5 is now item 4. None of its three parts holds inside a phase and fails at its edge: idle strands never change the Markov trace; the stability index cannot rise if an added electron only adds blocks (open otherwise); the trace changes when a strand is replaced by the braid of its constituents. Older notes below use the old numbers. Old text in fsh-guts retired-blocks/2027-01-02-shell-closure-section. Bean qou-cpb4." },
    { kind: "status", date: "2027-01-02", body: "Item 2 restricted to generic q (owner card tap 2027-01-02 09:46:20Z, \"Both, one PR\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMRKKwknLBhmfVoKaU9E2dmP): strict complementarity is generic for SDP, not universal (Alizadeh, Haeberly and Overton 1997). Old text in fsh-guts retired-blocks/one-rule-2027-01-02-nuclear-interactions. Audit docs/audits/2027-01-02-nuclear-open-conjectures.md." },
    { kind: "status", date: "2027-01-02", body: "Moved from the Standard Model volume, chapter Nuclear Interactions and Binding (bean qou-tl64); no result of the main volumes uses it. The open items 2, 4 and 5 and the non-degeneracy in item 3 are tracked on qou-cpb4; the earlier beans qou-50a7 and qou-qynz are closed. The stability index is now referred to the page that defines it, shell-closure stability; no other word of the statement changed." },
    { kind: "status", date: "2026-12-15", body: "Data pinned to prop:confinement-sdp. Items 1 (in the form: finitely many boundaries) and 3 (under non-degeneracy) are proved by citation in prop:confinement-phase-boundaries-semialgebraic. Items 2 (genericity at aether deformation parameters), 4 and 5 stay open. Owner card tap 17:28:42Z 2026-12-15, option \"Pin the data, add non-degeneracy\" (thread \"Define and report the T3 braid conjectures\", issue #14939)." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: REASONABLE, UNFORMALIZABLE-NOW. On q ∈ ℝ_{>1} the zero locus of a non-zero Laurent minor is finite, so boundaries are isolated points, consistent with (1). σ_F, Ω(P) depend on the SDP, which has no Lean definition.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-11-21",
      body:
        "Claims 2, 4 and 5 and the analyticity of the Frobenius stability index were part of `prop:confinement-phase-stratification` until this date, with a proof that cited perturbation lemmas but did not establish them. Lean proved openness and the constancy of the active support (under continuity and strict complementarity of the dual pair); the rest moved here as a conjecture after an attempt to prove it (owner: \"Can we prove conjecures/reformulate?\", thread \"N2 Lean foundations\").",
    },
  ],
});
