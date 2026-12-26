import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sp2-lie-subalgebra-rank-one",
  title: "Proof: every Lie subalgebra of $\\mathfrak{sp}_2 = \\mathfrak{sl}_2$ has Lie rank at most one",
  uses: ["prop:sp2-lie-subalgebra-rank-one"],
});
