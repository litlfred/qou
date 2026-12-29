import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:haar-pairing-time",
  title: "The Haar pairing of $\\mathcal{O}_q(\\mathrm{SU}(2))$ and time",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.Transmutation.three_axioms",
    validation: "leanok",
  },
  uses: ["def:quantum-universe", "thm:comodule-universe", "prop:left-trace-equals-right-trace"],
  proofs: ["prf:haar-pairing-time"],
  tags: ["haar-state", "time-operator", "quantum-group", "transmutation"],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "Shows that the three axioms of def:quantum-universe hold for SU_q(2) over every commutative ring. Lean: CompactQuantumMetrics/OqSU2TimeSymmetricHaar.lean, haar_time_selfAdjoint (item 1), haar_time_exchange (item 2), threeAxiomUniverse; standard axioms only." },
  ],
});
