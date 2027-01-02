import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twisted-dolbeault-square",
  of: "prop:twisted-dolbeault-square",
  title: "Proof: The curvature term of a twisted Dolbeault operator on a surface",
  uses: ["prop:twisted-dolbeault-square"],
  lean: { ref: "qou:MathlibExt.DolbeaultTwist.twisted_dolbeault_square" },
});
