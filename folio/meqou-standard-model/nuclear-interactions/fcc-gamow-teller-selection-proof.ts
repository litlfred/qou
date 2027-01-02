import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fcc-gamow-teller-selection",
  of: "prop:fcc-gamow-teller-selection",
  title:
    "Proof of the discrete $\\Lambda_{\\mathrm{FCC}}$ beta-selection, parity-orthogonality, $K_3$ mirror-doublet, and Mayer--Jensen pair-bound proposition",
  uses: [
    "prop:fcc-gamow-teller-selection",
    "meqou-foundations:def:quantum-observable-universe",
    "prop:framing-spin-orbit-belt-scale",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.FccGamowTellerSelection.fcc_gamow_teller_selection_package",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): superallowedMirror, mirrorHalf" },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Proved item-by-item in QOU/Nuclear/FccGamowTellerSelection.lean: Item 1 via fccBeltMagicClosure_table, fccShellParity_selection_rule, mirror_doublet_is_superallowed, and table34a_benchmarks_selection_grades; Item 2 via fermiGT_parity_orthogonality; Item 3 via k3_mirror_doublet_pauli_and_norms, triton_helion_fermi_eq_one_and_gt_eq_three_int, and mirrorHalf_su4_casimir_three; Item 4 via mayerJensenPairFactor_bounds_and_benchmarks; bundled in fcc_gamow_teller_selection_package.",
    },
  ],
});
