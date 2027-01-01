import { proof } from "../../schema/builders";

export default proof({
  label: "prf:faddeev-phib-uniqueness",
  title: "Proof of the uniqueness of the modular-double $\\Phi_b$ up to scale",
  uses: ["prop:faddeev-phib-uniqueness", "meqou-foundations:def:aether-parameter"],
  cites: ["faddeev-kashaev-volkov2000"],
});
