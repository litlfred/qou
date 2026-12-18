import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:shell-filling-rule",
  label: "rem:shell-filling-rule-aufbau-hund",
  title: "Aufbau and Hund rules from the $\\Phi_1$ minimisation",
  uses: ["prop:shell-filling-exchange", "conj:shell-filling-cost-separation", "conj:shell-filling-pairing-gap"],
  tags: ["aufbau", "hund", "shell-filling", "electron-configuration"],
});
