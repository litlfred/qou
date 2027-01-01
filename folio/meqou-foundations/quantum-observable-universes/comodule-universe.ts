import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:comodule-universe",
  title: "The comodules of $\\mathcal{O}_q(\\mathrm{SU}(2))$ form a quantum observable universe",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.Transmutation.comodule_universe_noether",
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
    "prop:component-vacuum-sheaf",
    "def:categorical-time",
    "def:universal-frame",
    "prop:left-trace-equals-right-trace",
    "rem:yekutieli-stokes",
  ],
  cites: ["majid1995"],
  foreshadows: ["prop:oq-su2-universal-frame"],
  proofs: ["prf:comodule-universe"],
  tags: ["existence", "quantum-observable-universe", "braided-group", "transmutation", "comodule", "haar-state"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "N0, N1 and N2 are proved for V: OqSU2.Transmutation.noether_axioms and hidden_free, instance noetherUniverse, theorem comodule_universe_noether (CompactQuantumMetrics/OqSU2NoetherAxioms.lean), after the owner card tap 18:37:41Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMWV9ZfUDJHbxMfV2XuX3VNX), \"Finish the Lean first\"." },
    { kind: "status", date: "2026-12-29", body: "The structure ObservableUniverse, with universal frame, the time clause of W0 and the integral in W1, has the instance OqSU2.Transmutation.observableUniverse (theorems observable_universe and comodule_universe_full, CompactQuantumMetrics/OqSU2StrandUniverse.lean), under the hypotheses of item 2." },
    { kind: "status", date: "2026-12-29", body: "Lean: qouModel does not record that the frame is universal; that is OqSU2.Transmutation.strandUniverse (prop:oq-su2-universal-frame), on the same category and Hopf object." },
    {
      kind: "status",
      date: "2026-12-28",
      body: "Proved in Lean with standard axioms (bean qou-z3rb). Item 1 is `quModel` (`CompactQuantumMetrics/OqSU2QuantumUniverse.lean`), item 2 is `qouModel` and `comodule_universe`, and the example is `qouModelRat` (`CompactQuantumMetrics/OqSU2ObservableUniverse.lean`). The general facts on comodules of a co-quasitriangular bialgebra are in `MathlibExt/DualQuasiBialgebra/`.",
    },
  ],
});
