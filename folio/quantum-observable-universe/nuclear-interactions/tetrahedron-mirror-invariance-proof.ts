import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetrahedron-mirror-invariance",
  of: "prop:tetrahedron-mirror-invariance",
  title: "Every factor is a quantum integer",
  uses: ["prop:tetrahedron-mirror-invariance"],
  lean: {
    ref: "qou:QOU.Nuclear.TetrahedronMirrorInvariance.tetrahedron_mirror_invariance_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body: "Machine-checked in `QOU/Nuclear/TetrahedronMirrorInvariance.lean` (0 `sorry`, standard axioms): `qint_inv`, `qfact_inv`, `triSq_inv`, `racahSum_inv`, `sixjSq_inv`; framing via `twistRatio_eq`, `twistRatio_mirror`, `twistRatio_ne_mirror`.",
    },
  ],
});
