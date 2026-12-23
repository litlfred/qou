import { proof } from "../../schema/builders";

export default proof({
  label: "prf:y-lambda-cyclotomic-factorization",
  title: "Proof of Cyclotomic factorisation of $y_\\lambda$ at $H_n(R, q)$ for small $n$ via Wenzl-bridge",
  uses: ["prop:y-lambda-cyclotomic-factorization"],
});
