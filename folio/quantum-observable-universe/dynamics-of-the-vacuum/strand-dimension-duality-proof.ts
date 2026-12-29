import { proof } from "../../schema/builders";

export default proof({
  of: "prop:strand-dimension-duality",
  label: "prf:strand-dimension-duality",
  title: "Proof of the dimension formula and of volume duality",
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.strand_dimension_duality", validation: "leanok" },
  uses: ["prop:strand-dimension-duality", "prop:two-eigenvalue-strand"],
});
