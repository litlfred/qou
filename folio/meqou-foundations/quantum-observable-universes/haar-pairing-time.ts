import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:haar-pairing-time",
  title: "The Haar pairing of $\\mathcal{O}_q(\\mathrm{SU}(2))$ and time",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.Transmutation.three_axioms",
    validation: "leanok",
  },
  uses: ["def:quantum-universe", "thm:comodule-universe", "prop:left-trace-equals-right-trace", "def:categorical-time", "def:frobenius-pairing", "def:universal-frame", "prop:strands-determine-aether", "def:quantum-observable-universe"],
  proofs: ["prf:haar-pairing-time"],
  foreshadows: ["prop:oq-su2-universal-frame"],
  tags: ["haar-state", "time-operator", "quantum-group", "transmutation"],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "A direct proof of the two rules for time, by computing with the r-form; prop:oq-su2-universal-frame gets them from the universal frame. Lean proves the version with a chosen frame here (ThreeAxiomUniverse), and OqSU2StrandUniverse.strandUniverse is the quantum universe of def:quantum-universe. Lean: CompactQuantumMetrics/OqSU2TimeSymmetricHaar.lean, haar_time_selfAdjoint (item 1), haar_time_exchange (item 2), threeAxiomUniverse; standard axioms only." },
  ],
});
