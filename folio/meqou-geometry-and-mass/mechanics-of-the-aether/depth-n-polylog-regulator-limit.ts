import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:depth-n-polylog-regulator-limit",
  renamedFrom: ["prop:depth-n-polylog-limit"],
  title: "Archimedean $q \\to 1$ limit of weight-$n$ $q$-polylogarithms and radial-smoothness uniqueness of $D_n$",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.DepthNPolylogLimit.depth_n_polylog_limit", validation: "leanok" },
  proofs: ["prf:depth-n-polylog-regulator-limit"],
  uses: [],
  cites: ["zagier1990", "hain1994"],
  tags: ["polylogarithm", "bloch-wigner", "regulator", "archimedean-limit"],
});
