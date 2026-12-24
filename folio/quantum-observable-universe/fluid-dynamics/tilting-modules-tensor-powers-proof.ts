import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tilting-modules-tensor-powers",
  of: "prop:tilting-modules-tensor-powers",
  title: "Proof that tilting modules are direct summands of tensor powers",
  uses: ["prop:tilting-modules-tensor-powers"],
  lean: { ref: "qou:MathlibExt.TiltingSl2.isTilting_iff" },
});
