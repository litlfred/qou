import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:shell-filling-rule",
  label: "rem:shell-filling-rule-aufbau-hund",
  title: "Aufbau and Hund rules from the $\\Phi_1$ minimisation",
  uses: ["prop:shell-filling-exchange", "conj:shell-filling-cost-separation", "conj:shell-filling-pairing-gap"],
  tags: ["aufbau", "hund", "shell-filling", "electron-configuration", "slater-integrals"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: In the Lean formalisation, the scaled energies, the $\\tfrac{9}{5}$ criterion, the kernel step and the conclusion are `QOU.Molecular.HundSecondRule.energyF441_lt_energyP441_iff`, `kernel_step_le` and `hund_second_rule_d`. They are stated over any ordered commutative ring." },
    {
      kind: "note",
      date: "2026-12-19",
      body: "Hund-2 paragraph added on owner card (\"Add paragraph and Lean\"). Probe: computations/probes/hund2_zeta_sign/ (bean qou-zf2b). Lean: QOU/Molecular/HundSecondRule.lean.",
    },
  ],
});
