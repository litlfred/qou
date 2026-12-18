import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-connection",
  defines: ["categorical-connection"],
  title: "Categorical connection and curvature",
  lean: { ref: "qou:QOU.CategoricalConnection",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe-model", "def:higher-forms"],
  examples: ["ex:connection-su2", "ex:categorical-connection-su2"],
  tags: ["connection", "curvature"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/categorical-connection-0.svg", blockIndex: 0, hash: "36d70138d58f" },
    { mime: "image/svg+xml", url: "rendered/categorical-connection-1.svg", blockIndex: 1, hash: "8f8ed636851b" },
  ],

});
