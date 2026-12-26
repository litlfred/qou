import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:folded-yukawa-well-volume-and-matching",
  title: "The folded Yukawa profile is continuously differentiable and keeps the volume of the ball",
  lean: { ref: "qou:QOU.EightfoldWay.BringFlavourCartanAndFoldedYukawaShell.foldedYukawa_volume_integral_exact" },
  proofs: ["prf:folded-yukawa-well-volume-and-matching"],
  uses: ["conj:folded-yukawa-shell-term"],
  cites: ["strutinsky1967"],
  tags: ["nuclear", "shell-model", "yukawa-folding", "strutinsky"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 11). Part II of BringFlavourCartanAndFoldedYukawaShell (qou-5rnm); Part I belongs to the flavour cluster. The Lean statements are ring identities in x and symbols for the exponentials with product 1: the derivatives, the two radial integrals, the mean square radius and the Gaussian moments are given there as closed expressions, and the narrative proof derives them. Item 1 is foldedYukawa_C1_boundary_and_greens_jump, item 2 the lean.ref, items 3 and 4 foldedYukawa_central_saturation_and_pair_range_variance, which takes 1 + x < e^x as a hypothesis. Sorry-free." },
  ],
});
