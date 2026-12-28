import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:comodule-universe",
  title: "The comodules of $\\mathcal{O}_q(\\mathrm{SU}(2))$ form a quantum observable universe",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.Transmutation.comodule_universe",
    validation: "leanok",
  },
  uses: [
    "def:quantum-universe-model",
    "def:quantum-observable-universe",
    "def:fundamental-object",
    "prop:objects-with-duals",
    "lem:qou-exists-axiom-1",
    "lem:qou-exists-axiom-3",
    "def:quantum-universe",
    "prop:braiding-induced-ordering",
    "prop:component-vacuum-sheaf",
    "thm:aether-filtration",
  ],
  cites: ["majid1995"],
  proofs: ["prf:comodule-universe"],
  tags: ["existence", "quantum-observable-universe", "braided-group", "transmutation", "comodule", "haar-state"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Proved in Lean with standard axioms (bean qou-z3rb). Item 1 is `quModel` (`CompactQuantumMetrics/OqSU2QuantumUniverse.lean`), item 2 is `qouModel` and `comodule_universe`, and the example is `qouModelRat` (`CompactQuantumMetrics/OqSU2ObservableUniverse.lean`). The general facts on comodules of a co-quasitriangular bialgebra are in `MathlibExt/DualQuasiBialgebra/`.",
    },
  ],
});
