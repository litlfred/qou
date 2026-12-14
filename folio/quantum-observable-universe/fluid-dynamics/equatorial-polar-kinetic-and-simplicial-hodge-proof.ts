import { proof } from "../../schema/builders";

export default proof({
  label: "prf:equatorial-polar-kinetic-and-simplicial-hodge",
  of: "thm:equatorial-polar-kinetic-and-simplicial-hodge",
  title:
    "Twisted-Leibniz unitary cancellation, incidence double-counting, boundary edge-share splitting, and Garland triangle-link sums of squares",
  uses: [
    "thm:equatorial-polar-kinetic-and-simplicial-hodge",
    "conj:one-cell-edge-share-rule",
  ],
  lean: {
    ref: "qou:QOU.FluidDynamics.EquatorialPolarKineticAndSimplicialHodge.equatorial_polar_kinetic_and_simplicial_hodge_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked item-by-item in `QOU/FluidDynamics/EquatorialPolarKineticAndSimplicialHodge.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `classical`, `0` array-operator imports, standard axioms `[propext, Classical.choice, Quot.sound]` only): Item 1 via `polar_twisted_leibniz_factorization`, `polar_kinetic_unitary_cancellation`, `stationary_envelope_dirichlet_eq_laplacian`, `equatorial_diffusivity_lock_excess_cleared`, and `equatorial_diffusivity_jet_five_twelfths`; Item 2 via `simplicial_hodge_general_face_grading`, `simplicial_hodge2_glued_tetrahedral_trace`, `simplicial_surface_fraction_danielewicz_cleared`, and `pionSphere_vs_fccPauli_kinetic_cube_ratio`; Item 3 via `oneCellEdgeShare_disjoint_split_and_excess_cleared` and `threeStrandPortCap_interior_deg_six_le_half`; Item 4 via `garland_triangle_link_sos_identity`, `garland_simplicial_1cochain_localization`, `k3_link_laplacian_sos_identity`, and `k4_tetrahedron_garland_hodge1_spectral_gap_four`.",
    },
  ],
});
