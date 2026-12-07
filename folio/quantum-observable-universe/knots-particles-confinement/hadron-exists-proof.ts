import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hadron-exists",
  of: "prop:hadron-exists",
  title: "Proof of the existence of hadrons",
  uses: ["prop:hadron-exists", "def:crossing-energy", "def:hadron"],
  lean: { ref: "qou:QOU.HadronStability.hopf_witness" },
});
