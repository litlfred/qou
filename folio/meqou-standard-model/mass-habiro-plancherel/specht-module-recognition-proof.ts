import { proof } from "../../schema/builders";

export default proof({
  label: "prf:specht-module-recognition",
  title: "Proof: recognising a Specht module when $n!$ is invertible",
  of: "thm:specht-module-recognition",
  uses: ["thm:specht-module-recognition"],
  lean: { ref: "qou:QOU.BraidKnot.SpechtHook.specht_recognition_every_item" },
});
