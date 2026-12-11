import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pbw",
  title: "Proof of Corollary 3.2.2",
  of: "cor:pbw",
  uses: ["prop:jacobi-gs", "thm:division"],
  cites: ["leitner2005"],
});
