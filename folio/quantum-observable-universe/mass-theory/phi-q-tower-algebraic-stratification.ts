import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:phi-q-tower-algebraic-stratification",
  title:
    "Algebraic stratification of the Φ$_q$ tower in $H_n(R, q)$ (no 3-manifold language)",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.BraidKnot.phi_q_tower_algebraic_stratification_of_regrouping",
    validation: "not_checked",
  },
  uses: ["def:phi-q-piece", "rem:mass-endomorphism-jet-tower", "prop:gb-spectral-sequence"],
  cites: ["shirshov1962", "jones1987"],
  tags: [
    "phi-q",
    "stratification",
    "hecke-algebra",
    "gs-filtration",
    "descent-tower",
    "no-3-manifold",
    "narrative-anchor",
  ],
});
