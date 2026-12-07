import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transseries-sign-rule",
  of: "prop:transseries-sign-rule",
  title: "Proof of the transseries sign rule",
  uses: ["prop:transseries-sign-rule", "def:depth-one-transseries", "prop:transseries-instanton-beyond-all-orders"],
});
