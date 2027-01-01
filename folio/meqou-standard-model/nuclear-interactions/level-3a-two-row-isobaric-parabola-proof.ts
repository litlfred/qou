import { proof } from "../../schema/builders";

export default proof({
  label: "prf:level-3a-two-row-isobaric-parabola",
  of: "prop:level-3a-two-row-isobaric-parabola",
  title:
    "Content-sum elimination, Abel binomial summation, parity four-colouring, and cleared Weyl Fermi cube identities",
  uses: [
    "prop:level-3a-two-row-isobaric-parabola",
    "meqou-foundations:prop:independent-product-single-site-flip-factorisation",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.Level3ATwoRowIsobaricParabola.level_3a_two_row_isobaric_parabola_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked item-by-item in `QOU/Nuclear/Level3ATwoRowIsobaricParabola.lean` (`0` `sorry`, `0` `[Field]` binders, standard axioms `[propext, Classical.choice, Quot.sound]`, `outside boundary: 0`): Item 1 via `twoRowContentTwo_eq_cellContent_sum`, `fermionicContent_diff_level3A_cleared`, `fermionicContent_diff_even_singlet`, `fermionicContent_diff_odd_doublet`, and `isobaric_casimir_second_diff_flank_and_cusp`; Item 2 via `activeTwoRowBlockCount_carbon12`, `sum_spinMult_mul_twoRowDim_partial`, and `sum_spinMult_mul_twoRowDim_eq_two_pow`; Item 3 via `writhe_scaled_casimir_diff_cancel_two`, `writhe_scaled_casimir_diff_units`, `level3A_writhe_regime_bounds`, `casimir_two_over_3A_sub_multiplicity_scale_cleared`, and `casimir_two_over_3A_eq_multiplicity_add_cusp_cleared`; Item 4 via `fccModTwoCoset_mem_fourCosets`, `fcc_nearest_neighbor_proper_coloring`, `three_mul_tetrahedralL1ShellCumul`, `tetrahedralL1ShellCumul_magic_closures`, `fccPauliKineticSym_cube_ring`, `fccPauliKineticSym_cube_cleared`, `fccSaturationDensityQ_mul_cell`, and `isobaric_mass_parabola_pot_plus_kin`.",
    },
  ],
});
