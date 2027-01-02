import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hadron-unique",
  title: "Proof of uniqueness of hadrons up to Hecke class",
  uses: ["prop:hadron-unique"],
  lean: { ref: "qou:QOU.HadronUnique.hadron_unique_hecke" },
});
