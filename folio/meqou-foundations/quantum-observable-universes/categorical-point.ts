import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-point",
  defines: ["categorical-point"],
  title: "Categorical point",
  tags: ["point", "categorical"],
  lean: { ref: "qou:QOU.CategoricalPoint",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe"],
  examples: ["ex:categorical-point-su2"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/categorical-point-0.svg", blockIndex: 0, hash: "209c12202df6" },
  ],

});
