import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:symmetric-point-channel-collapse",
  label: "rem:symmetric-point-resolution-loss",
  title: "The symmetric point loses resolution, not spectrum",
  tags: ["symmetric-point", "degeneration", "plancherel", "stratification"],
  uses: [
    "prop:symmetric-point-channel-collapse",
    "prop:physical-units-gap-linear",
    "prop:crossing-energy-gap",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The $n = 6$ splitting is exact for every $q$. Lean: `sixStrand_split` in `QOU/Core/ExactJetRemainders.lean`, over a commutative ring and cleared of denominators." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Numerical verification at fifty digits is recorded in `q1-mass-gap-probe.witness.json`." },
  ],
});
