import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:level-3a-two-row-isobaric-parabola",
  lean: {
    ref: "qou:QOU.Nuclear.Level3ATwoRowIsobaricParabola.level_3a_two_row_isobaric_parabola_package",
  },
  title:
    "Level-$3A$ two-row $[3A - k, k]$ Casimir parabola, ballot completeness, writhe scaling, and $\\Lambda_{\\mathrm{FCC}}$ Pauli kinetic symmetry slope",
  uses: [
    "meqou-foundations:prop:independent-product-single-site-flip-factorisation",
    "def:skein-binding-lagrangian",
    "prop:beta-stability",
  ],
  cites: ["ram1997", "murphy1992", "wigner1937", "cook-dallacasa1987"],
  proofs: ["prf:level-3a-two-row-isobaric-parabola"],
  tags: [
    "isospin",
    "symmetry-energy",
    "isobaric-parabola",
    "casimir",
    "two-row-partition",
    "writhe-scaling",
    "pauli-exclusion",
    "fcc-lattice",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Item 3 and the cancelled kinetic cube law over any commutative ring in which $2$, respectively $3$, is not a zero divisor, where they were over an integral domain of characteristic zero. Owner 2026-12-23: 'If a proof is over a field, reprove COMMRING r'." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders in `QOU/Nuclear/Level3ATwoRowIsobaricParabola.lean`, `outside boundary: 0`; single-theorem Archimedean `ℝ` realisation `fccPauliKineticSym_real_package` in `QOU/Transcendental/Nuclear/FccPauliKineticSymReal.lean`): `twoRowContentTwo_eq_cellContent_sum`, `fermionicContent_diff_level3A_cleared`, `fermionicContent_diff_even_singlet`, `fermionicContent_diff_odd_doublet`, `isobaric_casimir_second_diff_flank_and_cusp`, `sum_spinMult_mul_twoRowDim_eq_two_pow`, `level3A_twoRow_blocks_exhaust_state_space`, `writhe_scaled_casimir_diff_cancel_two`, `writhe_scaled_casimir_diff_units`, `level3A_writhe_regime_bounds`, `casimir_two_over_3A_eq_multiplicity_add_cusp_cleared`, `fccModTwoCoset_mem_fourCosets`, `fcc_nearest_neighbor_proper_coloring`, `three_mul_tetrahedralL1ShellCumul`, `tetrahedralL1ShellCumul_magic_closures`, `fccPauliKineticSym_cube_cleared`, `fccSaturationDensityQ_mul_cell`, `isobaric_mass_parabola_pot_plus_kin`, and `level_3a_two_row_isobaric_parabola_package`. Companion 85-dps witness: `computations/probes/level-3a-isobaric-symmetry-parabola.witness.json`.",
    },
  ],
});
