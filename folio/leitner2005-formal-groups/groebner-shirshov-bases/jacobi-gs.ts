import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jacobi-gs",
  title: "Proposition 3.2.1",
  proofs: ["prf:jacobi-gs"],
  tags: ["groebner-shirshov", "jacobi-identity", "pbw"],
  uses: ["thm:buchberger-criterion", "rem:free-algebras"],
  cites: ["leitner2005"],
});
