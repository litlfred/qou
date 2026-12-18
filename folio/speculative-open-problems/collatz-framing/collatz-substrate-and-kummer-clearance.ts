import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-substrate-and-kummer-clearance",
  title: "Zero-strand skein derivation of $\\mathcal{C}_q$ and level-$2$ Kummer clearance on Bring's surface",
  lean: {
    ref: "qou:QOU.Observations.collatz_substrate_link",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.Observations.collatz_substrate_link (ArchimedeanAetherField.toSkeinCollatzArith, skeinModuleArith; bean qcz15) and QOU.BringsSurface.collatz_obstruction_link (qcollatz_kummer_removable_iff_two_dvd_chi, qcollatz_kummer_removable_of_chi_neg_six; bean qcz17).",
    },
  ],
  uses: [
    "sec:collatz-intro",
    "quantum-observable-universe:prop:q-syracuse-lift",
    "quantum-observable-universe:conj:qou-obstruction-reduction",
  ],
  tags: ["collatz", "skein-module", "kummer-obstruction", "brings-surface", "rung-1a"],
});
