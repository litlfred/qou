import { remark } from "../../schema/builders";

export default remark({
  label: "rem:organic-gb-confinement-toolbox-comparison",
  title:
    "Zero-fit gas-phase thermochemical, conformational, spectroscopic, and Chinese-Remainder scaling evaluation across organic benchmark tracks B1--B8",
  interprets: "meqou-standard-model:thm:organic-gb-confinement-toolbox",
  uses: [
    "meqou-standard-model:thm:organic-gb-confinement-toolbox",
    "meqou-standard-model:conj:organic-gb-confinement-toolbox-hypothesis",
    "meqou-standard-model:ex:benzene-ring",
  ],
  cites: [
    "codata2022",
    "temperley-lieb1971",
    "slater1930",
    "pauling1931",
    "bent1961",
    "cusachs1965",
    "huckel1931",
    "woodward-hoffmann1969",
    "wenzl1987-projections",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/chemistry/organic_toolbox_95dps.py",
    witness: "computations/chemistry/organic-toolbox-95dps.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "organic",
    "comparison",
    "thermochemistry",
    "alkane",
    "benzene",
    "aromatic",
    "woodward-hoffmann",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps (95-dps working precision) proton-anchored zero-fit comparison (`computations/chemistry/organic-toolbox-95dps.witness.json`, `0` float64, `0` fitted chemical parameters, `selected = 'none'`, preregistered in `computations/chemistry/PREREGISTRATION_organic_toolbox_95dps.md`) evaluating `thm:organic-gb-confinement-toolbox` and `conj:organic-gb-confinement-toolbox-hypothesis` across all eight NIST gas-phase organic benchmark tracks B1--B8 and exact Chinese Remainder `{998244353, 1004535809, 469762049}` Markov alkyl subtree folding.",
    },
  ],
});
