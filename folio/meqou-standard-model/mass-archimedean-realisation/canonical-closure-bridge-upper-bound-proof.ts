import { proof } from "../../schema/builders";

export default proof({
  label: "prf:canonical-closure-bridge-upper-bound",
  of: "prop:canonical-closure-bridge-upper-bound",
  title: "Proof that the canonical closure has bridge number at most $2A+1$",
  uses: ["prop:canonical-closure-bridge-upper-bound", "prop:canonical-closure-nucleon-chain"],
  cites: ["schubert1954"],
});
