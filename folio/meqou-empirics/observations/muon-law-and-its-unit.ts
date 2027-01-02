import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:muon-law-and-its-unit",
  title: "The muon law and its unit",
  lean: { ref: "qou:QOU.MassTheory.MuonLawFromThreeChoices.muon_law_and_its_unit" },
  uses: [
    "meqou-foundations:def:quantum-planck-constant",
    "meqou-foundations:def:quantum-plane-covariant-action",
    "meqou-geometry-and-mass:def:mass-identity",
  ],
  proofs: ["prf:muon-law-and-its-unit"],
  tags: ["muon-mass", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 17:26Z, \"Split it, mark the row Selected\". Items 1 to 4 are `relation_iff_unit`, `exists_dressing`, `muonLeptonRelation_of_choices` and `not_muonLeptonRelation_ringMass`, collected in `muon_law_and_its_unit`, in `QOU/MassTheory/MuonLawFromThreeChoices.lean`: compiled on Lean 4.35, sorry-free, axioms propext, Classical.choice, Quot.sound. No measured value enters. Bean qou-sd9s." },
  ],
});
