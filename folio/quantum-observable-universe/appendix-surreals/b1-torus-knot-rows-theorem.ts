import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:b1-torus-knot-rows-theorem",
  renamedFrom: ["prop:b1-torus-knot-rows-theorem"],
  tracking: ["qou-si8d"],
  title:
    "The depth correspondence at the torus-knot rows (Bloch--Suslin + Kashaev--Tirkkonen)",
  lean: {
    ref: "qou:QOU.AppendixSurreals.B1TorusKnotRowsTheorem.b1_torus_knot_rows",
    validation: "leanok",
  },
  uses: ["rem:b1-figure-8-row-depth-reading"],
  cites: ["bloch2000", "suslin1991", "kashaev-tirkkonen2014", "neumann2004"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Demoted from prop: to conj: (owner card 2026-12-08, 'Fix all 16 in one math PR'). The inputs are external theorems (Seifert-fibred complements, rational Chern--Simons values, Kashaev--Tirkkonen), but their placement in the period filtration of the depth correspondence is this paper's step and is not formalised; the Lean ref applies an implication field of the uninstantiated class B1TorusKnotRowsContext. Tracking: qou-si8d." },
  ],
  tags: [
    "B1-discharge",
    "torus-knots",
    "kashaev-tirkkonen",
    "chern-simons-rational",
    "tate-twist",
    "graded-mikusinski",
  ],
});
