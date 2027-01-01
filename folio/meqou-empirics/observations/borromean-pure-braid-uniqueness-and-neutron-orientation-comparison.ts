import { remark } from "../../schema/builders";

export default remark({
  label: "rem:borromean-pure-braid-uniqueness-and-neutron-orientation-comparison",
  title:
    "Exhaustive $1{,}457$-word $B_3$ zero-linking census and neutron--proton Galois split comparison at the local ambient patch benchmark $q_0$",
  interprets: "meqou-standard-model:thm:borromean-pure-braid-uniqueness-and-neutron-orientation",
  uses: [
    "meqou-standard-model:thm:borromean-pure-braid-uniqueness-and-neutron-orientation",
    "meqou-standard-model:def:borromean-baryon",
    "meqou-standard-model:def:lepton",
  ],
  cites: [
    "rolfsen",
    "kassel2008",
    "codata2022",
  ],
  tags: [
    "borromean",
    "baryon",
    "beta-decay",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned Borromean pure-braid and nucleon orientation audit (`computations/standard_model/ntable-tier2-n26-borromean-orientation.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`).",
    },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/ntable_tier2_n26_borromean_orientation_probe.py",
    witness: "computations/standard_model/ntable-tier2-n26-borromean-orientation.witness.json",
    status: "experimental",
  },
});
