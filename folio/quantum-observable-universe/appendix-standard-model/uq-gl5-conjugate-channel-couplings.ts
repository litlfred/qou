import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:uq-gl5-conjugate-channel-couplings",
  title: "Georgi Jarlskog double ratios of the four minuscule quantum gl five channels: g in the vertex and rigid dual channels and its bar image in the leg reversed and fixed leg dual channels, for every q",
  lean: { ref: "qou:QOU.StandardModel.UqGl5KleinGroupAndPremiseBAuditBridge.uq_gl5_channel_C_double_ratio" },
  uses: ["conj:bar-even-vertex-conjugate-mass"],
  tags: ["georgi-jarlskog", "quantum-group", "yukawa", "bar-involution"],
  proofs: ["prf:uq-gl5-conjugate-channel-couplings"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster L part 2). Covers UqGl5KleinGroupAndPremiseBAuditBridge. Any commutative ring with q q^{-1} = 1; strictly ordered for parts 3 and 4. Sorry-free, no measured value." },
  ],
});
