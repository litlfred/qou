import { proof } from "../../schema/builders";

export default proof({
  label: "prf:flavour-mu-tau-structural",
  of: "prop:flavour-mu-tau-structural",
  title: "Proof of structural facts behind the PMNS probes: the Hecke mode recursion, the Baxterised diagonal, and the forced charged-lepton subgroup of S4",
  lean: { ref: "qou:QOU.StandardModel.FlavourMuTau.hecke_mode_recursion" },
  uses: ["prop:flavour-mu-tau-structural"],
});
