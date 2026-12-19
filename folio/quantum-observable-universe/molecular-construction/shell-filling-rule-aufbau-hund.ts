import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:shell-filling-rule",
  label: "rem:shell-filling-rule-aufbau-hund",
  title: "Aufbau and Hund rules from the $\\Phi_1$ minimisation",
  uses: ["prop:shell-filling-exchange", "conj:shell-filling-cost-separation", "conj:shell-filling-pairing-gap"],
  tags: ["aufbau", "hund", "shell-filling", "electron-configuration", "slater-integrals"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-19",
      body: "Hund-2 paragraph added on owner card (\"Add paragraph and Lean\"). Probe: computations/probes/hund2_zeta_sign/ (bean qou-zf2b). Lean: QOU/Molecular/HundSecondRule.lean.",
    },
  ],
});
