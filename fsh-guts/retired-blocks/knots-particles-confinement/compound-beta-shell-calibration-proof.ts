import { proof } from "../../schema/builders";

export default proof({
  label: "prf:compound-beta-shell-calibration",
  title: "Proof of the compound β-decay Q-value identity",
  uses: ["prop:compound-beta-shell-calibration", "def:unstable-atom", "def:mass-identity"],
});
