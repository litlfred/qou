import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-filling-rule",
  title: "Proof of Shell filling minimises $\\Phi_1$: the LP dual of the electron assignment",
  uses: [
    "meqou-foundations:thm:lp-duality-ordered-ring",
    "prop:shell-filling-rule",
    "rem:shell-filling-rule-aufbau-hund",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward pointer inside the proof (reading order): \"; that reading is [Aufbau and Hund rules from the $\\Phi_1$ minimisation](#rem:shell-filling-rule-aufbau-hund)\"" },
  ],
});
