import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-operator-energy-unique",
  title: "Uniqueness of the knot operator energy",
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidKnot.KnotOperatorEnergy.shadowPrice_unique",
    validation: "not_checked",
  },
  uses: ["prop:knot-operator-energy-exists"],
  tags: ["uniqueness", "knot-operator", "shadow-price"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration KnotOperatorEnergy.shadowPrice_unique proves that two KnotOperatorEnergy structures with the same partition, $q$ and dual-value function have the same shadow price; the energy $|u_\\lambda(q)|$ and its invariance under equivalent absolute values are not formalised." },
  ],
});
