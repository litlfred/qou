import { remark } from "../../schema/builders";

export default remark({
  label: "rem:kutzelnigg-hybridization-and-zero-fit-lvap-comparison",
  title:
    "Zero-fit water latent heat, Group-16 hydride angles, and Woronowicz $3\\mathrm{D}$ Bloch-$B_3$ benchmarks at $85$ dps",
  interprets: "meqou-standard-model:prop:kutzelnigg-hybridization-and-zero-fit-lvap",
  uses: [
    "meqou-standard-model:prop:kutzelnigg-hybridization-and-zero-fit-lvap",
    "meqou-standard-model:def:h2o-molecular-braid",
    "meqou-standard-model:prop:symmetric-block-domain-weight",
  ],
  cites: [
    "codata2022",
    "kutzelnigg1984",
    "pauling1931",
    "pauling1932",
    "woronowicz1987",
    "suslin1991",
    "goncharov1995",
  ],
  tags: [
    "water-latent-heat",
    "H2S",
    "hybridization",
    "kutzelnigg",
    "fine-structure-constant",
    "bloch-group",
    "empirical-comparison",
  ],
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/probes/molecular_lvap_h2s_and_bloch_b3_probe.py",
    witness: [
      "computations/probes/molecular-lvap-h2s-and-bloch-b3-probe.witness.json",
      "computations/nuclear/triton-axial-mec-and-zerofit-h2o-lvap.witness.json",
    ],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "85-dps proton-pinned comparison boundary summary for `prop:kutzelnigg-hybridization-and-zero-fit-lvap`, backed by `computations/probes/molecular-lvap-h2s-and-bloch-b3-probe.witness.json` (bean `qou-ac4d`; zero empirical bond-energy literals on the model side, zero `[Selected]` per-molecule base angles, and `FormCPinned` honestly narrowed to `FormCBlochB3Woronowicz3DPremise` with zero fake global instances).",
    },
  ],
});
