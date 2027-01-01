import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-is-two-colour-trace",
  of: "prop:mass-is-two-colour-trace",
  title: "Proof that the mass is the coloured Jones polynomial at two colours",
  uses: ["prop:mass-is-two-colour-trace"],
});
