import { remark } from "../../schema/builders";

export default remark({
  label: "rem:braiding-naturality-simplicity-and-euler-divided-powers-comparison",
  title:
    "Unit-fugacity $x = 1 > q_0^{-1}$ divided-power evaluation versus naive Lambert-series divergence at the local ambient patch benchmark $q_0$",
  interprets: "thm:braiding-naturality-simplicity-and-euler-divided-powers",
  uses: [
    "thm:braiding-naturality-simplicity-and-euler-divided-powers",
    "def:q-dilogarithm",
  ],
  cites: [
    "gasper-rahman-2004",
  ],
  tags: [
    "q-exponential",
    "divided-powers",
    "schur-simplicity",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned numerical verification (`computations/standard_model/ntable-tier2-n68-braiding-n20-euler.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`).",
    },
  ],
});
