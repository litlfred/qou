import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hecke-anyonic-aether",
  renamedFrom: ["conj:hecke-anyonic-aether", "conj:hecke-anyonic-substrate"],
  title:
    "Reading: the Iwahori–Hecke algebra as the anyon algebra",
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
    "reading",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 (relayed by swarm manager #2), verbatim option \"A Yes, one rule (Recommended)\": a physical reading or an undefined statement becomes a remark marked as a reading. Conjecture to remark: the entire particle spectrum has no definition to be exhausted, and every braid generates the same left ideal. Lean `QOU.HeckeTemperleyLieb.ExchangeNotAnInvolution` (`σ_sq_eq_one_iff`, `leftIdeal_of_unit_eq_top`). The reference to the class that any H_n(q) satisfies is dropped. Bean qou-ga9g." },
    { kind: "status", date: "2026-12-15", body: "Owner card tap 20:20:57Z 2026-12-15, verbatim option \"Do both\" on \"Should I make the two small fixes I found among the remaining unclaimed rows?\": the quadratic relation is now written in the corpus normalisation (σ_i − q)(σ_i + q⁻¹) = 0 (it read (T − q)(T + 1) = 0), and the surjection R[B_n] → H_n(R, q) is split out as the proved prop:hecke-braid-generators-generate. The anyon reading stays the conjecture." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN (self-documented) + UNDERDEFINED. Fields carry only a braid action and the Hecke quadratic, so any H_n(q) instantiates it. \"The entire particle spectrum\" has no definition to be exhausted.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
