import { proof } from "../../schema/builders";

export default proof({
  of: "prop:two-eigenvalue-strand",
  label: "prf:two-eigenvalue-strand",
  title: "Proof for the antisymmetriser and the coform",
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.exists_unique_coform", validation: "leanok" },
  uses: ["prop:two-eigenvalue-strand", "def:strand-degree"],
});
