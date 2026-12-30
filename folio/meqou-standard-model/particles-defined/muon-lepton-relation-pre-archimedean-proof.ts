import { proof } from "../../schema/builders";

export default proof({
  label: "prf:muon-lepton-relation-pre-archimedean",
  title: "Proof of the pre-archimedean lepton relation",
  of: "prop:muon-lepton-relation-pre-archimedean",
  uses: ["prop:muon-lepton-relation-pre-archimedean", "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class"],
  lean: { ref: "qou:QOU.MassTheory.MuonRelation.MuonBlochRelation.of_leptonRelation" },
});
