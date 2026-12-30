import { proof } from "../../schema/builders";

export default proof({
  label: "prf:muon-cone-bloch-mass",
  title: "Proof that the cone-sum Bloch mass satisfies the pre-archimedean relation",
  of: "prop:muon-cone-bloch-mass",
  uses: ["prop:muon-cone-bloch-mass", "prop:muon-lepton-relation-pre-archimedean"],
  lean: { ref: "qou:QOU.MassTheory.MuonRelation.one_sub_X_sq_mul_coneSeries" },
});
