import { remark } from "../../schema/builders";

export default remark({
  label: "rem:kuperberg-a2-spider-coend-and-qcd-scale-bridge-comparison",
  title:
    "Zero-parameter $(\\mathrm{Cal}_e, \\mathrm{Cal}_q, \\mathrm{Cal}_\\pi) \\to \\Lambda_{\\mathrm{QCD}} \\to \\alpha_s(M_Z)$ two-loop compression across Kuperberg $A_2$ web scales and chiral-limit separation",
  interprets: "meqou-standard-model:thm:kuperberg-a2-spider-coend-and-qcd-scale-bridge",
  uses: [
    "meqou-standard-model:thm:kuperberg-a2-spider-coend-and-qcd-scale-bridge",
    "meqou-standard-model:prop:color-su3-from-g2",
    "meqou-standard-model:thm:garside-amphichirality-and-strong-cp-vanishing",
  ],
  cites: [
    "kuperberg1996",
    "caswell1974",
    "pdg2024",
  ],
  tags: [
    "eightfold-way",
    "qcd-running",
    "strong-coupling",
    "kuperberg-spiders",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned comparison boundary (`computations/eightfold_way/sm-wall1-kuperberg-a2-spider-qcd-scale.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`) for `thm:kuperberg-a2-spider-coend-and-qcd-scale-bridge`, keeping `KuperbergA2SpiderCoendAndQcdScalePremise` at `0` global instances.",
    },
  ],
});
