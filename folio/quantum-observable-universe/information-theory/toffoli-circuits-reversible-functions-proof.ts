import { proof } from "../../schema/builders";

export default proof({
  label: "prf:toffoli-circuits-reversible-functions",
  of: "prop:toffoli-circuits-reversible-functions",
  title: "Proof that Toffoli circuits compute every reversible function",
  uses: ["prop:toffoli-circuits-reversible-functions"],
  lean: { ref: "qou:MathlibExt.ReversibleGates.reversible_toffoli" },
});
