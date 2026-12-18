import { definition } from "../../schema/builders";

export default definition({
  label: "def:quantum-plane-covariant-action",
  defines: ["quantum-plane", "quantum-plane-covariant-action"],
  title: "The quantum plane and its covariant $\\mathcal{U}_q(\\mathfrak{sl}_2)$ action",
  tags: ["quantum-plane", "quantum-group", "covariance", "ring-first"],
  lean: { ref: "qou:QOU.QuantumGroup.QuantumPlaneCovariant.planeRep",
    validation: "not_checked",
  },
  uses: ["def:quantum-su2", "def:aether-parameter"],
  cites: ["wess-zumino1991", "kassel1995"],
});
