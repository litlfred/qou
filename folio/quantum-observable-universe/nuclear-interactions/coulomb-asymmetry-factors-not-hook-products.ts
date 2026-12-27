import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coulomb-asymmetry-factors-not-hook-products",
  title: "The Coulomb and asymmetry factors are not hook products",
  lean: { ref: "qou:QOU.EightfoldWay.hook_product_obstruction_for_coulomb_and_asymmetry" },
  proofs: ["prf:coulomb-asymmetry-factors-not-hook-products"],
  uses: ["prop:beta-stability"],
  tags: ["nuclear", "coulomb-energy", "asymmetry-energy", "quantum-integers", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 11). Section 1 of CoulombAsymmetryQIntegersZeqNRhoAndCurvatureRank (qou-nxvg). Item 1 is coulomb_and_asymmetry_chebyshev_and_laurent_identities. The lean.ref proves the numerical obstruction at q = 1 for lists of hook lengths; the passage from a diagram to such a list is in the narrative proof. The two ratios in the scope note come from valley_ratio_from_stationarity and channel_product_ratio_obstruction_and_dual_normalisation. Sorry-free." },
  ],
});
