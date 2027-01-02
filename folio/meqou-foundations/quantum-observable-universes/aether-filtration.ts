import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:aether-filtration",
  title: "The aether is a union of levels with compatible duals",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.Transmutation.aether_filtration",
    validation: "leanok",
  },
  uses: ["thm:comodule-universe", "prop:objects-with-duals", "lem:qou-exists-axiom-1"],
  cites: ["majid1995"],
  proofs: ["prf:aether-filtration"],
  tags: ["filtration", "rigidity", "dual", "aether", "peter-weyl"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Proved in Lean over any commutative ring, with standard axioms (bean qou-z3rb), in `CompactQuantumMetrics/OqSU2AetherFiltration.lean`; `aether_filtration` bundles items 1 to 5 and `aObj_no_dual` is the last sentence. It carries out the owner's remark of 2026-12-28 01:44Z that parts which are disconnected at one level can become connected at a higher level of the filtration.",
    },
  ],
});
