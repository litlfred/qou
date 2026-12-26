import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-spherical-wave",
  title: "Waves whose shells lie in an invariant subring",
  lean: { ref: "qou:QOU.PhotonWave.isSphericalWave_fixedPoints_mul" },
  uses: ["rem:photon-wave-shells"],
  tags: ["photon", "wave", "invariant-subring"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers PhotonWaveInvariant.  Sorry-free." },
  ],
});
