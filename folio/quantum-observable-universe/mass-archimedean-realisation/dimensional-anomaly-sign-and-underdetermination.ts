import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dimensional-anomaly-sign-and-underdetermination",
  title: "The dimensional anomaly is negative, and the classical limit does not force it",
  lean: { ref: "qou:QOU.EightfoldWay.dimensional_anomaly_and_qfactor_patch_monotonicity" },
  proofs: ["prf:dimensional-anomaly-sign-and-underdetermination"],
  uses: ["conj:z-eq-n-rho-correction"],
  tags: ["binding-energy", "quantum-integers", "conjecture-status"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 11). Section 2 of CoulombAsymmetryQIntegersZeqNRhoAndCurvatureRank (qou-o3qr). Item 1 is qIntPoly_second_diff_eq_pressure_mul (no unit hypothesis is needed in Lean), item 2 the lean.ref, item 3 zeqN_rho_anomaly_satisfiable_and_refutable, which gives one satisfying and one failing example over the integers (A = 4 and A = 20); the general case is the narrative argument. The Z = N sentence is zeqN_isospin_asymmetry_decoupling_L3. Sorry-free." },
  ],
});
