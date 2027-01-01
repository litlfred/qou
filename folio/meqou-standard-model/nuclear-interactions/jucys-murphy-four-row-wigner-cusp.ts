import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jucys-murphy-four-row-wigner-cusp",
  lean: {
    ref: "qou:QOU.Nuclear.JucysMurphyFourRowWigner.jucys_murphy_four_row_wigner_cusp_package",
  },
  title:
    "Four-row Jucys--Murphy $[k^4]$ zero-crossing at $A = 16$, $q$-Wigner $\\mathrm{SU}(4)$ supermultiplet cusp factorisation, and light-cluster Betti filtration",
  uses: [
    "conj:wigner-su4-from-spin-isospin",
    "prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
  ],
  cites: [
    "gelfand-tsetlin1950",
    "okounkov-vershik1996",
    "vershik-okounkov2005",
    "cherednik1991",
    "cherednik1992",
    "cherednik1995",
    "murphy1992",
    "ram1997",
    "wigner1937",
    "saito1969",
  ],
  proofs: ["prf:jucys-murphy-four-row-wigner-cusp"],
  tags: [
    "jucys-murphy",
    "gelfand-tsetlin",
    "wigner-su4",
    "alpha-clustering",
    "oxygen-16",
    "pauli-exclusion",
    "coester-floor",
    "simplicial-homology",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `classical` tactics, `outside boundary: 0`) in `QOU/Nuclear/JucysMurphyFourRowWigner.lean` (beans `qou-5p3j`, `qou-ca3j`): `h_mul_qInt`, `qInt_unit_one`, `qInt_add`, `qInt_mul_succ_sub`, `qInt_add_add_qInt_sub`, `pauli_sandwich_cleared`, `pauli_coester_floor_remainder`, `pauliNum_mul_qInt_succ_sub`, `pauli_sandwich_ordered_bounds`, `pauli_d4_and_d16_bounds`, `jucys_murphy_all_pairs_reflection_decomp`, `alphaColumnDeltaTwo_eq`, `alphaClusterJMTwo_eq`, `alphaClusterJMTwo_at_four_eq_zero`, `alpha_cluster_jm_sign_reversal`, `jmFourRowCellSumTwo_eq_closed`, `jmFourRowClosedTwo_wigner_isospin_diff`, `jmFourRowCellSumTwo_wigner_isospin_diff`, `wigner_su4_classical_casimir_and_cusp`, `wigner_isospin_penalty_and_growth`, `d1K4_comp_d2Delta3Boundary`, `simplicial_cycle_kernels_light_nuclei`, `bettiGradedBinding_mobius_inversion`, and `jucys_murphy_four_row_wigner_cusp_package`. Companion `< 50 ms` 85-dps 2,542-nuclide witness: `computations/probes/jucys-murphy-4row-wigner-mass-table.witness.json`.",
    },
  ],
});
