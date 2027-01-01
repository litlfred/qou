import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lepton-seifert-cutoff-and-boson-bar-plancherel-order-comparison",
  title:
    "Exhaustive $3! = 6$ electroweak--Higgs carrier-permutation comparison at the local ambient patch benchmark $q_0$",
  interprets: "meqou-standard-model:thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order",
  uses: [
    "meqou-standard-model:thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order",
    "meqou-standard-model:ident:electroweak-higgs-torus-link-triplet",
  ],
  cites: [
    "georgi-quinn-weinberg1974",
    "sirlin1980",
    "pdg2024",
  ],
  tags: [
    "electroweak",
    "higgs",
    "weinberg-angle",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned permutation audit (`computations/standard_model/ntable-tier2-n12-boson-swap-audit.witness.json` and `computations/standard_model/ntable-tier1-n5-lepton-cutoff.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`).",
    },
  ],
});
