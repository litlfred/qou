import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-wave-shells",
  title: "Waves over an observed photon and their shells",
  lean: { ref: "qou:QOU.PhotonWave.isWave_iff" },
  uses: ["def:photon", "rem:photon-base-change"],
  tags: ["photon", "wave", "power-series"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers PhotonWave.  Sorry-free." },
  ],
});
