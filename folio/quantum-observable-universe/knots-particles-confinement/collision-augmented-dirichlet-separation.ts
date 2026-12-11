import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:collision-augmented-dirichlet-separation",
  title: "Complementary-slackness tie flatness and quadratic Dirichlet separation of confined basins",
  lean: { ref: "qou:QOU.Confinement.collision_augmented_dirichlet_separation" },
  uses: [
    "def:collision-transition",
    "prop:collision-gap-threshold",
    "prop:collision-no-metastability",
    "rem:collision-lagrangian-height",
    "def:confined-particle",
  ],
  proofs: ["prf:collision-augmented-dirichlet-separation"],
  computation: {
    engine: "python+mpmath",
    script: "computations/probes/electrical_collision_network_probe.py",
    witness: [
      "computations/probes/electrical-collision-network-probe.witness.json",
    ],
    status: "verified",
  },
  tags: [
    "confinement",
    "collision",
    "lp-dual",
    "augmented-lagrangian",
    "energy-landscape",
    "ultrametric",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Lean statement QOU.Confinement.collision_augmented_dirichlet_separation states every clause of the proposition: weak duality and complementary-slackness ties, $H_{\\mu,\\rho}(s) = L_\\mu(s)$ on every confined state for every $\\rho$ (augHeight_eq_linLagr_of_confined), $H_{\\mu,\\rho}(s) = c(s)$ when $\\chi(s) = 0$, the lift of every unconfined state strictly above $g(\\mu)$ for $\\rho > 0$, separation above $\\rho_{\\min}$, the $(0,10,0)$ example, the ripple $(0,6,2,6,0)$ as a collision gap on a five-state path (ripple_gap_eq_six), and parallel-cut additivity. The 108- and 1944-state values are in rem:collision-augmented-dirichlet-numerics, backed by the probe witness. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free over `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`, `[CommRing R]`, and `ℕ`: `ToricConicOpt/ElectricalCollisionSaddle.lean` (`complementary_slackness_ties_fractional_support`, `augHeight_eq_linLagr_of_confined`, `augHeight_eq_cost_of_zero_char`, `augmented_dirichlet_strictly_lifts_unconfined`, `augmented_dirichlet_strictly_separates_confined`, `sequential_gap_eq_max_and_avg_counterexample`, `parallel_cut_cost_eq_sum`). Certified 60-dps computation on A=2 (108 states in H_6) and A=3 (1,944 states in H_9) at the proton pin: `computations/probes/electrical_collision_network_probe.py`.",
    },
  ],
});
