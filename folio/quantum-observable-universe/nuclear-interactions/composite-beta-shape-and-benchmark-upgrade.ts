import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:composite-beta-shape-and-benchmark-upgrade",
  lean: {
    ref: "qou:QOU.Nuclear.CompositeBetaShapeAndBenchmarkUpgrade.composite_beta_shape_and_benchmark_package",
  },
  title:
    "Behrens--B\\\"uhring uniform-sphere $1\\mathrm{u}$ shape-factor enhancement, Wigner $\\mathrm{SU}(4)$ $+16$ linear-cusp excess, and rank-$2$ Fermi-hop / radial-star $Q_{\\beta^-}$ telescoping",
  uses: [
    "prop:fcc-gamow-teller-selection",
    "prop:borromean-diquark-quadrupole-split",
    "thm:equatorial-polar-kinetic-and-simplicial-hodge",
  ],
  cites: [
    "behrens-buhring1971",
    "behrens-buhring1982",
    "wilkinson1982",
    "rose1936",
    "sirlin1967",
    "wigner1937",
  ],
  proofs: ["prf:composite-beta-shape-and-benchmark-upgrade"],
  tags: [
    "beta-decay",
    "half-life",
    "shape-factor",
    "finite-nuclear-size",
    "radiative-corrections",
    "wigner-su4",
    "sylvester-determinant",
    "radial-star",
    "q-value",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 (`pre-transcription-audit.py --check` stage `T2`, `0` `t3_hits`, `0` `t4_hits`, `0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`, `outside boundary: 0`) in `QOU/Nuclear/CompositeBetaShapeAndBenchmarkUpgrade.lean`: `behrens_buhring_uniform_sphere_dirac_polynomials`, `behrensBuhring1uShape_decomposition_and_screening`, `delta_lambda2_fns_cross_cleared_pos`, `composite_fns_radiative_halflife_reduction`, `compositeQBeta_replacement_identity`, `wignerSu4_casimir_step_exceeds_tzSq_by_sixteen`, `table34a_six_benchmarks_wigner_and_racah_steps`, `fermiHopRank2SchurPoly_identities`, `radialStarPoly4_one_step_cleared`, `compositeQBeta3D_exothermic_and_surpass`, `CompositeBetaShapeAndBenchmarkClass`, and `composite_beta_shape_and_benchmark_package`. Companion 85-dps witness: `computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json` (bean `qou-ac8h`).",
    },
  ],
});
