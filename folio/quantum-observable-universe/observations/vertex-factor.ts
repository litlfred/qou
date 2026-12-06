import { definition } from "../../schema/builders";

export default definition({
  label: "def:vertex-factor",
  defines: ["vertex-factor"],
  title: "The vertex factor: uniform weight over Gibbs weight on the legs of a vertex",
  lean: { ref: "qou:QOU.Nuclear.GibbsVertexState.legWeight" },
  tags: ["beta-decay", "gibbs"],
  uses: ["def:gibbs-weight"],
});
