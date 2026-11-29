import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jacobi-gs",
  title: "Proof of Proposition 3.2.1",
  of: "prop:jacobi-gs",
  uses: ["prop:jacobi-gs", "thm:buchberger-criterion"],
  cites: ["leitner2005"],
});
