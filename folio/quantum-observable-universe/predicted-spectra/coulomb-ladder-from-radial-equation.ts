import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coulomb-ladder-from-radial-equation",
  title: "The Coulomb ladder from the radial equation",
  lean: { ref: "qou:QOU.Observations.CoulombRadialLadder.ladder_of_radialCoulomb",
    validation: "not_checked",
  },
  uses: ["prop:bohr-model-from-scale-balance"],
  cites: ["bohr1913", "bethesalpeter1957"],
  proofs: ["prf:coulomb-ladder-from-radial-equation"],
  tags: ["hydrogen", "coulomb", "radial-equation", "laguerre-polynomial", "quantisation", "classical-recovery"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/CoulombRadialLadder.lean, no sorry and no axiom; part 4 is lean/QOU/Observations/CoulombLaplacian.lean, no sorry and no axiom. Part 1 is ladder_of_radialCoulomb (and ladder for the regular case), with radialCoulomb_iff and coeff_recurrence behind it; part 2 is radialCoulomb_lag, coeff_zero_lag, coeff_top_lag; part 3 is hydrogen_level; part 4 is CoulombLaplacian.SpaceData.laplacian_state, coulomb_eigenstate and coulomb_eigenstate_three." },
  ],
});
