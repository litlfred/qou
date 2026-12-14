import { definition } from "../../schema/builders";

export default definition({
  label: "def:gibbs-weight",
  defines: ["gibbs-weight"],
  title: "The Gibbs weight of a doublet state",
  lean: { ref: "qou:QOU.Nuclear.GibbsVertexState.gibbsUp" },
  tags: ["beta-decay", "gibbs"],
  uses: [],
});
