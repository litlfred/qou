import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:categorical-reeb",
  label: "rem:lepton-discrepancies",
  title: "Electron--muon discrepancies",
  uses: [
    "meqou-foundations:def:aether-parameter",
    "meqou-standard-model:rem:symmetry-preserving-leptons",
  ],
  tags: ["lepton", "anomaly", "observation"],
});
