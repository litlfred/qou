import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:hecke-anyonic-aether",
  renamedFrom: ["conj:hecke-anyonic-substrate"],
  title:
    "Iwahori–Hecke algebra is the anyon algebra: every QOU particle is anyonic before observation",
  lean: { ref: "qou:QOU.BraidKnot.HeckeAnyonicSubstrate", validation: "stub" },
  uses: [
    "prop:hecke-braid-generators-generate",
    "meqou-foundations:def:hecke-normal-form",
    "meqou-foundations:def:observation",
  ],
  cites: [
    "kassel1995",
    "kitaev2006",
    "nayak2008",
    "khovanovlauda2009",
    "brundankleshchev2009",
  ],
  tags: [
    "tier:S",
    "anyon",
    "braid-group",
    "hecke-algebra",
    "topological-statistics",
    "observation-frame",
    "closure-tier-b",
    "phase-2-sprint-2-followup-discharge",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Owner card tap 20:20:57Z 2026-12-15, verbatim option \"Do both\" on \"Should I make the two small fixes I found among the remaining unclaimed rows?\": the quadratic relation is now written in the corpus normalisation (σ_i − q)(σ_i + q⁻¹) = 0 (it read (T − q)(T + 1) = 0), and the surjection R[B_n] → H_n(R, q) is split out as the proved prop:hecke-braid-generators-generate. The anyon reading stays the conjecture." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN (self-documented) + UNDERDEFINED. Fields carry only a braid action and the Hecke quadratic, so any H_n(q) instantiates it. \"The entire particle spectrum\" has no definition to be exhausted.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
