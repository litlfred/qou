import { proposition } from "../../schema/builders";

/**
 * Shell filling minimizes Phi_1: the LP dual of the electron assignment;
 * aufbau and Hund hold under stated hypotheses.
 */
export default proposition({
  label: "prop:shell-filling-rule",
  lean: { ref: "qou:QOU.Molecular.shell_filling_rule_fill_to_level", validation: "not_checked" },
  title: "Shell filling minimises $\\Phi_1$: the LP dual of the electron assignment",
  uses: ["def:electron-shell-braid-capacity"],
  tags: ["aufbau", "shell-filling", "LP-dual", "electron-configuration"],
});
