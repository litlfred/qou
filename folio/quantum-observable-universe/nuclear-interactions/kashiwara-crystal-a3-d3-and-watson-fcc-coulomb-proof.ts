import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
  of: "prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
  title:
    "Root-hyperplane basis change, finite crystal evaluation, and $12$-neighbour ring reduction",
  uses: [
    "prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice.kashiwara_crystal_a3_d3_and_watson_fcc_coulomb_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body: "Machine-checked item-by-item in `QOU/Nuclear/KashiwaraCrystalAndA3D3RootLattice.lean` (`0` `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`): Item 1 via `a3ToD3LinearEquiv`, `a3ToD3_preserves_inner`, `a3Roots_image_eq_fccNearestNeighbors`, and `bcc_odd_vector_not_mem_d3FccLattice`; Item 2 via `sl3_smallest_colour_singlet_at_three_quarks` and `sl4_antisymmetric_quartet_closes_at_four`; Item 3 via `octahedralSymmetric_constant_on_fccNearestNeighbors` and `watson_cserti_harmonic_nn_identity`.",
    },
  ],
});
