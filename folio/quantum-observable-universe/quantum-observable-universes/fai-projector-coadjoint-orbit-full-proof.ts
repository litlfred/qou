import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fai-projector-coadjoint-orbit-full",
  title: "Proof that rank-1 projectors identify $\\mathbb{P}(V) \\cong G/T$ with a closed coadjoint orbit",
  uses: ["prop:fai-projector-coadjoint-orbit-full", "lem:fai-projector-coadjoint-orbit"],
});
