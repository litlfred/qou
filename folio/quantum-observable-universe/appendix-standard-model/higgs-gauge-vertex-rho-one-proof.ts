import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-gauge-vertex-rho-one",
  of: "prop:higgs-gauge-vertex-rho-one",
  title: "Proof of on the bidoublet vacuum the Higgs–gauge vertex words obey ρ = 1, and a triplet vev breaks it",
  lean: { ref: "qou:QOU.StandardModel.HiggsGaugeVertexWordsCustodialRho.triplet_rho_one_iff" },
  uses: ["prop:higgs-gauge-vertex-rho-one"],
});
