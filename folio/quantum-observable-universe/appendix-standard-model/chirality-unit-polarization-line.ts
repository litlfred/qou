import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chirality-unit-polarization-line",
  title: "Choosing the chirality unit is choosing which polarization line is left-handed",
  lean: { ref: "qou:QOU.StandardModel.ChiralityPolarizationHopf.orth_pair_chirality" },
  uses: ["def:reeb-bundle", "rem:breit-wheeler-vertex", "rem:archimedean-chirality"],
  tags: ["appendix", "standard-model", "chirality", "polarization", "hopf-fibration", "quaternion"],
  proofs: ["prf:chirality-unit-polarization-line"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers ChiralityPolarizationHopf. Quaternions over a commutative ring. That the exceptional divisor of the vertex and the Hopf base of the model cone are the same sphere is the identification of def:reeb-bundle, not proved here. Sorry-free." },
  ],
});
