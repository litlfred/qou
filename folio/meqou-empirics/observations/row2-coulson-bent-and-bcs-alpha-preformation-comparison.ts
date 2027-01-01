import { remark } from "../../schema/builders";

export default remark({
  label: "rem:row2-coulson-bent-and-bcs-alpha-preformation-comparison",
  title:
    "Empirical comparison: row-$2$ Coulson--Bent hydride and alkene bond angles and $24.2$-decade BCS Kramers actinide $\\alpha$-decay half-lives",
  interprets: "meqou-standard-model:thm:row2-coulson-bent-and-bcs-alpha-preformation",
  uses: [
    "meqou-standard-model:thm:row2-coulson-bent-and-bcs-alpha-preformation",
    "rem:alpha-decay-gamow-tunneling",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "bent1961",
    "kutzelnigg1984",
    "bardeen-cooper-schrieffer1957",
    "froman1957",
    "gamow1928",
    "mayer1949",
    "ame2020",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/bcs_alpha_preformation_probe.py",
    witness: "computations/nuclear/bcs-alpha-preformation.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "molecular-geometry",
    "bents-rule",
    "alpha-decay",
    "bcs-pairing",
    "froman-wkb",
    "actinides",
    "benchmarks",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): link label thm:row2-coulson-bent-and-bcs-alpha-preformation" },
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-fit comparisons for `thm:row2-coulson-bent-and-bcs-alpha-preformation`, certified in `computations/chemistry/row2-coulson-bent.witness.json` and `computations/nuclear/bcs-alpha-preformation.witness.json` (`q0Anchor = 'proton'`, `0` float64) for bean `qou-w5c7`.",
    },
  ],
});
