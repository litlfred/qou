import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tau-leptonic-universality",
  title: "Proof of Lepton universality from the $T_{3,5}$ weak vertex",
  uses: ["prop:tau-leptonic-universality", "meqou-standard-model:def:lepton-number-categorical"],
});
