import { definition } from "../../schema/builders";

export default definition({
  label: "def:algebraic-filter-classification",
  title:
    "Fermion--boson classification by commutator with curvature",
  tags: ["fermion", "boson", "algebraic-filter", "curvature", "classification"],
  lean: { ref: "qou:QOU.LiftingDescent.algebraic_filter_classification",
    validation: "not_checked",
  },
  uses: ["rem:q-harmonic-basis-brane"],
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-07", body: "Reclassified from proposition `prop:algebraic-filter-classification` to definition (owner: \"Fix all as proposed\", 2026-12-07): that $[F_A, \\alpha]$ is either zero or non-zero is a dichotomy, not a theorem; the block names the two classes. The previous text read: \"The commutator $[F_A, \\alpha]$ classifies $\\alpha$ into exactly one of two types: 1. Fermionic (matter). $[F_A, \\alpha] \\neq 0$. 2. Bosonic (radiation). $[F_A, \\alpha] = 0$.\"" },
  ],
  examples: ["rem:q-harmonic-basis-brane", "rem:weight-space-decomposition", "rem:algebraic-filter", "rem:distributional-connection"],
});
