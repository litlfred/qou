import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-zeta5-ring-and-skew-plaquette-invariant",
  title: "Proof of thm:bring-zeta5-ring-and-skew-plaquette-invariant",
  proves: "thm:bring-zeta5-ring-and-skew-plaquette-invariant",
  tags: ["brings-surface", "cyclotomic-ring", "jarlskog-invariant", "braid-b3"],
  lean: { ref: "qou:QOU.EightfoldWay.specht21_odd_winding_positivity_and_local_patch_monotonicity", validation: "leanok" },
  uses: ["thm:bring-zeta5-ring-and-skew-plaquette-invariant"],
});
