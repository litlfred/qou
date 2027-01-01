import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:modular-level-weight",
  title: "The level weight q² is the KMS modular factor of the hole–particle fibre",
  lean: { ref: "qou:QOU.Nuclear.ModularLevelWeight.kms_density" },
  uses: ["meqou-foundations:rem:exclusion-forces-convention-d", "meqou-geometry-and-mass:prop:exclusion-channel-distinct-level-minimum"],
  tags: ["nuclear-binding", "pauli", "kms"],
  authorNotes: [
    { kind: "note", date: "2026-12-18", body: "Lean QOU.Nuclear.ModularLevelWeight: modular_operator_std, modular_ratio, kms_density, equidistant_levels. Carl 17:09Z \"can we derive the link?\". Bean qou-h1e0." },
  ],
});
