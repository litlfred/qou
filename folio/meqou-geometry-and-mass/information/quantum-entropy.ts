import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Owner card 2026-12-07, option A (\"Thermodynamic entropy; flag boundary\"): the quantum entropy is $-\\partial F_q/\\partial T$ of the partition function of def:quantum-pressure, built with tr_M. The earlier definition, $-\\mathrm{tr}_{\\mathrm{Ad}}\\oint_{\\partial U}\\omega_{\\mathcal{F}}\\wedge *\\eta_q$, was identically zero (a 3-form on a surface) and its Lean took the flux as a free input; it and its surface-independence remark are in fsh-guts under retired-blocks/information-theory/2026-12-07-quantum-entropy-surface-integral/. The formulas use the divided-power partition function of PR 12983." },
  ],
  label: "def:quantum-entropy",
  defines: ["quantum-entropy"],
  title: "Quantum entropy",
  tags: [
    "entropy",
    "statistical-mechanics",
    "free-energy",
  ],
  lean: { ref: "qou:QOU.Information.IdealGasSiteCounting.hasDerivAt_freeEnergy_temp",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "def:quantum-temperature",
    "def:quantum-pressure",
  ],
});
