import { definition } from "../../schema/builders";

export default definition({
  label: "def:quantum-pressure",
  defines: ["quantum-pressure"],
  title: "Quantum pressure",
  tags: [
    "pressure",
    "statistical-mechanics",
    "frobenius",
    "boundary",
    "q-anomaly",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "No Lean declaration defines $P_q = -\\partial F_q/\\partial V_q$ in general. The Lean reference is the proposed boundary term of [the bulk/boundary remark](#rem:quantum-pressure-remark), an ansatz with a free parameter. The derivative form for the free knot gas is `QOU.Information.IdealGasSiteCounting.pV_eq_NT`." },
  ],
  lean: { ref: "qou:QOU.Information.boundaryPressure",
    validation: "not_checked",
  },
  uses: ["def:quantum-temperature"],
});
