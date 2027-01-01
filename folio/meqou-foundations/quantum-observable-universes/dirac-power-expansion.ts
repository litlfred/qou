import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dirac-power-expansion",
  title: "Powers of the Dirac operator",
  tags: ["dirac", "lagrangian", "curvature", "trace", "action"],
  lean: { ref: "qou:QOU.DiracPowerExpansion.dirac_power_expansion",
    validation: "not_checked",
  },
  uses: [
    "def:categorical-dirac-operator",
    "def:categorical-lagrangian",
    "def:categorical-action",
  ],
  proofs: ["prf:dirac-power-expansion"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-evtw. lean.ref now names one theorem that states every item, in lean/QOU/Core/DiracPowerExpansion.lean; no sorry, standard axioms only." },
  ],
});
