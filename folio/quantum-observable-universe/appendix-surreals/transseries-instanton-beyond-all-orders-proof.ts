import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transseries-instanton-beyond-all-orders",
  of: "prop:transseries-instanton-beyond-all-orders",
  title: "Proof that an instanton term is smaller than every perturbative term",
  uses: ["prop:transseries-instanton-beyond-all-orders", "def:depth-one-transseries"],
});
