import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:huygens-clock-q-spiral",
  lean: { ref: "qou:QOU.QuantumNetworks.huygens_clock_q_spiral" },
  title: "The $q$-spiral is its own evolute up to a similarity",
  uses: [],
  cites: ["huygens1673", "bernoulli1692"],
  proofs: ["prf:huygens-clock-q-spiral"],
  tags: ["huygens-principle", "evolute", "equiangular-spiral", "q-spiral", "similarity"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-29",
      body:
        "Lean, sorry-free, ring-first (`[CommRing R]`, no division, no `ℝ`): `QOU/Core/QSpiralClock.lean` (`spiral_dot`, `spiral_cross`, `spiral_speed_sq`, `spiral_curvature_cross`, `spiral_centre_of_curvature`, `spiral_centre_eq_add_normal`, `spiral_centre_unique`, `spiral_generator_comm_similarity`, `spiral_evolute_is_similar_spiral`, `circle_evolute_is_pole`) and sibling `huygens-clock-q-spiral.lean` (`QOU.QuantumNetworks.huygens_clock_q_spiral`). The archimedean reading (the curve $e^{at}(\\cos t, \\sin t)$ with $q = e^{2\\pi a}$) is stated in prose only and is not formalised here.",
    },
  ],
});
