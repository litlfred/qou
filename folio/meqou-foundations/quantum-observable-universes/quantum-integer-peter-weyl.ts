import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-integer-peter-weyl",
  title: "Peter–Weyl for the quantum group when the quantum integers are units",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.SpinCorep.peter_weyl_quantum_integers" },
  proofs: ["prf:quantum-integer-peter-weyl"],
  uses: ["def:categorical-fourier", "def:quantum-observable-universe"],
  cites: ["woronowicz1987"],
  tags: ["fourier", "peter-weyl", "quantum-group", "proved"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "The part of conj:categorical-fourier-peter-weyl for the quantum group (bean qou-1zh7). Lean: CompactQuantumMetrics/OqSU2PeterWeylQuantumIntegers.lean. Earlier Lean over a ring asked that every q^k - 1 is a unit, which fails at q = 1; here only the quantum integers are inverted." },
  ],
});
