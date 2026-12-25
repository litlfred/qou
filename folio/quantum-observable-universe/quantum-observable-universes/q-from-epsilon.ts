import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-from-epsilon",
  defines: ["q-from-epsilon"],
  title: "The aether deformation parameter $q$ as $1 + \\varepsilon$",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.QFromEpsilon",
    validation: "leanok",
  },
  uses: ["def:reeb-epsilon", "def:aether-parameter"],
  tags: [
    "substrate-parameter",
    "surreal",
    "categorical-primitive",
    "q-expansion",
    "classical-limit",
  ],
});
