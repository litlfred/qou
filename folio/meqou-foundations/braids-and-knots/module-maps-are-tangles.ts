import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:module-maps-are-tangles",
  title: "Module maps between strands are linear combinations of tangles",
  provedIn: { cite: "jimbo1986" },
  lean: {
    ref: "qou:QOU.SchurWeyl.QuantumGL.quantum_schur_weyl_duality_sl2",
    validation: "not_checked",
  },
  uses: ["lem:feynman-eigenbasis-decomposition"],
  cites: ["jimbo1986", "kauffman1987", "goodman-delaharpe-jones1989"],
  tags: ["temperley-lieb", "schur-weyl", "vertex-operator", "classical"],
  tracking: ["qou-qb7u"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Split from conj:vertex-is-exceptional-divisor, item 3 (owner card, 2027-01-01). Classical and cited. The Lean theorem is the case m = n, over any field and every q != 0 that is not a root of unity. The step from m = n to all m, n by bending strands is in the text and not in Lean.",
    },
  ],
});
