import { proof } from "../../schema/builders";

export default proof({
  label: "prf:modular-level-weight",
  title: "Proof that the level weight is the modular factor",
  uses: ["prop:modular-level-weight"],
  lean: { ref: "qou:QOU.Nuclear.ModularLevelWeight.kms_density" },
});
