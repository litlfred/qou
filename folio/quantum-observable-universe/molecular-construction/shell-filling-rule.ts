import { proposition } from "../../schema/builders";

/**
 * The electron assignment modelled as a linear program: LP duality and the
 * fill-to-level rule. Aufbau and Hund readings live in
 * rem:shell-filling-rule-aufbau-hund.
 */
export default proposition({
  label: "prop:shell-filling-rule",
  lean: { ref: "qou:QOU.Molecular.shell_filling_lp_fill_to_level", validation: "not_checked" },
  title: "Shell filling as a linear program: the LP dual of the electron assignment",
  uses: ["def:electron-shell-braid-capacity"],
  authorNotes: [
    { kind: "note", date: "2026-12-19", body: "Restated as an LP model, matching the Lean (owner tap 2026-12-19 01:09Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMEXmPF3vvYLCNAFS5vLQYrC, \"Yes, restate as LP model\"): real occupations, multipliers y_n (not site-indexed), the ground state = LP optimum is a stated modelling assumption, marginal-cost sentence dropped, electron = word sigma_0 sigma_1 sigma_0." },
  ],
  tags: ["shell-filling", "LP-dual", "electron-configuration"],
});
