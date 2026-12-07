import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hadron-unique",
  of: "prop:hadron-unique",
  title: "Proof of uniqueness of hadrons up to Hecke class",
  uses: ["prop:hadron-unique", "def:hecke-normal-form"],
  cites: ["jones1987"],
  lean: { ref: "qou:QOU.HadronHeckeClass.heckeClass_eq_of_nf_eq" },
});
