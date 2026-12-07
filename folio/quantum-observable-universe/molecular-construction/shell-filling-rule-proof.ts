import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-filling-rule",
  title: "Proof of Shell filling minimises $\\Phi_1$ (aufbau from LP dual)",
  uses: [
    "prop:shell-filling-rule",
    "def:electron-shell-braid-capacity",
    "prop:shell-capacity-self-square",
  ],
  cites: ["bertsimas1997"],
});
