import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:pbw",
  title: "Corollary 3.2.2 (PBW)",
  proofs: ["prf:pbw"],
  tags: ["pbw"],
  uses: ["prop:jacobi-gs", "thm:division"],
  cites: ["leitner2005"],
});
