import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:depth-n-polylog-limit",
  title: "The archimedean limit of the $q$-polylogarithm of weight $n$",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.DepthNPolylogLimit.depth_n_polylog_limit", validation: "leanok" },
  proofs: ["prf:depth-n-polylog-limit"],
  cites: ["zagier1990", "hain1994"],
  uses: ["meqou-geometry-and-mass:prop:depth-n-polylog-regulator-limit"],
  tags: ["polylogarithm", "bloch-wigner", "regulator", "soft-sharpness", "archimedean-limit"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Answers the rest of part (a) of bean qou-s3lw: the limit attached to the $q$-polylogarithm of weight $n$ is $D_n$, and the choice of the correction is determined modulo products by smoothness across the unit circle. Part (b), that the value is not a period of smaller depth, is of the type of the period conjecture and stays open." },
    { kind: "caveat", date: "2026-12-27", body: "In Lean, `singleValued 1` on the unit circle uses the series of weight one, which does not converge absolutely there, so its value is not $D_1$. It occurs in items 3 and 4 only with a factor $(\\log|z|)^i$, $i > 0$, which is zero on the circle. The definition of $D_n$ for odd $n$ includes the term $(\\log|z|)^n / (2\\,n!)$; the text of Zagier 1990 in the library is a poor scan, and the constant was checked by item 3, which forces it." },
  ],
});
