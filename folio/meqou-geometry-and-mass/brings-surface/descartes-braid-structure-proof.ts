import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes-braid-structure",
  title: "Proof: the binary dihedral image and its colour sectors",
  uses: ["cor:descartes-braid-structure", "prop:descartes-rho3-faithful"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean sibling proves, over any commutative ring with $q$ invertible, that the $R$-matrix generators satisfy the braid relation, and proves the $\\mathrm{Dic}_3$ part in full (order $12$, braid relation for $s_1,s_2$, generation, surjection onto $S_3$, and three injective pairwise distinct colour embeddings $S_3\\hookrightarrow S_5$) as well as faithfulness of $\\rho_3$ for Laurent $q$ and any $q$ with $t\\mapsto q^{-2}$ injective on $\\mathbb{Z}[t,t^{-1}]$." },
  ],
});
