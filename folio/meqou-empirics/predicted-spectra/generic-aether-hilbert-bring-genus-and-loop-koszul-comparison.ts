import { remark } from "../../schema/builders";

export default remark({
  label: "rem:generic-aether-hilbert-bring-genus-and-loop-koszul-comparison",
  title:
    "Complete-intersection genus scan, loop-Koszul Jacobi $\\vartheta_3$ convergence, and level-$5$ $A_4 / A_4^*$ modular benchmarks at 85 dps",
  interprets:
    "meqou-geometry-and-mass:thm:generic-aether-hilbert-bring-genus-and-loop-koszul",
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/generic_aether_hilbert_series_and_bring_theta_probe.py",
    witness:
      "computations/standard_model/generic-aether-hilbert-series-and-bring-theta-factorization.witness.json",
  },
  uses: [
    "meqou-geometry-and-mass:thm:generic-aether-hilbert-bring-genus-and-loop-koszul",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:brings-surface",
  ],
  cites: ["codata2022", "bring1786", "edge1978", "polishchuk-positselski2005"],
  tags: [
    "koszul-duality",
    "hilbert-series",
    "brings-surface",
    "jacobi-triple-product",
    "a4-star-lattice",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Cross-certified 400-bit `python-flint` and 120-dps `mpmath` (85-dps output) numerical evaluation of `thm:generic-aether-hilbert-bring-genus-and-loop-koszul`, backed by `computations/standard_model/generic-aether-hilbert-series-and-bring-theta-factorization.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `uses_float64 = false`). Explicitly separates the unconditional finite-prefix commutative-ring identities from analytic infinite-product convergence and upper-half-plane modular transformations.",
    },
  ],
});
