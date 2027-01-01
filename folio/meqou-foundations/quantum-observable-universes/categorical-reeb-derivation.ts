import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-reeb-derivation",
  defines: ["categorical-reeb-derivation"],
  title: "Categorical Reeb derivation",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.CategoricalReebDerivation",
    validation: "not_checked",
  },
  uses: ["def:frobenius-hopf-aether", "def:categorical-time"],
  examples: ["ex:categorical-reeb-derivation-su2"],
  tags: ["reeb", "derivation", "observer-drift", "contact-geometry"],
  authorNotes: [
    {
      kind: "refined-framing",
      date: "2026-12-03",
      body:
        "Redefined (owner ruling 2026-12-03, option B of issue #10991): the old definition asked " +
        "for an untwisted Leibniz derivation with xi^Omega = id, which forces 1 = 0 " +
        "(QOU.Core.ReebFlowPeriodicity.periodic_derivation_forces_one_eq_zero). xi is now " +
        "phi - id for a periodic algebra automorphism phi, with the twisted Leibniz rule. The old " +
        "normalization xi o Theta = Theta cannot survive: with xi = phi - id it gives Theta o phi = 2 Theta, " +
        "so (2^Omega - 1) Theta = 0. It is replaced by Theta o phi = Theta (owner to confirm). Downstream " +
        "blocks that read xi as an untwisted derivation (reeb-epsilon, categorical-reeb-exists, " +
        "categorical-reeb-unique, the SU(2) example) are not yet restated.",
      see: "https://github.com/litlfred/qou/issues/10991",
    },
    {
      kind: "refined-framing",
      date: "2026-12-03",
      body:
        "Periodicity dropped (owner card 2026-12-03, 'General step, no periodicity'): the step is " +
        "phi_u for any unit u of the weight grading, required only to be a contact-preserving algebra " +
        "automorphism. Periodicity now lives on the time loop (def:reeb-time-loop, called the charge circle until 2026-12-28; zeta of " +
        "finite order); the thermal step (def:reeb-thermal-circle, u = q^-2) is never periodic on a " +
        "charged sector. Blocks that write Omega_q point to the period of that loop.",
    },
  ],
});
