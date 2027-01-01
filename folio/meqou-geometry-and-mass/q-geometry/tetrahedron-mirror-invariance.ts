import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tetrahedron-mirror-invariance",
  lean: {
    ref: "qou:QOU.Nuclear.TetrahedronMirrorInvariance.tetrahedron_mirror_invariance_package",
  },
  title: "Planar tetrahedra are mirror invariant; the framing twist is not",
  uses: [
    "meqou-foundations:prop:suq2-kirchhoff-gyrator-right-hand-rule",
  ],
  cites: ["kirillov-reshetikhin1989", "turaev2010"],
  proofs: ["prf:tetrahedron-mirror-invariance"],
  tags: ["tetrahedron", "quantum-6j", "chirality", "framing", "mirror"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body: "Owner extension 2026-12-03 (tetrahedron stores chiral energy in higher towers). Machine-checked, sorry-free, in `QOU/Nuclear/TetrahedronMirrorInvariance.lean`: `qint_inv`, `qfact_inv`, `triSq_inv`, `racahSum_inv`, `sixjSq_inv` over any field; `twistRatio_mirror` and `twistRatio_ne_mirror` (ordered field, q > 1). The 6j symbol is taken in its q-Racah closed form, not derived from a ribbon category. Probe check: 181 admissible labelings with twice-spin ≤ 3 (`computations/probes/chiral_holonomy/`).",
    },
  ],
});
