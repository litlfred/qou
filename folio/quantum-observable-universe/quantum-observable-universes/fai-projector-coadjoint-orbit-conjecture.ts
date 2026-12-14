import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fai-projector-coadjoint-orbit-conjecture",
  title: "Rank-1 projectors identify $\\mathbb{P}(V) \\cong G/T$ with a closed coadjoint orbit",
  uses: ["lem:fai-projector-coadjoint-orbit", "def:involutive-structure"],
  tags: ["rank-one-projector", "coadjoint-orbit", "conditional"],
  tracking: ["qou-1byl"],
});
