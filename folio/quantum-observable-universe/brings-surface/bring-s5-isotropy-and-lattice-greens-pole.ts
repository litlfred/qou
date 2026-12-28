import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:bring-s5-isotropy-and-lattice-greens-pole",
  lean: {
    ref: "qou:QOU.StandardModel.BringS5IsotropyEveryItem.bring_isotropy_green_every_item",
    validation: "leanok",
  },
  title:
    "Bring $S_5$ coordinate-permutation Schur quadratic isotropy on the $A_4$ hyperplane $W_4$, parity $O(a^2 k^4)$ dispersion, and exact discrete Helmholtz Green's function correlation pole",
  uses: [
    "def:aether-parameter",
    "thm:qu-to-qou",
    "thm:hyperelliptic-z5-classification",
  ],
  cites: [
    "humphreys1990",
    "fulton-harris1991",
    "conway-sloane1997",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/ntable_tier2_n64_bring_s5_isotropy_probe.py",
    witness:
      "computations/standard_model/ntable-tier2-n64-bring-s5-isotropy.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:bring-s5-isotropy-and-lattice-greens-pole"],
  tags: [
    "brings-surface",
    "a4-lattice",
    "quadratic-isotropy",
    "lattice-greens-function",
    "correlation-length",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Correction after the second reading: the formula for a transposition-invariant quadratic form was stated without c_ij = c_ji and is false without it (c_01 = 1, c_10 = -1, all other coefficients 0). The hypothesis is added, and the Lean theorem now states the page's claim for an invariant form, in any number of variables (MathlibExt/InvariantQuadraticFormZeroSum.lean, invariant_form; counterexample symmetry_needed). All even power sums, and a lower bound for |A q^n + B q^-n| for either sign of A, are also in the theorem. Issue #21250." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.BringS5IsotropyEveryItem.bring_isotropy_green_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21250." },
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/StandardModel/BringS5HyperplaneSchurQuadraticIsotropyN64.lean` (`five_coord_newton_polarization_identity`, `s5_invariant_quadratic_unique_on_w4`, `parity_eliminates_cubic_s5_invariant`, `a4_root_lattice_quadratic_and_quartic_moments_on_w4`, `joint_n64_n65_w4_isotropic_dispersion_and_pole`) and `QOU/StandardModel/LatticeGreensPoleAndCorrelationLengthN65.lean` (`axis_projected_4d_laplacian_reduces_to_1d`, `lattice_greens_function_homogeneous_and_wronskian_origin`, `decaying_greens_mode_step_ratio_and_uniqueness`, `half_step_sinh_square_and_dispersion_jet_reconciliation`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters) in `computations/standard_model/ntable-tier2-n64-bring-s5-isotropy.witness.json` and `computations/standard_model/ntable-tier1-n65-lattice-greens.witness.json`.",
    },
  ],
});
