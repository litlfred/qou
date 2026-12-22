import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-lagrangian",
  defines: ["categorical-lagrangian"],
  title: "Categorical Lagrangian",
  tags: ["lagrangian", "dirac", "endomorphism"],
  lean: { ref: "qou:QOU.CategoricalLagrangian",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe", "def:categorical-dirac-operator", "def:frobenius-hopf-aether"],
});
