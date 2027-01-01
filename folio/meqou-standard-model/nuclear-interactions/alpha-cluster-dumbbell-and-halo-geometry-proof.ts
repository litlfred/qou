import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alpha-cluster-dumbbell-and-halo-geometry",
  of: "prop:alpha-cluster-dumbbell-and-halo-geometry",
  title:
    "Decidable $\\Lambda_{\\mathrm{FCC}}$ clique and octahedral void enumeration, cubic monotonicity enclosures, cleared Lane--Thomas threshold elimination, and Ikeda clique-hinge identities",
  uses: [
    "prop:alpha-cluster-dumbbell-and-halo-geometry",
    "meqou-foundations:prop:independent-product-single-site-flip-factorisation",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.AlphaClusterDumbBellAndHaloGeometry.alpha_cluster_dumbbell_and_halo_geometry_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked item-by-item at Stage T2 (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/Nuclear/AlphaClusterDumbBellAndHaloGeometry.lean`: Item 1 via `alpha_cluster_sites_valid_and_su4_quartet`, `few_body_A2_A3_A4_census_and_cheek_identity`, `li6_halo_vs_compact_dichotomy`, and `alpha_cluster_ring_vs_bulk_census`; Item 2 via `lt_of_pow_three_lt`, `dumbbell_vs_collapsed_sphere_cube_and_barrier`, and `dumbbell_radius_and_barrier_enclosure`; Item 3 via `wildermuth_zpe_and_lane_thomas_threshold_identities`; Item 4 via `cluster_port_conservation_vs_global_cap_cleared`, `li6_halo_bound_and_p_li6_exothermic_iff`, and `ikeda_alpha_cluster_threshold_laws`.",
    },
  ],
});
