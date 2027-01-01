import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-hodge-star",
  defines: ["categorical-hodge-star"],
  title: "Categorical Hodge star",
  lean: { ref: "qou:QOU.QuantumGroup.QuantumHodgeSquare.star",
    validation: "not_checked",
  },
  uses: ["def:higher-forms"],
  examples: ["ex:hodge-su2"],
  tags: ["hodge-star"],

});
