import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alpha-cluster-dumbbell-and-halo-geometry",
  lean: {
    ref: "qou:QOU.Nuclear.AlphaClusterDumbBellAndHaloGeometry.alpha_cluster_dumbbell_and_halo_geometry_package",
    validation: "leanok",
  },
  title:
    "Pre-fibre $\\Lambda_{\\mathrm{FCC}}$ few-body $\\alpha$-cluster simplicial census, touching-tetrahedra $2\\alpha$ dumb-bell barrier cube law, Wildermuth--Lane--Thomas resonance threshold factorization, and ${}^6\\mathrm{Li} / {}^{12}\\mathrm{C} / {}^{16}\\mathrm{O}$ hinge scaling",
  uses: [
    "meqou-foundations:prop:independent-product-single-site-flip-factorisation",
    "prop:level-3a-two-row-isobaric-parabola",
    "prop:seniority-alpha-preformation-and-qalpha-split",
  ],
  cites: [
    "ikeda-takigawa-horiuchi1968",
    "saito1969",
    "teichmann-wigner1952",
    "lane-thomas1958",
    "gamow1928",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/alpha_cluster_dumbbell_be8_and_halo_probe.py",
    witness:
      "computations/probes/alpha-cluster-dumbbell-be8-and-halo-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:alpha-cluster-dumbbell-and-halo-geometry"],
  tags: [
    "alpha-clustering",
    "ikeda-diagram",
    "halo-nuclei",
    "beryllium-8",
    "lithium-6",
    "carbon-12",
    "r-matrix",
    "fcc-lattice",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked at Stage T2 over arbitrary `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ` imports, `outside boundary: 0`) in `QOU/Nuclear/AlphaClusterDumbBellAndHaloGeometry.lean`: `alpha_cluster_sites_valid_and_su4_quartet`, `few_body_A2_A3_A4_census_and_cheek_identity`, `li6_halo_vs_compact_dichotomy`, `alpha_cluster_ring_vs_bulk_census`, `dumbbell_vs_collapsed_sphere_cube_and_barrier`, `dumbbell_radius_and_barrier_enclosure`, `wildermuth_zpe_and_lane_thomas_threshold_identities`, `cluster_port_conservation_vs_global_cap_cleared`, `li6_halo_bound_and_p_li6_exothermic_iff`, `ikeda_alpha_cluster_threshold_laws`, and bundled package `alpha_cluster_dumbbell_and_halo_geometry_package`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64) in `computations/probes/alpha-cluster-dumbbell-be8-and-halo-probe.witness.json` for bean `qou-ac9f`.",
    },
  ],
});
