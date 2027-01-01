import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tetrahedral-drift-sweedler-euler",
  title: "Tetrahedral drift cancellation, Sweedler geometric mean uniqueness, and the Euler derivation $q\\,\\partial_q$ on $R[q, q^{-1}]$",
  lean: {
    ref: "qou:QOU.StandardModel.TransferChannelCalculus.tetrahedral_sweedler_euler_package",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:tetrahedral-drift-sweedler-euler"],
  tags: ["tetrahedral", "laurent-polynomial", "euler-derivation", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:tetrahedral-drift-sweedler-mean-and-euler-operator`) under bean `qou-axp1` Tranche A5a; particle-free `[CommRing R]` / strictly ordered ring package backed directly by `QOU.StandardModel.TransferChannelCalculus.tetrahedral_sweedler_euler_package`.",
    },
  ],
});
