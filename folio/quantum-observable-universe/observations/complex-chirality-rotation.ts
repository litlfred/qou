import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-hjs8: what proves, refutes or supersedes this conjecture.",
    },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **FALSE; VACUOUS-LEAN.** Lean: three `opaque` Props. With def:crossing-energy, E(σ³) = 3q, so E(|q|e^{iθ}) = E(|q|)e^{iθ}, not e^{3iθ}; at q = 2i the law gives −6i against the true 6i (`trefoil_phase_law_fails`). At real q = 2 the claimed discriminant δ_CP is (6 − 3/2)/(6 + 3/2) = 3/5, not O(θ²) (`trefoil_deltaCP_at_real_q`). Also \"mirror has crossing number −n_c\" confuses crossing number with writhe. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
  ],
  label: "conj:complex-chirality-rotation",
  title: "Chirality as continuous phase rotation in the pre-observable sector",
  lean: {
    ref: "qou:QOU.ComplexChiralityRotation.ComplexChiralityRotation",
    validation: "not_checked",
  },
  uses: [
    "rem:complex-aether-interpretation",
    "rem:chirality-trefoil-electron-positron",
  ],
  tags: ["tier:S", "complex-q", "chirality", "CPT", "phase", "conjecture"],
});
