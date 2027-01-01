import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mirror-splitting-of-a-pair-energy",
  of: "prop:mirror-splitting-of-a-pair-energy",
  title: "Proof: The mirror difference of a pair energy is linear in the charge",
  uses: ["prop:mirror-splitting-of-a-pair-energy"],
  lean: { ref: "qou:QOU.Nuclear.CoulombMirror.mirror_split_eq" },
});
