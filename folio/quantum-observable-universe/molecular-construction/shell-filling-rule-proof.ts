import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-filling-rule",
  title: "Proof of Shell filling minimises $\\Phi_1$: the LP dual of the electron assignment",
  uses: [
    "prop:shell-filling-rule",
    "rem:shell-filling-rule-aufbau-hund",
  ],
  cites: ["bertsimas1997"],
});
