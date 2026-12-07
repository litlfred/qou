import { proposition } from "../../schema/builders";

/**
 * Shell filling minimizes Phi_1: the LP dual of the electron assignment;
 * aufbau and Hund hold under stated hypotheses.
 */
export default proposition({
  label: "prop:shell-filling-rule",
  lean: { ref: "qou:QOU.Observations.shell_filling_rule", validation: "not_checked" },
  title: "Shell filling minimises $\\Phi_1$: the LP dual of the electron assignment",
  uses: ["def:electron-shell-braid-capacity"],
  tags: ["aufbau", "shell-filling", "LP-dual", "electron-configuration"],
});
