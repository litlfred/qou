import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rj-canonical-inner-product",
  title: "Proof of Canonical bilinear form on $R(H_r(q))$ via Schur orthogonality",
  uses: ["prop:rj-canonical-inner-product", "rem:markov-z-reconciliation", "thm:jones-markov-trace"],
  cites: ["rosso-jones1993", "jones1987"],
});
