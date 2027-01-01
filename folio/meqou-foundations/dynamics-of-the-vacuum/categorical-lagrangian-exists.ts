import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-lagrangian-exists",
  title: "Existence of the categorical Lagrangian",
  lean: { ref: "qou:QOU.HopfLagrangian.exists_lagrangian",
    validation: "not_checked",
  },
  uses: [
    "def:categorical-lagrangian",
    "def:categorical-dirac-operator",
  ],
  proofs: ["prf:categorical-lagrangian-exists"],
  tags: ["existence", "lagrangian"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Lean now states the result for a Hopf object with any map A → ∅ in an R-linear braided category (CompactQuantumMetrics/HopfLagrangian.lean), with the Dirac operator given by its formula. The earlier theorem QOU.CategoricalLagrangian.exists is about a Frobenius object, whose coproduct satisfies the Frobenius relation; a Hopf coproduct does that only for A = ∅. ∇ and N are arbitrary maps in Lean, and neither the invariance of the integral nor the Leibniz rule is used." },
  ],
});
