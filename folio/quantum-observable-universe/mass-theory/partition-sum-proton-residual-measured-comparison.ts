import { remark } from "../../schema/builders";

export default remark({
  label: "rem:partition-sum-proton-residual-measured-comparison",
  interprets: "conj:partition-sum-proton-residual",
  title: "Measured comparison: the proton tower residual against the partition sum",
  uses: ["conj:partition-sum-proton-residual", "prop:h3-frobenius-casimir-markov-trace"],
  cites: ["codata2022"],
  computation: {
    engine: "python",
    script: "computations/proton_residual_rootcause.py",
    witness: [
      "computations/proton-residual-rootcause.witness.json",
      "computations/codata-masses.witness.json",
    ],
    status: "verified",
  },
  tags: ["proton", "residual", "partition-sum", "measured-comparison"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Takes the comparison, the tower table, the fitted-12 discussion and the archived residuals from conj:partition-sum-proton-residual, and the neutron-side miss and decimals (protonTowerResidualMeV = 1.2779, electronMass = 0.51099895, qSubstrate = 1.10998, neutronCodata, neutronTowerMass = 411.227) from its former Lean, which is now symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). Measured values are labelled inputs; no Lean." },
    { kind: "note", date: "2026-12-11", body: "Voice-leak fix 2026-12-11 (voice-leak ratchet; the paper keeps no history of its own construction, owner 2026-12-07): this sentence, about the Lean history, moved out of the .md verbatim: Until 2026-12-11 the Lean sibling proved this miss, and a $0.4\\%$ tolerance for the archived proton residual $1.2779$ MeV, by `norm_num` on these decimals; it now states only the symbolic identity." },
  ],
});
