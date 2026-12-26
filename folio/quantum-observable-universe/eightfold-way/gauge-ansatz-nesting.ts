import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gauge-ansatz-nesting",
  title: "The scalar gauge ansatz is a special case of the torus ansatz",
  lean: { ref: "qou:QOU.Eightfold.isCoboundary_torus_of_scalar" },
  uses: ["rem:obstruction-class-scope"],
  tags: ["eightfold-way", "obstruction", "ptolemy", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 5). Covers GaugeAnsatzNesting. The fibre-sum relation between the scalar and PGL(3)-torus exponent matrices on L6a4 class 1 (128/128 rows) and all three coboundary verdicts are computation, not Lean. The theorem named strictly_stronger proves only the implication, not strictness. Sorry-free; any commutative group G, integer exponents." },
  ],
});
