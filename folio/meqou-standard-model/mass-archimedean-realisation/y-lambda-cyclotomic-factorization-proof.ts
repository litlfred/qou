import { proof } from "../../schema/builders";

export default proof({
  label: "prf:y-lambda-cyclotomic-factorization",
  title: "Proof of Cyclotomic factorisation of $y_\\lambda$ at $H_n(R, q)$ via the Wenzl bridge",
  uses: ["prop:y-lambda-cyclotomic-factorization", "prop:y-lambda-closed-form-wenzl-bridge"],
  lean: { ref: "qou:QOU.MassTheory.Backing.YLambdaCyclotomicFactorization.y_lambda_cyclotomic_every_item" },
});
