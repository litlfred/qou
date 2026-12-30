import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-universe",
  label: "rem:base-field-independence",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.PAdicUniverse.p_adic_every_item" },
  title: "Base-ring independence",
  tags: ["foundations"],
  uses: ["def:quantum-observable-universe", "ex:p-adic-realisation"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxq. Corrected: the axioms can be stated over any commutative ring, but a model need not exist over it." },
  ],
});
