import { definition } from "../../schema/builders";

export default definition({
  label: "def:covariant-q-laplacian",
  defines: ["covariant-q-laplacian"],
  title: "The covariant $q$-Laplacian",
  tags: ["laplacian", "casimir", "quantum-group", "ring-first"],
  lean: { ref: "qou:QOU.QuantumGroup.CovariantQLaplacian.casimir",
    validation: "not_checked",
  },
  uses: ["def:quantum-su2", "def:q-casimir"],
  cites: ["kassel1995"],
});
