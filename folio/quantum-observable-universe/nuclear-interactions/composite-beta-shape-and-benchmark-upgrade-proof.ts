import { proof } from "../../schema/builders";

export default proof({
  label: "prf:composite-beta-shape-and-benchmark-upgrade",
  of: "thm:composite-beta-shape-and-benchmark-upgrade",
  title:
    "Cleared radial-Dirac polynomial identities, ordered half-life cross-multiplication, four-row Racah Casimir evaluation, and radial-star binomial telescoping",
  uses: [
    "thm:composite-beta-shape-and-benchmark-upgrade",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.CompositeBetaShapeAndBenchmarkUpgrade.composite_beta_shape_and_benchmark_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked item-by-item at Stage T2 in `QOU/Nuclear/CompositeBetaShapeAndBenchmarkUpgrade.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`, standard axioms `[propext, Classical.choice, Quot.sound]`, `outside boundary: 0`): Item 1 via `behrens_buhring_uniform_sphere_dirac_polynomials`, `delta_lambda2_fns_cross_cleared_pos`, `behrensBuhring1uShape_decomposition_and_screening`, and `composite_fns_radiative_halflife_reduction`; Item 2 via `compositeQBeta_replacement_identity`, `wignerSu4_casimir_step_exceeds_tzSq_by_sixteen`, and `table34a_six_benchmarks_wigner_and_racah_steps`; Item 3 via `fermiHopRank2SchurPoly_identities`, `radialStarPoly4_one_step_cleared`, and `compositeQBeta3D_exothermic_and_surpass`.",
    },
  ],
});
