import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-plane-module-algebra",
  title: "The quantum plane is a $\\mathcal{U}_q(\\mathfrak{sl}_2)$-module algebra",
  lean: { ref: "qou:QOU.QuantumGroup.QuantumPlaneCovariant.planeRep_moduleAlgebra",
    validation: "not_checked",
  },
  uses: ["def:quantum-plane-covariant-action", "def:quantum-su2"],
  proofs: ["prf:quantum-plane-module-algebra"],
  tags: ["quantum-plane", "module-algebra", "covariance", "ring-first"],
  cites: ["wess-zumino1991", "kassel1995"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean: `BraidKnotOctonion/QuantumPlaneCovariantEnd.lean` (`planeRep`, `E_mul`, `F_mul`, `KEK`, `KFK`, `EF_rel`), any commutative ring, $q q^{-1} = 1$, no Matrix, no sorry; axioms propext, Classical.choice, Quot.sound. Owner card 2026-12-18 (\"PR plus vacuum-chapter blocks\")." },
  ],
});
