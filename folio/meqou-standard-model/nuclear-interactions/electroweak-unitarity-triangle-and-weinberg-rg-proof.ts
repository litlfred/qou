import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electroweak-unitarity-triangle-and-weinberg-rg",
  of: "thm:electroweak-unitarity-triangle-and-weinberg-rg",
  title:
    "Proof of pre-fibre $3 \\times 3$ skew-Cayley CKM unitarity, correlated $(\\mathcal{F}t, \\tau_n)$ coupling cancellation, and projective two-coupling Georgi--Quinn--Weinberg running",
  uses: [
    "thm:electroweak-unitarity-triangle-and-weinberg-rg",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "prop:meson-octet-decomposition",
    "def:constituent-magnetic-moment",
    "prop:magnetic-axial-joint-closure",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.ElectroweakTriangleAndWeinbergRG.electroweak_triangle_and_weinberg_rg_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` (`0` `sorry`, `0` `Matrix`, `0` radicals, standard axioms only) in `QOU/StandardModel/ElectroweakTriangleAndWeinbergRG.lean`: Item 1 via `three_gen_cayley_first_row_unitarity`, `three_gen_cayley_full_orthogonality_and_det`, and `three_gen_cayley_adjacent_cascade_and_two_gen_limit`; Item 2 via `correlated_ft_tau_n_coupling_cancellation` and `correlated_tau_n_simultaneous_update_decomposition`; Item 3 via `gqw_beta_diff_generation_independent`; Item 4 via `gqw_projective_two_coupling_identity` and `gqw_routeA_routeB_and_triangle_invariant`.",
    },
  ],
});
