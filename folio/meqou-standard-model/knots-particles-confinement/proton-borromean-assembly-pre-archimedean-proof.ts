import { proof } from "../../schema/builders";

export default proof({
  label: "prf:proton-borromean-assembly-pre-archimedean",
  title: "Proof of the pre-archimedean proton identity",
  of: "prop:proton-borromean-assembly-pre-archimedean",
  uses: [
    "prop:proton-borromean-assembly-pre-archimedean",
    "prop:muon-lepton-relation-pre-archimedean",
    "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class",
  ],
  lean: { ref: "qou:QOU.MassTheory.ProtonRelation.ProtonBlochRelation.eq_two_pin" },
});
