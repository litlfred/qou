import { example } from "../../schema/builders";

export default example({
  interprets: "def:su2-generators",
  label: "ex:trefoil-operator-algebra",
  title: "Trefoil braid relation and operator algebra",
  tags: ["trefoil", "su2", "operator-algebra"],
  uses: ["def:su2-generators"],
  lean: { ref: "qou:QOU.Transcendental.TrefoilOperators.trefoil_operators_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxg. The unitarity and eigenvalue lemmas moved to BraidKnotOctonion/TrefoilOperatorUnitary.lean, over every commutative ring with involution and every domain." },
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxe. Lean: BraidKnotOctonion/TrefoilOperatorAlgebra.lean (the relations over every commutative ring with a unit whose sixth power is -1) and QOU/Transcendental/TrefoilOperators.lean (the complex entries)." },
  ],
});
