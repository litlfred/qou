import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transseries-leading-sign-rule",
  renamedFrom: ["prf:transseries-sign-rule"],
  title: "Proof of the depth-one transseries leading-coefficient sign law",
  of: "prop:transseries-leading-sign-rule",
  uses: ["prop:transseries-leading-sign-rule"],
  cites: ["edgar2010", "costin2020"],
});
