import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:blowup-yekutieli",
  label: "rem:blowup-cohomological-address",
  title: "Cohomological address of an NS counter-example",
  tags: ["blowup", "cohomology", "singular-set", "hausdorff-dimension"],
  uses: ["def:blowup-yekutieli"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-17 Track-2 Pillar 4B S_k and hyperoctahedral B_k cohomology collapse (#22100): added strictly particle-free Vol 1 summary of k(2k-1) -> 2 under S_k and 2 -> 1 under B_k = Z_2^k rtimes S_k (45 -> 2 -> 1 at k = 5) plus the honest m-block symmetry-breaking seam (2 parameters under B_1 x B_1 or B_3 x B_2, 3 under B_2 x B_2 x B_1, collapsing to 1 under any single inter-block swap). Backed by QOU.Algebra.QOUSkEquivariantCohomologyAndUniversalQCollapseBridge (0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave17-track2-bring-and-ae.md",
    },
  ],
});
