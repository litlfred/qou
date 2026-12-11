import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-11", body: "Statement narrowed to $A = \\mathcal{O}(G)$, where the jet maps are Hopf maps and existence holds (owner card 2026-12-11, \"Apply all\"). Lean: existence and normalisation are `unitCounit_descent_compatible` (the unit–counit functionals are descent-compatible given $\\ell \\circ \\eta = \\eta$, $\\varepsilon \\circ r = \\varepsilon$); uniqueness is `vacuum_functional_unique` (level 0 spanned by the identity, normalisation). $G_q$-invariance, which is automatic by naturality, is not formalised." },
  ],
  label: "prop:vacuum-state",
  examples: ["ex:vacuum-state-su2"],
  title: "Existence and Uniqueness of the Vacuum State",
  tags: ["vacuum-state", "invariant", "frobenius-trace"],
  lean: { ref: "qou:QOU.Torsion.vacuum_functional_unique",
    validation: "not_checked",
  },
  uses: [
    "def:direct-limit-algebra",
    "def:quantum-gauge-group",
    "lem:descent",
  ],
  proofs: ["prf:vacuum-state"],
});
