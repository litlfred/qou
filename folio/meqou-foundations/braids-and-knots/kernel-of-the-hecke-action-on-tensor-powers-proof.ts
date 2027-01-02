import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kernel-of-the-hecke-action-on-tensor-powers",
  of: "prop:kernel-of-the-hecke-action-on-tensor-powers",
  title: "Proof: The kernel of the Hecke action on tensor powers",
  uses: ["prop:kernel-of-the-hecke-action-on-tensor-powers"],
  lean: { ref: "qou:QOU.OrientedSkein.GLn.ker_heckeAction" },
});
