import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-beta-cos-resummation",
  title: "Proof of the cos-resummation contraction and its bar non-invariance",
  uses: ["prop:q-beta-cos-resummation", "prop:beta-decay-transfer-matrix"],
});
